package com.jmgo.setting.diagnostics;

import android.os.SystemClock;
import android.util.Log;
import java.io.BufferedReader;
import java.io.FileReader;
import java.lang.reflect.Method;

/**
 * AI DBL state reported by the DLP chip, on KD11CN 1.1.52.6.
 *
 * The driver exposes one shared file: writing a function number selects it, reading runs it. The JMGO service
 * uses the same file for the DMD temperature (function 4) every 5 to 10 seconds. If our selection lands between
 * its own selection and its read, it loses that sample and shows a temperature sensor alarm, which it clears at
 * the next valid sample. Two losses in a row would let its 12 s shutdown countdown finish. So selections are at
 * least a minute apart, are never retried and are skipped unless the projector is known to be cool. Never write a second number here:
 * that would be a command to the chip.
 */
public final class DblChip {
    private static final String TAG="JMGO_DBL_CHIP";
    private static final String FILE="/sys/class/jmgo_dlp/function_param", SELECT="3";
    private static final String HAL="vendor.hardware.jmgohwmanager@1.0::IJmgohwmanager";
    private static final int WRITE_SYSFS=1, READ_SYSFS=2;
    private static final long GAP=60000L;
    private static long last=-GAP;
    private static long seenAt=-1;
    private static int seen=DblCheck.UNKNOWN;
    private static String access="";

    /** After a DBL command the driver usually still points at the DBL state. Trust that only when it agrees. */
    static final DblCheck.Chip AFTER_CHANGE=new DblCheck.Chip() {
        public int read() {
            int wanted=DblWake.requested();
            return wanted>=0 && confirm(wanted) ? wanted : DblChip.read();
        }
        public int peek() { return DblChip.peek(); }
    };
    static final DblCheck.Chip CHIP=new DblCheck.Chip() {
        public int read() { return DblChip.read(); }
        public int peek() { return DblChip.peek(); }
    };
    private DblChip() {}

    private static synchronized int read() {
        if (!DblWake.supported()) return DblCheck.UNKNOWN;
        if (!DblThermal.cool()) return DblCheck.HOT;
        long now=SystemClock.elapsedRealtime();
        if (now-last<GAP) return DblCheck.LATER;
        last=now;
        try {
            if (!select()) return record(null,"selection refused by the vendor service");
        } catch (Exception | LinkageError e) {
            Log.w(TAG,"Select unavailable",e);
            return record(null,"selection failed · "+cause(e));
        }
        return peek();
    }

    private static synchronized boolean confirm(int wanted) {
        if (!DblWake.supported()) return false;
        try (BufferedReader in=new BufferedReader(new FileReader(FILE))) {
            String raw=in.readLine();
            if (DblCheck.parse(raw)!=wanted) return false;
            record(raw,"driver file");
            return true;
        } catch (java.io.IOException | SecurityException e) { return false; }
    }

    private static synchronized int peek() {
        if (!DblWake.supported()) return DblCheck.UNKNOWN;
        try (BufferedReader in=new BufferedReader(new FileReader(FILE))) {
            return record(in.readLine(),"driver file");
        } catch (java.io.IOException | SecurityException direct) {
            try { return record(halRead(),"vendor service"); }
            catch (Exception | LinkageError e) {
                Log.w(TAG,"Read unavailable",e);
                return record(null,"read failed · "+cause(e));
            }
        }
    }

    private static int record(String raw,String how) {
        seen=DblCheck.parse(raw);
        seenAt=SystemClock.elapsedRealtime();
        access=raw==null ? how : how+" · raw "+DblCheck.printable(raw);
        return seen;
    }
    private static String cause(Throwable e) {
        Throwable t=e instanceof java.lang.reflect.InvocationTargetException && e.getCause()!=null ? e.getCause() : e;
        return t.getClass().getSimpleName();
    }

    /** Last reading for the diagnostics page. Never touches the chip. */
    static synchronized String show(int wanted) {
        return DblCheck.show(wanted,seen,age(),access);
    }

    /** Seconds since the last reading, negative when there is none. Never touches the chip. */
    static synchronized long age() { return seenAt<0 ? -1 : (SystemClock.elapsedRealtime()-seenAt)/1000; }

    /** The last reading no longer describes the chip, for example after sleep or a new choice. */
    static synchronized void forget() { seen=DblCheck.UNKNOWN; seenAt=-1; access=""; }
    /** 1 or 0 as last reported by the chip, negative when not known. Never touches the chip. */
    static synchronized int state() { return seen==1 || seen==0 ? seen : DblCheck.UNKNOWN; }
    /** For MQTT. Never touches the chip. */
    public static String report() { return DblCheck.report(state()); }
    /** Milliseconds before the chip may be selected again. */
    static synchronized long pause() { return Math.max(0,GAP-(SystemClock.elapsedRealtime()-last)); }

    /** State right after a DBL command, as text for a log. Does not select anything. */
    public static String afterCommand() { return DblCheck.name(peek()); }

    private interface Reply { Object read(Class<?> type,Object parcel) throws Exception; }

    private static boolean select() throws Exception {
        return (Integer)call(WRITE_SYSFS,SELECT,(type,p) -> type.getMethod("readInt32").invoke(p))>0;
    }
    private static String halRead() throws Exception {
        return (String)call(READ_SYSFS,"",(type,p) -> type.getMethod("readString").invoke(p));
    }

    /** The vendor service runs as root. Its framework client classes are hidden, hence reflection. */
    private static Object call(int code,String argument,Reply reader) throws Exception {
        Class<?> parcel=Class.forName("android.os.HwParcel");
        Object service=Class.forName("android.os.HwBinder").getMethod("getService",String.class,String.class)
            .invoke(null,HAL,"default");
        Method transact=Class.forName("android.os.IHwBinder")
            .getMethod("transact",int.class,parcel,parcel,int.class);
        Method text=parcel.getMethod("writeString",String.class), release=parcel.getMethod("release");
        Object request=parcel.getConstructor().newInstance(), reply=parcel.getConstructor().newInstance();
        try {
            parcel.getMethod("writeInterfaceToken",String.class).invoke(request,HAL);
            text.invoke(request,FILE);
            text.invoke(request,argument);
            transact.invoke(service,code,request,reply,0);
            parcel.getMethod("verifySuccess").invoke(reply);
            parcel.getMethod("releaseTemporaryStorage").invoke(request);
            return reader.read(parcel,reply);
        } finally {
            release.invoke(request);
            release.invoke(reply);
        }
    }
}
