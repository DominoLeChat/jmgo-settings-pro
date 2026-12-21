package com.jmgo.setting.mqtt;

import java.io.*;
import java.net.*;
import java.nio.charset.StandardCharsets;
import java.util.regex.*;

/** HCFR Raspberry Pi output. One locally chosen PC, no general control channel. */
final class PGenerator implements AutoCloseable {
    interface Screen {boolean show(String value)throws Exception;void status(String text);}
    private final Screen screen;
    private final InetAddress pc;
    private volatile ServerSocket listener;
    private volatile Socket client;
    private volatile DatagramSocket discovery;
    private volatile boolean closed;
    PGenerator(InetAddress pc,Screen screen){this.pc=pc;this.screen=screen;}
    static InetAddress pc(String ip)throws IOException{
        if(!ip.matches("[0-9]{1,3}(\\.[0-9]{1,3}){3}"))throw new IOException();
        InetAddress a=InetAddress.getByName(ip);
        if(!a.isSiteLocalAddress()||!ip.equals(a.getHostAddress()))throw new IOException();
        return a;
    }
    void serve(InetAddress ip,int tcp,int udp){
        try {
            listen(ip,tcp,udp,null);
        } catch(Exception failure){
            if(closed)return;
            String reason=failure.getMessage();
            if(tcp!=85){screen.status(reason);return;}
            try{listen(ip,8788,0,reason);}
            catch(Exception second){if(!closed)screen.status(second.getMessage()+" · use HCFR bridge");}
        } finally {close();}
    }
    private void listen(InetAddress ip,int tcp,int udp,String reason)throws IOException{
        String step="TCP "+tcp;
        try(ServerSocket s=new ServerSocket()){
            listener=s;
            if(closed)return;
            s.setReuseAddress(true);
            s.bind(new InetSocketAddress(ip,tcp),1);
            step="UDP "+udp;
            try(DatagramSocket d=udp==0?null:new DatagramSocket(udp)){
                discovery=d;
                if(closed)return;
                if(d!=null)new Thread(()->discover(d),"HCFR-UDP").start();
                String ready=(d==null?"Relay "+ip.getHostAddress()+":8788 · "+reason:
                    "Ready · "+ip.getHostAddress()+" · PC "+pc.getHostAddress());
                screen.status(ready);
                step="TCP "+tcp;
                while(!closed){
                    try(Socket peer=s.accept()){
                        if(closed||!peer.getInetAddress().equals(pc))continue;
                        client=peer;
                        if(closed)return;
                        peer.setSoTimeout(300000);peer.setTcpNoDelay(true);
                        screen.status("Connected · waiting for a patch");
                        try{session(peer.getInputStream(),peer.getOutputStream(),screen);}
                        catch(Exception e){if(!closed)screen.status("Patch interrupted · reconnect");continue;}
                        if(!closed)screen.status(ready);
                    }
                }
            }
        }catch(IOException|SecurityException e){
            String msg=String.valueOf(e.getMessage());
            throw new IOException(step+" "+(msg.contains("EACCES")?"denied":
                msg.contains("EADDRINUSE")?"busy":e.getClass().getSimpleName()),e);
        }
    }
    private void discover(DatagramSocket d){
        byte[] response="This is a PGenerator".getBytes(StandardCharsets.US_ASCII);
        while(!closed)try{
            DatagramPacket p=new DatagramPacket(new byte[64],64);
            d.receive(p);
            if(pc.equals(p.getAddress())&&new String(p.getData(),0,p.getLength(),StandardCharsets.US_ASCII).trim().equals("Who is a PGenerator"))
                d.send(new DatagramPacket(response,response.length,p.getSocketAddress()));
        }catch(IOException e){return;}
    }
    public void close(){
        closed=true;
        if(discovery!=null)discovery.close();
        try{if(listener!=null)listener.close();}catch(IOException ignored){}
        try{if(client!=null)client.close();}catch(IOException ignored){}
    }
    static void session(InputStream in,OutputStream out,Screen screen)throws Exception{
        BufferedInputStream stream=new BufferedInputStream(in);
        StringBuilder b=new StringBuilder();int ch;
        while((ch=stream.read())>=0){
            if(ch!=2){if(b.length()>=4096)throw new IOException();b.append((char)ch);continue;}
            if(stream.read()!=13)throw new IOException();
            String cmd=b.toString();b.setLength(0);
            if(cmd.equals("CMD:GET_RESOLUTION")||cmd.equals("CMD:GET_GPU_MEMORY")){
                out.write((cmd.endsWith("RESOLUTION")?"OK:3840x2160\0":"OK:192\0").getBytes(StandardCharsets.US_ASCII));
                out.flush();
            }else if(cmd.startsWith("RGB=RECTANGLE")||cmd.equals("TESTTEMPLATE:PatternDynamic:0,0,0")){
                String value=cmd.startsWith("TEST")?"3840.2160.0.0.0.0.0.0":parse(cmd);
                if(!screen.show(value))throw new IOException();
            }
        }
    }
    private static final Pattern RECT=Pattern.compile("RGB=RECTANGLE;([0-9]{1,4}),([0-9]{1,4});[0-9]{1,3};([0-9]{1,3}),([0-9]{1,3}),([0-9]{1,3});([0-9]{1,3}),([0-9]{1,3}),([0-9]{1,3})(?:;-?\\d+(?:,-?\\d+){1,3})?;?");
    static String parse(String cmd)throws IOException{
        Matcher m=RECT.matcher(cmd);
        if(!m.matches())throw new IOException();
        StringBuilder value=new StringBuilder();
        for(int i=1;i<=8;i++){
            int v=Integer.parseInt(m.group(i));
            if(v>(i==1?3840:i==2?2160:255)||(i<3&&v==0))throw new IOException();
            if(i>1)value.append('.');
            value.append(v);
        }
        return value.toString();
    }
}
