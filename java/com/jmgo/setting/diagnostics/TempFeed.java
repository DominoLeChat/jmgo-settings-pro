package com.jmgo.setting.diagnostics;

import android.os.Binder;
import android.os.Bundle;
import android.os.IBinder;
import android.os.Message;
import android.os.Parcel;
import android.os.RemoteException;
import android.os.SystemClock;
import android.util.Log;
import org.json.JSONException;
import org.json.JSONObject;

/**
 * Temperatures that the JMGO service sends after each of its own checks, about every 10 s. Listening reads nothing
 * from the projector. Monitor asks the service itself while no recent message is available.
 */
public final class TempFeed {
    private static final String TAG="JMGO_TEMP_FEED", NAME="jmgo_setting_pro";
    private static final String DLP="com.jmgo.middleware.dlp.IJmGODlpManagerService";
    private static final String LISTENER="com.jmgo.middleware.dlp.IEventListener";
    private static final int ADD=8, REMOVE=9;

    private static final FeedClock clock=new FeedClock();
    private static IBinder service;
    private static String last;
    private TempFeed() {}

    private static final Binder listener=new Binder() {
        @Override protected boolean onTransact(int code,Parcel data,Parcel reply,int flags) throws RemoteException {
            if (code!=FIRST_CALL_TRANSACTION) return super.onTransact(code,data,reply,flags);
            data.enforceInterface(LISTENER);
            if (data.readInt()!=0) received(Message.CREATOR.createFromParcel(data));
            return true;
        }
    };

    private static void received(Message message) {
        try {
            Bundle values=message.getData();
            JSONObject json=new JSONObject();
            for (String key : values.keySet()) {
                Object v=values.get(key);
                if (key.endsWith("_temperatures") && v instanceof Float) json.put(key,String.valueOf(v));
            }
            if (!json.has("laser1_temperatures")) return;
            synchronized (TempFeed.class) {
                if (clock.received(SystemClock.elapsedRealtime())) last=json.toString();
            }
        } catch (JSONException | RuntimeException e) { Log.w(TAG,"Message skipped",e); }
    }

    /** Called by Monitor on its own thread. Null when Monitor must ask the service. */
    public static String latest(IBinder dlp) {
        long now=SystemClock.elapsedRealtime();
        boolean register;
        synchronized (TempFeed.class) {
            register=clock.register(now,dlp!=service);
            service=dlp;
        }
        if (register) {
            try {
                // The service keeps the name of a client that died and refuses it afterwards. Free it first.
                call(dlp,REMOVE);
                if (!call(dlp,ADD)) Log.w(TAG,"Registration refused");
            } catch (RemoteException | RuntimeException e) { Log.w(TAG,"Registration failed",e); }
        }
        synchronized (TempFeed.class) { return clock.recent(now) ? last : null; }
    }

    private static boolean call(IBinder dlp,int code) throws RemoteException {
        Parcel in=Parcel.obtain(), out=Parcel.obtain();
        try {
            in.writeInterfaceToken(DLP);
            in.writeString(NAME);
            in.writeStrongBinder(listener);
            if (!dlp.transact(code,in,out,0)) return false;
            out.readException();
            return out.readInt()!=0;
        } finally { in.recycle(); out.recycle(); }
    }

    /** Seconds since the service last measured. 0 while it has sent nothing. */
    public static int age() {
        synchronized (TempFeed.class) { return clock.age(SystemClock.elapsedRealtime()); }
    }

    /** The service reports exactly 10 or 11 °C when it could not read the DMD. */
    public static String clean(String json) {
        try {
            JSONObject o=new JSONObject(json);
            if (!FeedClock.placeholder(o.optDouble("dmd_temperatures",Double.NaN))) return json;
            o.remove("dmd_temperatures");
            return o.toString();
        } catch (JSONException | RuntimeException e) { return json; }
    }
}
