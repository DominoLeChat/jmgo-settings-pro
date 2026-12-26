package com.jmgo.setting.mqtt;

import android.content.Context;
import android.media.AudioManager;
import java.util.Locale;

/**
 * Write side. Every command goes through the same entry points as the Settings UI (data classes, DLP manager,
 * GamingMode), so the firmware automations and AutoRestore stay in charge. Returns "ok" or a refusal text.
 * Never implemented, by design: fan, dust removal, thresholds, thermal protections, lasers, Region Guard.
 */
final class Cmds {
    private static final String LL = "com.jmgo.setting.data.video.LowLatencyData";
    private static final String TV = "com.jmgo.systemlibrary.tv.ApiTVManager";
    private static final String PIC = "com.jmgo.systemlibrary.tv.ApiPictureManager";
    private static final String DLP = "com.jmgo.systemlibrary.projector.ApiDlpManager";
    private static final String GM = "com.jmgo.setting.recovery.GamingMode";

    private static final long AUTOFOCUS_MS=10000, STEP_MS=120;

    static boolean gamingBusy() {
        try { return Boolean.TRUE.equals(Rf.scall(GM, "isBusy")); } catch (Throwable t) { return false; }
    }

    private static long lastHardware=-5000;
    private static String white(Context c,String key,String value) throws Exception {
        java.util.concurrent.FutureTask<String> edit=new java.util.concurrent.FutureTask<>(()->{
            if (Rf.i(Rf.call(Rf.single(PIC,c),"getColorTempAuto"),-1)!=0) return "manual colour required";
            Object bean=Rf.call(Rf.kt("com.jmgo.setting.data.video.brightness.ColorData",c),"getData");
            boolean kelvin=key.equals("white_kelvin");
            if (kelvin) Rf.call(bean,"setCct",Integer.parseInt(value));
            else Rf.call(bean,"setDuv",value);
            String read=String.valueOf(Rf.call(bean,kelvin?"getCct":"getDuv"));
            return value.equals(Controls.normalize(Ent.find(key),read))?"ok":"unconfirmed";
        });
        new android.os.Handler(android.os.Looper.getMainLooper()).post(edit);
        try { return edit.get(2,java.util.concurrent.TimeUnit.SECONDS); }
        finally { edit.cancel(false); }
    }
    private static final Object LENS=new Object();
    private static long autofocus=-AUTOFOCUS_MS, step=-STEP_MS;
    /** Same calls as the stock Focus page. One step stops by itself, 3 is the size it uses while a key is held. */
    static String focus(Context c,String op) throws Exception {
        if (!op.matches("auto|[+-][13]")) return "invalid";
        if (!com.jmgo.setting.diagnostics.DblWake.supported()) return "unsupported or busy";
        synchronized (LENS) {
            long now=android.os.SystemClock.elapsedRealtime();
            // A step during an autofocus would be measured from a moving lens.
            if (now-autofocus<AUTOFOCUS_MS) return "focusing";
            if (now-step<STEP_MS) Thread.sleep(STEP_MS-(now-step));
            if (op.equals("auto")) {
                Rf.call(Rf.kt("com.jmgo.setting.data.projection.FocusData",c),"startAutoFocus");
                autofocus=android.os.SystemClock.elapsedRealtime();
            } else {
                Rf.call(Rf.single(DLP,c),"set",op.charAt(0)=='+'?0x82:0x83,op.charAt(1)-'0');
                step=android.os.SystemClock.elapsedRealtime();
            }
            return "ok";
        }
    }
    private static final int POWER_OFF=0x7a, REBOOT=0x9b;
    private static final long POWER_MS=10000;
    private static final Object POWER=new Object();
    private static long powered=-POWER_MS;
    /**
     * JMGO's own power calls, so that its service parks the hardware and installs a waiting update as usual. Off 1 is the
     * remote's power button, off 2 the full shutdown of its timer. "ok" means accepted: the service acts a moment later.
     */
    static String power(String op) {
        int id=op.equals("restart")?REBOOT:POWER_OFF, value=op.equals("shutdown")?2:1;
        if (!op.matches("standby|restart|shutdown")) return "invalid";
        if (!com.jmgo.setting.diagnostics.DblWake.supported()) return "unsupported or busy";
        synchronized (POWER) {
            long now=android.os.SystemClock.elapsedRealtime();
            if (now-powered<POWER_MS) return "busy";
            if (RemoteActions.set(id,value)!=1) return "refused by firmware";
            powered=now;
            return "ok";
        }
    }
    static synchronized String exec(Context c, Ent e, String v) throws Exception {
        v=Controls.normalize(e,v);
        if (v==null) return "invalid";
        if (e.level==3) {
            long now=android.os.SystemClock.elapsedRealtime();
            if (now-lastHardware<5000) return "rate limited";
            lastHardware=now;
            if (!"responding".equals(Health.mcu().get("mcu_lsr_status"))) return "iris MCU unavailable";
        }
        Sources.invalidate(e.key);
        boolean on = v.equals("ON");
        switch (e.key) {
            case "gaming_mode": {
                int r = Rf.i(Rf.scall(GM, "request", c, on ? 1 : 0), 0);
                return r == 1 ? "ok" : "busy";
            }
            case "vrr": if (gamingBusy()) return "busy"; Rf.call(Rf.kt(LL, c), "changeVrrMode", on ? 1 : 0); return "ok";
            case "allm": if (gamingBusy()) return "busy"; Rf.call(Rf.kt(LL, c), "changeAllmMode", on ? 1 : 0); return "ok";
            case "high_refresh":
                if (gamingBusy()) return "busy";
                Rf.call(Rf.kt("com.jmgo.setting.data.video.AisrData", c), "changeAutoRate", on);
                return "ok";
            case "low_latency": {
                if (gamingBusy()) return "busy";
                Object d = Rf.kt(LL, c);
                if (v.equals("off")) { Rf.call(d, "changeAutoLowLatencyMode", 0); return "ok"; }
                Rf.call(d, "changeAutoLowLatencyLevel", v.equals("ultra") ? 2 : 1);
                if (Rf.i(Rf.scall("com.jmgo.setting.recovery.OemSoundBinderClient", "getTvValue", 0x540, -1), 0) <= 0)
                    Rf.call(d, "changeAutoLowLatencyMode", 2);
                return "ok";
            }
            case "memc": case "hdr_mode": {
                if(gamingBusy() || Boolean.TRUE.equals(Rf.scall(GM,"isOn",c)))return "leave Gaming first";
                boolean hdr=e.key.equals("hdr_mode");
                if((hdr && Rf.i(Rf.call(Rf.single(PIC,c),"getHdrStatus"),0)<=0)
                    || (!hdr && Rf.i(Rf.scall("com.jmgo.setting.recovery.OemSoundBinderClient","getTvValue",0x40f,-1),-1)!=0))return "unavailable in this mode";
                return Boolean.TRUE.equals(Rf.scall("com.jmgo.setting.recovery.OemSoundBinderClient","setTvValue",
                    hdr?0x11:0xf,java.util.Arrays.asList(e.options).indexOf(v),0))?"ok":"refused";
            }
            case "picture_mode": {
                Object en = Rf.enumVal(PIC + "$SYSTEM_PICTURE_MODE", v.toUpperCase(Locale.US));
                if (en == null) return "invalid";
                Rf.call(Rf.kt("com.jmgo.setting.data.video.PictureModeLivedata", c), "setPictureMode", en);
                return "ok";
            }
            case "source": {
                Object en = Rf.enumVal(TV + "$SYS_TV_SOURCE", v);
                if (en == null) return "invalid";
                return Boolean.TRUE.equals(Rf.call(Rf.single(TV, c), "setInputSource", en)) ? "ok" : "refused by firmware";
            }
            case "mute": {
                AudioManager audio=(AudioManager)c.getSystemService(Context.AUDIO_SERVICE);
                audio.adjustStreamVolume(AudioManager.STREAM_MUSIC,on ? AudioManager.ADJUST_MUTE : AudioManager.ADJUST_UNMUTE,0);
                return "ok";
            }
            case "brightness": case "contrast": case "saturation": case "sharpness": {
                String op=e.key.equals("brightness")?"Bright":e.key.substring(0,1).toUpperCase(Locale.US)+e.key.substring(1);
                return Boolean.TRUE.equals(Rf.call(Rf.single(PIC,c),"set"+op,Integer.parseInt(v)))?"ok":"refused by firmware";
            }
            case "white_kelvin": case "white_duv": {
                if (!com.jmgo.setting.diagnostics.DblWake.supported() || gamingBusy()) return "unsupported or busy";
                return white(c,e.key,v);
            }
            case "volume": {
                int pct;
                try { pct = Integer.parseInt(v.trim().split("\\.")[0]); } catch (Exception x) { return "invalid"; }
                if (pct < 0 || pct > 100) return "out of range";
                AudioManager am = (AudioManager) c.getSystemService(Context.AUDIO_SERVICE);
                int max = am.getStreamMaxVolume(AudioManager.STREAM_MUSIC);
                am.setStreamVolume(AudioManager.STREAM_MUSIC, Math.round(pct * max / 100f), 0);
                return "ok";
            }
            case "ai_dbl": {
                // L13: VRR / high refresh rate no longer block AI DBL (no such check in the firmware code); office overlap still blocks
                if (on) {
                    Object pm = Rf.call(Rf.single(PIC, c), "getPictureMode");
                    if (pm != null && ((Enum<?>) pm).name().equals("OFFICEOVERLAP")) return "blocked: office overlap picture mode";
                }
                Rf.call(Rf.kt("com.jmgo.setting.data.video.brightness.BrightnessData", c), "setDynamicBlack", on ? 1 : 0);
                Rf.scall("com.jmgo.setting.recovery.AutoRestore", "userSet", on ? 1 : 0);   // same as the UI switch
                return "ok";
            }
            case "contrast_auto": {
                if (on && Rf.i(Rf.call(Rf.single(DLP, c), "get", 0x214), -1) != 0) return "blocked: dynamic iris is on";
                Rf.call(Rf.single(DLP, c), "set", 0x3b1, on ? 1 : 0);
                return "ok";
            }
            case "iris": {
                if (on && Rf.i(Rf.call(Rf.single(DLP, c), "get", 0x3b1), -1) != 0) return "blocked: Contrast Auto is on";
                Rf.call(Rf.kt("com.jmgo.setting.data.video.ApertureAdjustData", c), "setDAper", on ? 1 : 0);
                return "ok";
            }
            case "iris_position": {
                Object dlp = Rf.single(DLP, c), data = Rf.kt("com.jmgo.setting.data.video.ApertureAdjustData", c);
                if (v.equals("dynamic")) {
                    if (Rf.i(Rf.call(dlp, "get", 0x3b1), -1) != 0) return "blocked: Contrast Auto is on";
                    Rf.call(data, "setDAper", 1);
                    return "ok";
                }
                // Same order as the stock page: leave the dynamic iris, then move once.
                int gear = Integer.parseInt(v) * 100;
                boolean offered = false;
                int[] gears = (int[]) Rf.call(dlp, "getArray", 0x212);
                if (gears != null) for (int g : gears) offered |= g == gear;
                if (!offered) return "refused by firmware";
                if (gear > 500 && Boolean.TRUE.equals(Rf.scall("com.jmgo.setting.ConfigParseKt", "parseSupportGlobalDimming"))
                    && Rf.i(Rf.call(Rf.call(Rf.kt("com.jmgo.setting.data.video.PictureModeLivedata", c), "getPictureModeBean"), "getGlobalDimming"), 0) == 1)
                    return "blocked: Dolby global dimming is on";
                if (Rf.i(Rf.call(dlp, "get", 0x214), -1) != 0) Rf.call(data, "setDAper", 0);
                Rf.call(data, "setApertureGear", gear);
                return "ok";
            }
            default: return "not supported";
        }
    }
}
