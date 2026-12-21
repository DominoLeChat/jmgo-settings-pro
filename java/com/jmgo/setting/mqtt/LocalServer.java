package com.jmgo.setting.mqtt;

import android.content.Context;
import android.os.*;
import java.io.*;
import java.net.*;
import java.security.SecureRandom;
import java.util.*;
import java.util.concurrent.*;

import org.json.*;
import com.jmgo.setting.diagnostics.DblWake;

/** Explicitly started, expiring, in-memory LAN session independent of MQTT. */
final class LocalServer implements Runnable {
    private static volatile LocalServer current;
    private static volatile String notice="Off";
    private static final int PORT=8787;
    private final Context app;
    private final boolean controls,hardware,files;
    private volatile boolean reached;
    private final Pairing pairing;
    private final long expires=SystemClock.elapsedRealtime()+3600000;
    private volatile ServerSocket listener;
    private volatile String info="Starting local HTTP…";
    private String cache;
    private long sampled=-60000, lastCommand=-10000, settleUntil;
    private final ExecutorService worker=Executors.newSingleThreadExecutor();

    private LocalServer(Context c,boolean write,boolean iris,boolean files) {
        app=c.getApplicationContext();
        this.files=files; controls=write;
        hardware=write && iris;
        pairing=new Pairing(app,files?3:hardware?2:controls?1:0);
    }
    static synchronized void start(Context c,boolean write,boolean iris,boolean files) {
        stop();
        if (!DblWake.supported()) { notice="Requires KD11CN · 1.1.52.6"; return; }
        current=new LocalServer(c,write,iris,files);
        new Thread(current,"JMGO-HTTP").start();
    }
    static synchronized void stop() {
        LocalServer old=current;
        current=null; notice="Off";
        if (old!=null) old.close();
    }
    private void close() {
        try { if (listener!=null) listener.close(); } catch(IOException ignored) {}
        worker.shutdownNow();
    }
    static String status() {
        LocalServer s=current;
        return s==null?notice:s.info+"\n"+s.pairing.display()+(s.reached?"   ·   LAN request received":"   ·   Waiting for browser");
    }
    private boolean active() { return current==this && SystemClock.elapsedRealtime()<expires; }
    private InetAddress address() throws Exception {
        android.net.ConnectivityManager cm=(android.net.ConnectivityManager)app.getSystemService(Context.CONNECTIVITY_SERVICE);
        java.util.LinkedHashSet<android.net.Network> networks=new java.util.LinkedHashSet<>();
        networks.add(cm.getActiveNetwork());
        Collections.addAll(networks,cm.getAllNetworks());
        for(android.net.Network n:networks){
        if(n==null) continue;
        android.net.NetworkCapabilities caps=cm.getNetworkCapabilities(n);
        if (caps==null || caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_VPN) || !(caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_ETHERNET) ||
                caps.hasTransport(android.net.NetworkCapabilities.TRANSPORT_WIFI))) continue;
        android.net.LinkProperties lp=cm.getLinkProperties(n);
        if (lp!=null) for(android.net.LinkAddress a:lp.getLinkAddresses()) {
            InetAddress ip=a.getAddress();
            if (ip instanceof Inet4Address && ip.isSiteLocalAddress()) return ip;
        }
        }
        return null;
    }
    public void run() {
        String end="Session ended";
        try {
            InetAddress ip=address();
            if (ip==null) { end="Connect to a private Wi-Fi or Ethernet network"; return; }
            String host=ip.getHostAddress()+":"+PORT;
            StringBuilder page=new StringBuilder();
            try(BufferedReader br=new BufferedReader(new InputStreamReader(app.getAssets().open("jmgo-console.html"),"UTF-8"))) {
                String s; while ((s=br.readLine())!=null) page.append(s).append('\n');
            }
            String html=page.toString();

            if (!active()) return;
            listener=new ServerSocket();
            listener.setReuseAddress(true);
            listener.bind(new InetSocketAddress(ip,PORT),8);
            LocalHttp.Api api=files?new Transfer(new File(app.getFilesDir(),"transfer"),this::active,this::call):this::call;
            String test="Local check OK";
            try(Socket probe=new Socket()){
                probe.connect(new InetSocketAddress(ip,PORT),1500);
            } catch(IOException e){test="Local check failed";}
            listener.setSoTimeout(2000);
            info="http://"+host+"   ·   "+test+"   ·   "+(files?"File transfer":hardware?"Control + iris":controls?"Control":"Read only")+"   ·   1 hour or standby";
            ThreadPoolExecutor requests=new ThreadPoolExecutor(2,2,0,TimeUnit.SECONDS,new ArrayBlockingQueue<Runnable>(3));
            try {
                while(active()) {
                    try {
                        Socket socket=(Socket)listener.accept();
                        if (!socket.getInetAddress().isSiteLocalAddress()) {socket.close();continue;}
                        if (!ip.equals(address())) {socket.close();end="LAN changed · restart session";break;}
                        if (!ip.equals(socket.getInetAddress())) reached=true;
                        try { requests.execute(()->{
                            try(Socket s=socket) {
                                s.setSoTimeout(files?15000:5000);
                                if (active()) LocalHttp.handle(new BufferedInputStream(s.getInputStream()),
                                    s.getOutputStream(),host,pairing,html,api);
                            } catch(Exception ignored) {}
                        }); } catch(RejectedExecutionException full) { socket.close(); }
                    } catch(SocketTimeoutException ignored) {}
                }
            } finally { requests.shutdown(); }
        } catch(Exception x) { end="HTTP unavailable · "+x.getClass().getSimpleName(); }
        finally {
            close();
            synchronized(LocalServer.class) { if (current==this) { notice=end; current=null; } }
        }
    }
    private String call(String route,String payload) throws Exception {
        Future<String> f=worker.submit(()-> {
            if (!active()) throw new IOException();
            return route.equals("state")?snapshot():command(payload);
        });
        try { return f.get(12,TimeUnit.SECONDS); } finally { f.cancel(false); }
    }
    private boolean allowed(Ent e) { return controls && e.controllable() && (e.level!=3 || hardware); }
    private boolean awake() { return ((PowerManager)app.getSystemService(Context.POWER_SERVICE)).isInteractive(); }
    private String snapshot() throws Exception {
        long now=SystemClock.elapsedRealtime();
        if(!awake())throw new IOException("Asleep");
        if(now<settleUntil && now-sampled>=1600){
            Sources.invalidate("ai_dbl");
            cache=null;
        }
        if(cache!=null && now-sampled<10000 && !Sources.due()){
            JSONObject cached=new JSONObject(cache);
            return cached.put("age",cached.optLong("age",0)+now-sampled).toString();
        }
        MqttService svc=MqttService.get(app);
        Sources src=new Sources(app,svc);
        boolean awake=awake();
        JSONArray items=new JSONArray();
        for (Ent e:Ent.ALL) {
            if (!active()) throw new IOException("Session closed");
            if (e.sensitive) continue;
            String v=null;
            try { if (awake) v=src.read(e); } catch(Exception ignored) {}
            if (e.key.equals("power")) v=awake?"ON":"OFF";
            JSONObject o=new JSONObject().put("key",e.key).put("name",e.name).put("group",e.group)
                .put("value",v==null?JSONObject.NULL:v).put("unit",e.unit);
            if (awake && allowed(e) && Controls.normalize(e,v)!=null) {
                o.put("type",e.ctl);
                if (e.options!=null) o.put("options",new JSONArray(Arrays.asList(e.options)));
                if ("number".equals(e.ctl)) o.put("min",e.min).put("max",e.max).put("step",e.step);
            }
            items.put(o);
        }
        sampled=SystemClock.elapsedRealtime();
        return cache=new JSONObject().put("items",items).put("mqtt",svc.statusText()).put("controls",controls).put("files",files)
            .put("expires",Math.max(0,(expires-sampled)/60000)).put("time",System.currentTimeMillis()).put("sample",src.monitor().optLong("ts",0)*1000L).put("age",Math.max(0,System.currentTimeMillis()-src.monitor().optLong("ts",0)*1000L)).toString();
    }
    private String command(String input) throws Exception {
        String[] parts=input.split("=",2);
        String k=parts[0],v=parts[1],result="denied";
        Ent e=Ent.find(k);
        long now=SystemClock.elapsedRealtime();
        if (controls && awake() && active()) {
            if (now-lastCommand<350) result="busy";
            else {
                lastCommand=now;
                if (e!=null && allowed(e)) {
                    if (!active()) return new JSONObject().put("result","expired").toString();
                    result=Cmds.exec(app,e,v);
                    if ("ok".equals(result)) {
                        MqttService.get(app).changed(k);
                        if("gaming_mode".equals(k) || "ai_dbl".equals(k)) settleUntil=now+12000;
                        Sources.invalidate(k);
                        cache=null;
                        Thread.sleep(400);
                    }
                }
            }
        }
        return new JSONObject().put("result",result).toString();
    }
}
