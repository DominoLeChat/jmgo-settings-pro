package com.jmgo.setting.mqtt;

import java.io.*;
import java.util.function.BooleanSupplier;
import java.nio.charset.StandardCharsets;
import java.util.StringJoiner;

/** One private, flat inbox. No paths, executable content, inline previews or overwrites. */
final class Transfer implements LocalHttp.Api {
    private final File dir;
    private final boolean write;
    private final BooleanSupplier active;
    private final LocalHttp.Api api;
    Transfer(File dir, BooleanSupplier active, LocalHttp.Api api, boolean write) {
        this.write=write;
        this.dir=dir; this.active=active; this.api=api;
    }
    public String call(String route,String command)throws Exception {return api.call(route,command);}
    static boolean safe(String name){
        return name.matches("[a-zA-Z0-9][a-zA-Z0-9_-]{0,69}\\.(?i:jpg|jpeg|png|webp|txt|pdf|mp3|mp4)") ;
    }
    public boolean files(String request,boolean same,String length,InputStream in,OutputStream out)throws Exception{
        if(!active.getAsBoolean())return false;
        String[] parts=request.split(" ");
        if(parts.length!=3||!"HTTP/1.1".equals(parts[2]))return false;
        boolean get=parts[0].equals("GET");
        if(!get&&(!write||!(same&&parts[0].equals("POST"))))return false;
        if(!dir.isDirectory()&&!dir.mkdirs())return false;
        if(get&&parts[1].equals("/files")){
            StringJoiner files=new StringJoiner(",","[","]");
            File[] list=dir.listFiles();
            if(list!=null)for(File f:list)if(safe(f.getName())&&f.isFile())
                // safe() accepts no characters requiring a JSON escape.
                files.add("{\"name\":\""+f.getName()+"\",\"bytes\":"+f.length()+"}");
            LocalHttp.send(out,200,"application/json",files.toString()); return true;
        }
        String[] path=parts[1].split("/",-1);
        if(path.length!=3||!path[0].isEmpty()||!safe(path[2]))return false;
        File file=new File(dir,path[2]);
        if(!file.getCanonicalFile().equals(file.getAbsoluteFile()))return false;
        if(get&&path[1].equals("download")&&file.isFile()){
            try(FileInputStream src=new FileInputStream(file)){
                String h="HTTP/1.1 200 OK\r\nConnection: close\r\nCache-Control: no-store\r\nContent-Type: application/octet-stream\r\nX-Content-Type-Options: nosniff\r\nContent-Disposition: attachment; filename=\""+path[2]+"\"\r\nContent-Length: "+src.getChannel().size()+"\r\n\r\n";
                out.write(h.getBytes(StandardCharsets.US_ASCII));
                copy(src,out,src.getChannel().size());
            }
            return true;
        }
        if(get)return false;
        boolean ok=false;
        if(path[1].equals("delete")&&"0".equals(length)){
            synchronized(Transfer.class){ok=active.getAsBoolean()&&file.isFile()&&file.delete();}
        } else if(path[1].equals("upload")&&length!=null&&length.matches("[0-9]{1,8}")){
            int n=Integer.parseInt(length);
            if(n<1||n>12*1024*1024)return false;
            File temp=File.createTempFile("inbox-", ".part",dir.getParentFile());
            try{
                try(FileOutputStream dst=new FileOutputStream(temp)){copy(in,dst,n);}
                synchronized(Transfer.class){
                    long total=n;
                    File[] list=dir.listFiles();
                    if(list!=null&&list.length<64){
                        for(File f:list)total+=f.length();
                        ok=total<=64*1024*1024&&active.getAsBoolean()&&!file.exists()&&temp.renameTo(file);
                    }
                }
            } finally {temp.delete();}
        } else return false;
        LocalHttp.send(out,ok?200:409,"application/json",ok?"{}":"{\"error\":\"Name or quota\"}");return true;
    }
    private void copy(InputStream src, OutputStream dst,long remaining)throws IOException{
        byte[] b=new byte[32768];
        while(remaining>0&&active.getAsBoolean()){
            int n=src.read(b,0,(int)Math.min(b.length,remaining));
            if(n<1)throw new EOFException();
            dst.write(b,0,n);remaining-=n;
        }
        if(remaining>0)throw new IOException();
    }
}
