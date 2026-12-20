package com.jmgo.setting.update;

import java.io.IOException;
import java.net.URL;

public class ReleaseTest {
    static void require(boolean valid) { if (!valid) throw new AssertionError(); }
    public static void main(String[] args) throws Exception {
        require(Release.newer("1.0.10","1.0.9"));
        require(Release.newer("2.0.0","1.99.99"));
        require(!Release.newer("1.0.1","1.0.1"));
        require(!Release.newer("1.0.0","1.0.1"));
        for (String invalid : new String[]{"firmware-v1","1.0.2-beta","1.0","1.0.03","1.0.10000000"}) {
            try { Release.newer(invalid,"1.0.1"); throw new AssertionError(); }
            catch (IOException expected) {}
        }
        String url="https://github.com/DominoLeChat/jmgo-settings-pro/releases/download/v1.0.0/JMGO-Setting-Pro-1.0.0.apk";
        String digest="sha256:83edf2c993e8dbd8e053092eb1b68afe2c92ff16a83738f26d2826d43c398c50";
        require(new Release("1.0.0",url,digest,53279709).sha.equals(digest.substring(7)));
        Release r=new Release("1.0.0",url,digest,53279709);
        require(r.percent(0)==0 && r.percent(r.size-1)==99 && r.percent(r.size)==100);
        require(r.percent(r.size/2+1)==50 && "53.3".equals(Release.mb(r.size)));
        require(new Release("1.0.0",url,digest,Release.LIMIT).percent(Release.LIMIT)==100);
        for (long bad : new long[]{-1,r.size+1}) {
            try { r.percent(bad); throw new AssertionError(); }
            catch (IllegalArgumentException expected) {}
        }
        require(Release.newer("1.0.4","1.0.3"));
        require(Release.allowed(new URL("https://release-assets.githubusercontent.com/a")));
        for (String bad : new String[]{"http://github.com", "https://github.com.example.com",
                "https://foo@github.com","https://github.com:789"}) require(!Release.allowed(new URL(bad)));
        for (int i=0;i<4;i++) {
            try {
                new Release("1.0.0",i==0 ? url+".zip" : url,i==1 ? "sha256:abc" : digest,
                    i==2 ? Release.LIMIT+1 : i==3 ? 0 : 53279709);
                throw new AssertionError();
            } catch (IOException expected) {}
        }
        System.out.println("Release selection and download policy OK");
    }
}
