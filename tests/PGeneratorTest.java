package com.jmgo.setting.mqtt;
import java.io.*;
import java.util.*;
import java.net.*;
import java.nio.charset.StandardCharsets;

public class PGeneratorTest {
    static void check(boolean ok){if(!ok)throw new AssertionError();}
    public static void main(String[] args)throws Exception{
        List<String> frames=Collections.synchronizedList(new ArrayList<>());
        PGenerator.Screen display=new PGenerator.Screen(){
            public boolean show(String s){frames.add(s);return true;}
            public void status(String msg){}
        };
        String marker="\002\r";
        ByteArrayOutputStream out=new ByteArrayOutputStream();
        StringBuilder input=new StringBuilder("CMD:GET_GPU_MEMORY"+marker);
        for(int i=0;i<256;i++)input.append("RGB=RECTANGLE;1920,1080;100;"+i+",0,0;0,0,0;-1,-1,0,0"+marker);
        PGenerator.session(new ByteArrayInputStream(input.toString().getBytes("US-ASCII")),out,display);
        check(out.toString("US-ASCII").equals("OK:192\0")&&frames.size()==256);
        for(int i=0;i<256;i++)check(frames.get(i).equals("1920.1080."+i+".0.0.0.0.0"));
        for(String bad:new String[]{"0,1;100;0,1,1","1,2;100;0,256,1","3841,2160;100;0,1,0"}){
            try{PGenerator.parse("RGB=RECTANGLE;"+bad+";0,0,0");throw new AssertionError();}catch(IOException ok){}
        }
        check(PGenerator.pc("192.168.1.10").isSiteLocalAddress());
        for(String bad:new String[]{"example.com","0.0.0.0","1.1.1.1","127.0.0.1"}){
            try{PGenerator.pc(bad);throw new AssertionError();}catch(IOException ok){}
        }
        InetAddress local=InetAddress.getLoopbackAddress();
        PGenerator g=new PGenerator(local,display);
        int tcp,udp;
        try(ServerSocket s=new ServerSocket(0,1,local);DatagramSocket d=new DatagramSocket(0)){
            tcp=s.getLocalPort();udp=d.getLocalPort();
        }
        Thread t=new Thread(()->g.serve(local,tcp,udp));t.start();
        try(DatagramSocket d=new DatagramSocket()){
            d.setSoTimeout(250);
            byte[] msg="Who is a PGenerator".getBytes("US-ASCII");
            DatagramPacket p=new DatagramPacket(new byte[64],64);
            for(int i=0;i<10;i++){
                d.send(new DatagramPacket(msg,msg.length,local,udp));
                try{d.receive(p);break;}catch(SocketTimeoutException ignored){}
            }
            check(new String(p.getData(),0,p.getLength(),"US-ASCII").equals("This is a PGenerator"));
            try(Socket s=new Socket(local,tcp)){
                s.setSoTimeout(2000);
                s.getOutputStream().write(("CMD:GET_RESOLUTION"+marker).getBytes(StandardCharsets.US_ASCII));
                check(new String(s.getInputStream().readNBytes(13),"US-ASCII").equals("OK:3840x2160\0"));
            }
        }finally{g.close();t.join(2000);}
        check(!t.isAlive());
        // Trigger the same fallback with a busy or privileged TCP port.
        java.util.concurrent.CountDownLatch ready=new java.util.concurrent.CountDownLatch(1);
        PGenerator relay=new PGenerator(local,new PGenerator.Screen(){
            public boolean show(String s){frames.add(s);return true;}
            public void status(String msg){if(msg.startsWith("Relay ")&&msg.contains("TCP 85"))ready.countDown();}
        });
        ServerSocket occupied=null;
        try{occupied=new ServerSocket(85,1,local);}catch(IOException denied){}
        Thread worker=new Thread(()->relay.serve(local,85,udp));
        worker.start();
        try{
            check(ready.await(3,java.util.concurrent.TimeUnit.SECONDS));
            try(Socket peer=new Socket(local,8788)){
                peer.setSoTimeout(2000);
                peer.getOutputStream().write(("RGB=RECTANGLE;3840,2160;100;90,60,30;0,0,0"+marker+
                    "CMD:GET_GPU_MEMORY"+marker).getBytes(StandardCharsets.US_ASCII));
                check(new String(peer.getInputStream().readNBytes(7),"US-ASCII").equals("OK:192\0"));
                check(frames.get(256).equals("3840.2160.90.60.30.0.0.0"));
            }
        }finally{relay.close();if(occupied!=null)occupied.close();worker.join(2000);}
        check(!worker.isAlive());
        System.out.println("Busy port fallback passed");
        System.out.println("HCFR LAN discovery, TCP, 256 patches, range checks and stop passed");
    }
}
