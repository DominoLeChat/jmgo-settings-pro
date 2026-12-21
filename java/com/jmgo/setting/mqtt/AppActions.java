package com.jmgo.setting.mqtt;

import android.content.*;
import android.content.pm.*;
import android.os.*;
import android.view.*;
import android.widget.*;
import java.util.concurrent.*;
import java.util.concurrent.atomic.AtomicBoolean;

final class AppActions {
    private static final AtomicBoolean busy=new AtomicBoolean();
    private static final String API="com.jmgo.systemapi";
    enum Action {
        REMOVE("Uninstall","Uninstall this app and delete its data?","uninstallPkg"),
        DATA("Clear data","Delete all settings, accounts and files for this app?","clearPkgData"),
        CACHE("Clear all app caches","Clear cached files for ALL apps on this projector?","clearAllAppCache");
        final String label,question,method;
        Action(String label,String question,String method){this.label=label;this.question=question;this.method=method;}
    }
    static void confirm(View anchor,String title,String message,Runnable action){
        android.app.Dialog dialog=Management.attached(anchor);
        View panel=LayoutInflater.from(anchor.getContext()).inflate(0x7f0d0070,null);
        TextView heading=panel.findViewById(0x7f0a017f),text=panel.findViewById(0x7f0a017d);
        Button yes=panel.findViewById(0x7f0a017e),no=panel.findViewById(0x7f0a017c);
        heading.setText(title);heading.setTextSize(18);
        text.setText(message);text.setSingleLine(false);text.setTextSize(14);
        ViewGroup parent=(ViewGroup)text.getParent();
        parent.getLayoutParams().height=-2;text.getLayoutParams().height=-2;
        no.setText("Cancel");yes.setText("Continue");
        no.setOnClickListener(v->dialog.dismiss());
        yes.setOnClickListener(v->{dialog.dismiss();anchor.post(()->{if(anchor.isShown())action.run();});});
        dialog.setContentView(panel);dialog.show();dialog.getWindow().setLayout(-1,-1);no.requestFocus();
    }
    static void ask(View root,ApplicationInfo target,Action action){
        Context c=root.getContext().getApplicationContext();
        String pkg=target==null?null:target.packageName;
        confirm(root,action.label,action.question+(pkg==null?"":"\n"+pkg),()->{
            if(!busy.compareAndSet(false,true))return;
            new Thread(()->{
                boolean bound=false;
                String status="JMGO app service unavailable";
                CountDownLatch ready=new CountDownLatch(1);
                IBinder[] binder=new IBinder[1];
                ServiceConnection connection=new ServiceConnection(){
                    public void onServiceConnected(ComponentName n,IBinder b){binder[0]=b;ready.countDown();}
                    public void onServiceDisconnected(ComponentName n){}
                };
                try{
                    bound=c.bindService(new Intent().setClassName(API,API+".SettingService"),connection,Context.BIND_AUTO_CREATE);
                    if(bound&&ready.await(4,TimeUnit.SECONDS)&&binder[0]!=null){
                        Object svc=Rf.scall(API+".ISettings$Stub","asInterface",binder[0]);
                        if(action==Action.CACHE)Rf.call(svc,action.method);
                        else{
                            ApplicationInfo a=c.getPackageManager().getApplicationInfo(pkg,0);
                            if(a.uid!=target.uid||a.uid<10000||a.uid==android.os.Process.myUid()||
                                (a.flags&(ApplicationInfo.FLAG_SYSTEM|ApplicationInfo.FLAG_UPDATED_SYSTEM_APP))!=0)
                                throw new SecurityException();
                            Rf.call(svc,action.method,pkg);
                        }
                        status=action.label+" requested · reopen Apps to check";
                    }
                }catch(Exception e){status="Request failed or unavailable";}
                finally{
                    if(bound)try{c.unbindService(connection);}catch(Exception ignored){}
                    busy.set(false);
                    String result=status;
                    new Handler(Looper.getMainLooper()).post(()->Toast.makeText(c,result,Toast.LENGTH_LONG).show());
                }
            },"JMGO-Apps").start();
        });
    }
}
