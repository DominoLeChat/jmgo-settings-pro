package com.jmgo.setting.mqtt;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.security.*;
import java.util.*;

final class Pairing implements LocalHttp.Access {
    private final SharedPreferences store;
    private final SecureRandom rng=new SecureRandom();
    private final long deadline=SystemClock.elapsedRealtime()+300000;
    private final String pin=String.format(Locale.US,"%06d",rng.nextInt(1000000));
    private int attempts=5;
    Pairing(Context c,int mode) {store=c.getSharedPreferences("lan_devices_"+mode,0);}
    static void revoke(Context c) {
        for(int i=0;i<8;i++) c.getSharedPreferences("lan_devices_"+i,0).edit().clear().apply();
    }
    synchronized String shortCode(){
        return attempts>0&&SystemClock.elapsedRealtime()<deadline?pin+" · "+attempts+" tries":"Closed · choose New pairing code";
    }
    synchronized String display(){
        return attempts>0 && SystemClock.elapsedRealtime()<deadline ? "Pairing code   "+pin+"   ·   5 min" : "Pairing closed · restart to add a device";
    }
    private static String hash(String token) throws Exception {
        byte[] bytes=MessageDigest.getInstance("SHA-256").digest(token.getBytes("US-ASCII"));
        return android.util.Base64.encodeToString(bytes,10);
    }
    public synchronized String pair(String s) throws Exception {
        if(attempts<=0 || SystemClock.elapsedRealtime()>=deadline) return null;
        attempts--;
        if(!MessageDigest.isEqual(pin.getBytes("US-ASCII"),s.getBytes("US-ASCII"))) return null;
        attempts=0;
        byte[] bytes=new byte[32];rng.nextBytes(bytes);
        String t=android.util.Base64.encodeToString(bytes,10);
        long now=System.currentTimeMillis();
        SharedPreferences.Editor edit=store.edit();
        int count=0;long min=Long.MAX_VALUE;String first=null;
        for(String key:store.getAll().keySet()){
            long expiry=store.getLong(key,0);
            if(expiry<=now) edit.remove(key);
            else {count++;if(expiry<min){first=key;min=expiry;}}
        }
        if(count>=8 && first!=null) edit.remove(first);
        edit.putLong(hash(t),now+2592000000L).apply();
        return t;
    }
    public synchronized boolean valid(String t) throws Exception {
        return t.length()==44 && store.getLong(hash(t),0)>System.currentTimeMillis();
    }
    public synchronized void forget(String t) throws Exception {store.edit().remove(hash(t)).apply();}
}
