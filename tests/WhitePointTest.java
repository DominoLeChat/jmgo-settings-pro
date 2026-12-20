package com.jmgo.setting.mqtt;

import java.util.HashMap;

public final class WhitePointTest {
    private static void check(boolean ok) {
        if (!ok) throw new AssertionError();
    }
    public static void main(String[] args) {
        final HashMap<String,String> values=new HashMap<>();
        WhitePoint.Store store=new WhitePoint.Store() {
            public String read(String key) { return values.get(key); }
            public void save(String key,String value) { values.put(key,value); }
        };
        String on=WhitePoint.key("MOVIE",1), off=WhitePoint.key("MOVIE",0);
        WhitePoint a=WhitePoint.parse("6500,-0.0060"), b=WhitePoint.parse("6000,-0.020");
        check(WhitePoint.select(store,on,a,false)==null);
        check(WhitePoint.select(store,off,a,false)==null);
        check(WhitePoint.select(store,off,b,true)==null);
        check(WhitePoint.select(store,on,b,false).pack().equals("6500,-0.006"));
        check(WhitePoint.select(store,off,a,false).pack().equals("6000,-0.02"));
        check(WhitePoint.select(store,on,a,false)==null);
        check(WhitePoint.select(store,WhitePoint.key("GAME",1),b,false)==null);
        check(WhitePoint.select(store,on,b,false).kelvin==6500);
        check(WhitePoint.select(store,WhitePoint.key("MOVIE",-1),b,true)==null);
        check(WhitePoint.select(store,on,null,true)==null);
        check(values.size()==3 && store.read(on).equals(a.pack()));
        for (String bad:new String[]{"", "6000,-0.2","6500,-0.06","0,0","6500,NaN","6500,null","20000,0"})
            check(WhitePoint.parse(bad)==null);
        check(WhitePoint.parse("4000,-0.032")!=null && WhitePoint.parse("19000,+0.032")!=null);
        System.out.println("White point profiles passed");
    }
}
