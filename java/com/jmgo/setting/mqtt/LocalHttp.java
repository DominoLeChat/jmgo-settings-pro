package com.jmgo.setting.mqtt;

import java.io.*;
import java.util.*;

import java.nio.charset.StandardCharsets;

/** Single request per connection. No URL parameters, cookies or CORS. */
final class LocalHttp {
    interface Access {
        String pair(String pin) throws Exception;
        boolean valid(String token) throws Exception;
        void forget(String token) throws Exception;
    }
    interface Api { String call(String route,String command) throws Exception;
        default boolean files(String request,boolean same,String length,InputStream in,OutputStream out)throws Exception{return false;}
    }
    private static String line(InputStream in) throws IOException {
        StringBuilder s=new StringBuilder();
        while (s.length()<2048) {
            int b=in.read();
            if (b=='\r' && in.read()=='\n') return s.toString();
            if (b<32 || b>126) throw new IOException("invalid header");
            s.append((char)b);
        }
        throw new IOException("header too long");
    }
    static void send(OutputStream out,int code,String type,String body) throws IOException {
        byte[] bytes=body.getBytes(StandardCharsets.UTF_8);
        String h="HTTP/1.1 "+code+(code==200?" OK":" Rejected")+"\r\nConnection: close\r\n"+
                "Cache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nReferrer-Policy: same-origin\r\n"+
                "Content-Security-Policy: default-src 'none'; img-src 'self' blob:; manifest-src 'self'; script-src 'unsafe-inline'; style-src 'unsafe-inline'; connect-src 'self'; frame-ancestors 'none'; base-uri 'none'; form-action 'none'\r\n"+
                "Content-Type: "+type+"; charset=utf-8\r\nContent-Length: "+bytes.length+"\r\n\r\n";
        out.write(h.getBytes(StandardCharsets.US_ASCII)); out.write(bytes); out.flush();
    }
    static void handle(InputStream in,OutputStream out,String host,Access access,String html,Api api) throws Exception {
        handle(in,out,host,access,html,api,null);
    }
    static void handle(InputStream in,OutputStream out,String host,Access access,String html,Api api,byte[] icon) throws Exception {
        String request=line(in);
        Map<String,String> headers=new HashMap<>();
        for (int i=0;;i++) {
            if (i>=40) throw new IOException("too many headers");
            String h=line(in);
            if (h.isEmpty()) break;
            int k=h.indexOf(':');
            if (k<1 || headers.put(h.substring(0,k).toLowerCase(Locale.US),h.substring(k+1).trim())!=null)
                throw new IOException("invalid header");
        }
        if (!host.equals(headers.get("host")) || headers.containsKey("transfer-encoding") ||
            (headers.containsKey("origin") && !("http://"+host).equals(headers.get("origin")))) {
            send(out,403,"text/plain","Origin"); return;
        }
        if ("GET / HTTP/1.1".equals(request)) { send(out,200,"text/html",html); return; }
        if(icon!=null&&("GET /icon.png HTTP/1.1".equals(request)||"GET /apple-touch-icon.png HTTP/1.1".equals(request)||"GET /favicon.ico HTTP/1.1".equals(request))){
            out.write(("HTTP/1.1 200 OK\r\nConnection: close\r\nContent-Type: image/png\r\nContent-Length: "+icon.length+"\r\n\r\n").getBytes(StandardCharsets.US_ASCII));
            out.write(icon);out.flush();return;
        }
        if("GET /app.webmanifest HTTP/1.1".equals(request)){
            send(out,200,"application/manifest+json","{\"name\":\"JMGO Setting Pro\",\"short_name\":\"JMGO\",\"start_url\":\"/\",\"display\":\"standalone\",\"icons\":[{\"src\":\"/icon.png\",\"type\":\"image/png\"}]}");return;
        }
        boolean same=("http://"+host).equals(headers.get("origin"));
        if (same && "POST /pair HTTP/1.1".equals(request) && "6".equals(headers.get("content-length"))) {
            byte[] buf=new byte[6];new DataInputStream(in).readFully(buf);
            String key=access.pair(new String(buf,StandardCharsets.US_ASCII));
            if(key==null) send(out,401,"text/plain","Pairing failed");
            else send(out,200,"application/json","{\"token\":\""+key+"\"}");
            return;
        }
        String auth=headers.get("authorization");
        if(auth==null || !auth.startsWith("Bearer ") || !access.valid(auth.substring(7))) {
            send(out,401,"text/plain","Pair with projector");return;
        }
        if(same && "POST /forget HTTP/1.1".equals(request)){
            access.forget(auth.substring(7));send(out,200,"application/json","{}");return;
        }
        String result;
        if ("GET /state HTTP/1.1".equals(request)) result=api.call("state","");
        else if ("POST /command HTTP/1.1".equals(request) && ("http://"+host).equals(headers.get("origin"))) {
            int n=Integer.parseInt(headers.get("content-length"));
            if (n<1 || n>96) throw new IOException("bad length");
            byte[] data=new byte[n];
            new DataInputStream(in).readFully(data);
            String cmd=new String(data,StandardCharsets.US_ASCII);
            if (!cmd.matches("[a-z_]{1,36}=[A-Za-z0-9._-]{1,48}")) { send(out,400,"text/plain","Invalid"); return; }
            result=api.call("command",cmd);
        } else if(api.files(request,same,headers.get("content-length"),in,out))return;
        else { send(out,404,"text/plain","Unknown route"); return; }
        send(out,200,"application/json",result);
    }
}
