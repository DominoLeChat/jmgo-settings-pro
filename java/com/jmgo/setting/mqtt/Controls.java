package com.jmgo.setting.mqtt;

import java.math.BigDecimal;
import java.util.Locale;

final class Controls {
    static String normalize(Ent e,String v) {
        if (v==null || v.length()>48 || e==null || e.ctl==null) return null;
        v=v.trim();
        if ("switch".equals(e.ctl))
            return "ON".equalsIgnoreCase(v)||"OFF".equalsIgnoreCase(v) ? v.toUpperCase(Locale.US) : null;
        if ("select".equals(e.ctl)) for (String o:e.options) if (o.equalsIgnoreCase(v)) return o;
        if ("number".equals(e.ctl) && v.matches("-?[0-9]+([.][0-9]+)?")) {
            try {
                BigDecimal n=new BigDecimal(v);
                if (n.compareTo(BigDecimal.valueOf(e.min))<0 || n.compareTo(BigDecimal.valueOf(e.max))>0 ||
                    n.subtract(BigDecimal.valueOf(e.min)).remainder(BigDecimal.valueOf(e.step)).signum()!=0) return null;
                return n.stripTrailingZeros().toPlainString();
            } catch (NumberFormatException ignored) {}
        }
        return null;
    }
}
