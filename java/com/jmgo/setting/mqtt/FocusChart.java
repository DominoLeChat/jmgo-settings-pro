package com.jmgo.setting.mqtt;

import android.graphics.*;
import android.view.*;
import android.widget.*;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.*;

public final class FocusChart extends View {
    private static WeakReference<FocusChart> current=new WeakReference<>(null);
    private final Paint p=new Paint();
    private final ArrayList<File> photos=new ArrayList<>();
    private volatile int index;
    private FrameLayout stage;
    private SurfaceView layer;
    private int bufferW,bufferH;
    private final Runnable fallback=()->{
        if(layer!=null&&bufferW==0)dropLayer();
    };
    private void dropLayer(){
        removeCallbacks(fallback);
        SurfaceView old=layer;
        layer=null;bufferW=bufferH=0;
        if(old!=null)stage.removeView(old);
        invalidate();
    }
    private void uhd(){
        SurfaceView v=new SurfaceView(getContext());
        layer=v;
        v.setZOrderOnTop(true);
        v.setFocusable(false);
        v.getHolder().setFixedSize(3840,2160);
        v.getHolder().addCallback(new SurfaceHolder.Callback(){
            public void surfaceCreated(SurfaceHolder h){}
            public void surfaceDestroyed(SurfaceHolder h){
                if(layer==v){bufferW=bufferH=0;invalidate();}
            }
            public void surfaceChanged(SurfaceHolder h,int format,int w,int height){
                if(layer!=v)return;
                try{
                    Canvas c=h.lockCanvas();
                    if(c==null)return;
                    try{
                        bufferW=c.getWidth();bufferH=c.getHeight();
                        drawTarget(c,bufferW,bufferH,true);
                    }finally{h.unlockCanvasAndPost(c);}
                }catch(RuntimeException error){post(()->{if(layer==v)dropLayer();});}
            }
        });
        stage.addView(v,-1,-1);
        postDelayed(fallback,1600);
    }
    private Bitmap photo;
    private static final java.util.concurrent.ExecutorService loader=java.util.concurrent.Executors.newSingleThreadExecutor();
    private FocusChart(View root){
        super(root.getContext());
        File[] list=new File(getContext().getFilesDir(),"transfer").listFiles();
        if(list!=null)for(File f:list)if(Transfer.safe(f.getName())&&f.getName().matches("(?i).*\\.(png|jpe?g|webp)"))photos.add(f);
        Collections.sort(photos);
    }
    public static void attach(View root){
        if(!(root instanceof ViewGroup))return;
        ViewGroup group=(ViewGroup)root;
        FocusChart chart=new FocusChart(root);
        group.removeAllViews();
        chart.stage=new FrameLayout(root.getContext());
        chart.stage.addView(chart,-1,-1);
        group.addView(chart.stage,new ViewGroup.LayoutParams(-1,-1));
        current=new WeakReference<>(chart);
    }
    public static boolean key(KeyEvent event){
        FocusChart c=current.get();
        int k=event.getKeyCode();
        if(c==null||!c.isShown()||(k!=21&&k!=22))return false;
        if(event.getAction()==0&&event.getRepeatCount()==0)c.next(k==21?-1:1);
        return true;
    }
    private void next(int delta){
        int count=photos.size()+4;
        index=(index+delta+count)%count;photo=null;invalidate();
        int selected=index;
        dropLayer();
        if(selected==2){
            try{uhd();}catch(RuntimeException unavailable){dropLayer();}
            return;
        }
        if(selected<4)return;
        loader.execute(()->{
            if(selected!=index)return;
            String name=photos.get(selected-4).getPath();
            BitmapFactory.Options opts=new BitmapFactory.Options();
            opts.inJustDecodeBounds=true;
            opts.inSampleSize=1;
            BitmapFactory.decodeFile(name,opts);
            if(opts.outWidth<1||opts.outHeight<1||Math.max(opts.outWidth,opts.outHeight)>16384)return;
            while(opts.outWidth/opts.inSampleSize>3840||opts.outHeight/opts.inSampleSize>2160)opts.inSampleSize*=2;
            opts.inJustDecodeBounds=false;
            Bitmap image=BitmapFactory.decodeFile(name,opts);
            post(()->{if(isAttachedToWindow()&&index==selected){photo=image;invalidate();}});
        });
    }
    protected void onDraw(Canvas c){
        if(index==3){
            p.setAntiAlias(true);
            p.setTextAlign(Paint.Align.CENTER);
            p.setTextSize(getHeight()*.026f);
            p.setColor(0xe010141a);
            c.drawRect(getWidth()*.19f,getHeight()*.91f,getWidth()*.81f,getHeight()*.975f,p);
            p.setColor(Color.WHITE);
            c.drawText("Live source   ·   Show UHD target on HDMI    ↑ ↓ Focus    ← → Chart",getWidth()*.5f,getHeight()*.95f,p);
            p.setAntiAlias(false);
            return;
        }
        drawTarget(c,getWidth(),getHeight(),false);
    }
    private void drawTarget(Canvas c,int w,int h,boolean surface){
        c.drawColor(0xff151515);
        c.scale(w/3840f,h/2160f);
        if(index==0){
            p.setColor(0xff696969);
            for(int x=0;x<3840;x+=120)c.drawRect(x,0,x+2,2160,p);
            for(int y=0;y<2160;y+=120)c.drawRect(0,y,3840,y+2,p);
            p.setColor(Color.WHITE);
            for(int x=160;x<3840;x+=880)for(int y=160;y<2160;y+=920)
                for(int r=4;r<=144;r+=6){p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(2);c.drawCircle(x,y,r,p);}
            p.setStyle(Paint.Style.FILL);
        }else if(index==2){
            p.setColor(Color.WHITE);
            for(int x:new int[]{212,1920,3628})for(int y:new int[]{212,1080,1810}){
                for(int n=1;n<=4;n++){
                    int left=x-180+((n-1)%2)*186,top=y-180+((n-1)/2)*186;
                    for(int i=0;i<168;i+=2*n){
                        c.drawRect(left+i,top,left+i+n,top+80,p);
                        c.drawRect(left,top+88+i,left+168,top+88+i+n,p);
                        if(i+2*n>=80)break;
                    }
                    for(int i=2*n*((80+2*n-1)/(2*n));i<168;i+=2*n)
                        c.drawRect(left+i,top,left+i+n,top+80,p);
                }
            }
        }else if(index==1){
            p.setColor(Color.WHITE);
            for(int x=0;x<3840;x+=480)for(int y=0;y<2160;y+=360){
                int width=1+x/960;
                for(int i=0;i<336;i+=2*width)
                    if(y%720==0)c.drawRect(x+i,y,x+i+width,y+336,p);
                    else c.drawRect(x,y+i,x+336,y+i+width,p);
            }
        }else if(photo!=null){
            float ratio=Math.min(3840f/photo.getWidth(),2160f/photo.getHeight());
            float x=photo.getWidth()*ratio/2,y=photo.getHeight()*ratio/2;
            c.drawBitmap(photo,null,new RectF(1920-x,1080-y,1920+x,1080+y),null);
        }
        p.setColor(0xff121920);c.drawRect(740,2010,3100,2110,p);
        p.setTextAlign(Paint.Align.CENTER);p.setTextSize(42);p.setColor(Color.WHITE);p.setAntiAlias(true);
        c.drawText((surface?"Buffer ": "Window ")+w+" × "+h+"     ↑ ↓ Focus     ← → Chart "+(index+1)+" / "+(photos.size()+4)+"     Back to close",1920,2074,p);
        p.setAntiAlias(false);
    }
}
