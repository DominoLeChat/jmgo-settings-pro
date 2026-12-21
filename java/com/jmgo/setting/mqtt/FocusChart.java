package com.jmgo.setting.mqtt;

import android.graphics.*;
import android.view.*;
import android.widget.*;
import java.io.File;
import java.lang.ref.WeakReference;
import java.util.*;

public final class FocusChart extends UhdSurface {
    private static WeakReference<FocusChart> current=new WeakReference<>(null);
    private final Paint p=new Paint();
    private final ArrayList<File> photos=new ArrayList<>();
    private int index;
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
        group.addView(chart,new ViewGroup.LayoutParams(-1,-1));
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
        int count=photos.size()+2;
        index=(index+delta+count)%count;photo=null;redraw();
        int selected=index;
        if(selected<2)return;
        loader.execute(()->{
            if(selected!=index)return;
            String name=photos.get(selected-2).getPath();
            BitmapFactory.Options opts=new BitmapFactory.Options();
            opts.inJustDecodeBounds=true;
            opts.inSampleSize=1;
            BitmapFactory.decodeFile(name,opts);
            if(opts.outWidth<1||opts.outHeight<1||Math.max(opts.outWidth,opts.outHeight)>16384)return;
            while(opts.outWidth/opts.inSampleSize>3840||opts.outHeight/opts.inSampleSize>2160)opts.inSampleSize*=2;
            opts.inJustDecodeBounds=false;
            Bitmap image=BitmapFactory.decodeFile(name,opts);
            post(()->{if(isAttachedToWindow()&&index==selected){photo=image;redraw();}});
        });
    }
    void paintChart(Canvas c){
        c.drawColor(0xff151515);
        c.scale(c.getWidth()/3840f,c.getHeight()/2160f);
        if(index==0){
            p.setColor(0xff696969);
            for(int x=0;x<3840;x+=120)c.drawRect(x,0,x+2,2160,p);
            for(int y=0;y<2160;y+=120)c.drawRect(0,y,3840,y+2,p);
            p.setColor(Color.WHITE);
            for(int x=160;x<3840;x+=880)for(int y=160;y<2160;y+=920)
                for(int r=4;r<=144;r+=6){p.setStyle(Paint.Style.STROKE);p.setStrokeWidth(2);c.drawCircle(x,y,r,p);}
            p.setStyle(Paint.Style.FILL);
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
        p.setColor(0xff121920);c.drawRect(1170,2010,2670,2110,p);
        p.setTextAlign(Paint.Align.CENTER);p.setTextSize(42);p.setColor(Color.WHITE);p.setAntiAlias(true);
        c.drawText("↑ ↓ Focus     ← → Chart "+(index+1)+" / "+(photos.size()+2)+"     "+width+" × "+height,1920,2074,p);
        p.setAntiAlias(false);
    }
}
