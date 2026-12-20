package com.jmgo.setting.mqtt;

import java.math.BigDecimal;

/** KD11CN custom colour editor values, stored together to avoid mixed pairs. */
final class WhitePoint {
    final int kelvin;
    final String duv;

    private WhitePoint(int k, String d) { kelvin=k; duv=d; }

    static WhitePoint parse(String raw) {
        if (raw==null) return null;
        String[] parts=raw.split(",",-1);
        if (parts.length!=2 || !parts[1].matches("[+-]?[0-9]{1,2}([.][0-9]{1,9})?")) return null;
        try {
            int k=Integer.parseInt(parts[0]);
            BigDecimal d=new BigDecimal(parts[1]);
            if (k<4000 || k>19000 || d.abs().compareTo(new BigDecimal("0.032"))>0) return null;
            return new WhitePoint(k,d.stripTrailingZeros().toPlainString());
        } catch (NumberFormatException e) { return null; }
    }

    String pack() { return kelvin+","+duv; }

    static String key(String mode,int dbl) {
        return mode==null || (dbl!=0 && dbl!=1) ? null : mode+"."+dbl;
    }

    interface Store {
        String read(String key);
        void save(String key,String value);
    }

    // Learn the first reading in each slot. Only editor actions replace a learned pair.
    static WhitePoint select(Store store,String key,WhitePoint live,boolean edit) {
        if (key==null || live==null) return null;
        String saved=store.read(key);
        if (edit || saved==null) {
            store.save(key,live.pack());
            return null;
        }
        WhitePoint target=parse(saved);
        return target==null || target.pack().equals(live.pack()) ? null : target;
    }
}
