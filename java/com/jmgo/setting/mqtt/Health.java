package com.jmgo.setting.mqtt;

import java.io.*;
import java.util.*;
import java.util.concurrent.TimeUnit;

/** Only read known, short attributes. No probing, retries, or writes. */
final class Health {
    private static long next;
    private static Map<String,String> cached;
    private static String attr(String name) {
        try (BufferedReader r=new BufferedReader(new FileReader("/sys/class/mcu_slave/"+name),128)) {
            String s=r.readLine();
            if (s!=null && s.length()<48) return s.trim();
        } catch (IOException | SecurityException ignored) {}
        return null;
    }
    static String version(String v) {
        if (v==null || !v.matches("[0-9]{1,5}(\\.[0-9]{1,5}){2}")) return "unknown";
        return v;
    }
    static String status(String version,String flag,boolean lsr) {
        if ("0.0.0".equals(version) || (lsr && "-1".equals(flag))) return "invalid response";
        if ("unknown".equals(version) || (lsr && !("0".equals(flag)||"1".equals(flag)))) return "unavailable";
        return "responding";
    }
    static synchronized Map<String,String> mcu() {
        long now=TimeUnit.NANOSECONDS.toMillis(System.nanoTime());
        if (cached!=null && now<next) return cached;
        Map<String,String> result=new LinkedHashMap<>();
        String v=version(attr("mcu_lsr/version")), m=version(attr("mcu_motor/version"));
        String f=attr("mcu_lsr/lsr_enable");
        result.put("mcu_lsr_version",v);
        result.put("mcu_motor_version",m);
        result.put("mcu_lsr_status",status(v,f,true));
        result.put("mcu_motor_status",status(m,null,false));
        result.put("lsr_reported","1".equals(f) ? "enabled" : "0".equals(f) ? "disabled" : "unknown");
        String a=result.get("mcu_lsr_status"), b=result.get("mcu_motor_status");
        if ("invalid response".equals(a) || "invalid response".equals(b)) result.put("mcu_fault","ON");
        else if ("responding".equals(a) && "responding".equals(b)) result.put("mcu_fault","OFF");
        next=now+900000;
        return cached=Collections.unmodifiableMap(result);
    }
    static String margin(boolean fresh,double limit,double current) {
        if (!fresh || !(current>0 && current<180 && limit>0 && limit<180)) return null;
        return String.format(Locale.US,"%.1f",limit-current);
    }
}
