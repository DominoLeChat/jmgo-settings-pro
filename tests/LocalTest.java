package com.jmgo.setting.mqtt;

import java.io.*;
import java.util.*;

public class LocalTest {
    static void check(boolean ok) { if(!ok) throw new AssertionError(); }
    static int calls;
    static LocalHttp.Api api=(r,s)->{calls++;return "{}";};
    static String request(String method,String headers,String data) throws Exception {
        ByteArrayOutputStream o=new ByteArrayOutputStream();
        String p=method+" HTTP/1.1\r\nHost: 192.168.1.2:8787\r\n"+headers+"Content-Length: "+data.length()+"\r\n\r\n"+data;
        LocalHttp.handle(new ByteArrayInputStream(p.getBytes("UTF-8")),o,"192.168.1.2:8787",new LocalHttp.Access(){
            public String pair(String pin){return "123456".equals(pin)?"secret":null;}
            public boolean valid(String t){return "secret".equals(t);}
            public void forget(String t){}
        },"page",api,"png".getBytes("US-ASCII"));
        return o.toString("UTF-8");
    }
    public static void main(String[] args) throws Exception {
        String auth="Authorization: Bearer secret\r\n",origin="Origin: http://192.168.1.2:8787\r\n";
        check(request("GET /","","").endsWith("page"));
        check(request("GET /state","","").contains("401"));
        check(request("POST /command",auth,"iris=ON").contains("404"));
        check(request("POST /command",auth+"Origin: https://other.example\r\n","iris=ON").contains("403"));
        check(request("POST /command",auth+origin,"a=1&b=2").contains("400"));
        check(request("POST /pair",origin,"000000").contains("401"));
        check(request("POST /pair",origin,"123456").contains("secret"));
        check(request("POST /pair","","123456").contains("401"));
        check(request("POST /forget",auth+origin,"1").contains("200"));
        check(calls==0);
        check(request("GET /state",auth,"").endsWith("{}"));
        check(request("POST /command",auth+origin,"white_duv=-0.006").endsWith("{}"));
        check(calls==2);
        check(request("GET /apple-touch-icon.png","","").endsWith("png"));
        check(request("GET /icon.png","","").contains("image/png"));
        check(request("GET /app.webmanifest","","").contains("/icon.png"));
        check(request("POST /command",origin,"menu=ok").contains("401"));
        check(request("POST /command",auth+origin,"menu=row_4").endsWith("{}"));
        check(request("POST /command",auth+origin,"hcfr=3840.2160.255.0.0.0.0.0").endsWith("{}"));
        File temp=java.nio.file.Files.createTempDirectory("jmgo").toFile();
        File dir=new File(temp,"transfer");
        check(request("GET /files",auth,"").contains("404"));
        LocalHttp.Api original=api;
        api=new Transfer(dir,()->true,original,false);
        check(request("POST /upload/chart.jpg",auth+origin,"abc").contains("404"));
        api=new Transfer(dir,()->true,original,true);
        String route="POST /upload/chart.jpg";
        check(request(route,origin,"abc").contains("401"));
        check(request(route,auth,"abc").contains("404"));
        check(request("POST /upload/../chart.jpg",auth+origin,"abc").contains("404"));
        check(request("POST /upload/app.apk",auth+origin,"abc").contains("404"));
        check(request(route,auth+origin,"abc").contains("200"));
        check(request(route,auth+origin,"bad").contains("409"));
        check(request("GET /files",auth,"").contains("chart.jpg"));
        check(request("GET /download/chart.jpg",auth,"").endsWith("abc"));
        api=new Transfer(dir,()->true,original,false);
        check(request("GET /download/chart.jpg",auth,"").endsWith("abc"));
        check(request("POST /delete/chart.jpg",auth+origin,"").contains("404"));
        api=new Transfer(dir,()->true,original,true);
        check(request("POST /delete/chart.jpg",auth,"").contains("404"));
        check(request("POST /delete/chart.jpg",auth+origin,"").contains("200"));
        check(request("GET /files",auth,"").endsWith("[]"));
        check(dir.delete()&&temp.delete());
        System.out.println("Scoped file transfer, origin, auth, traversal and conflicts passed");
        check("invalid response".equals(Health.status("0.0.0","-1",true)));
        check("unavailable".equals(Health.status("unknown",null,true)));
        check("responding".equals(Health.status("2.1.17",null,false)));
        check("responding".equals(Health.status("1.0.3","1",true)));
        check("12.0".equals(Health.margin(true,75,63)));
        check("-1.0".equals(Health.margin(true,75,76)));
        check(Health.margin(false,75,62)==null && Health.margin(true,0,45)==null);
        check(Controls.normalize(Ent.find("iris"),"toggle")==null);
        check("4".equals(Controls.normalize(Ent.find("iris_position"),"4")) && Ent.find("iris_position").level==3);
        for (String v:new String[]{"0","1","8","3.5","400","auto"}) check(Controls.normalize(Ent.find("iris_position"),v)==null);
        check(Controls.normalize(Ent.find("white_duv"),"-0.2")==null);
        check("-0.006".equals(Controls.normalize(Ent.find("white_duv"),"-0.006")));
        check(Controls.normalize(Ent.find("white_kelvin"),"6050")==null);
        check("6500".equals(Controls.normalize(Ent.find("white_kelvin"),"6500.0")));
        check("ON".equals(Controls.normalize(Ent.find("gaming_mode"),"on")));
        check(Controls.normalize(Ent.find("volume"),"NaN")==null);
        check(Controls.normalize(Ent.find("lsr_reported"),"ON")==null);
        Set<String> keys=new HashSet<>();
        int count=0;
        for (Ent e:Ent.ALL) {check(keys.add(e.key));if (e.controllable()) count++;}
        System.out.println("LAN requests, health and validation passed. "+keys.size()+" entries, "+count+" controls");
    }
}
