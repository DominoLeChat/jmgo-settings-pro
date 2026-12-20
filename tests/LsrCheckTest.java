package com.jmgo.setting.diagnostics;

public final class LsrCheckTest {
    public static void main(String[] args) {
        for (int service:new int[]{Integer.MIN_VALUE,-1,0,1,2,255}) {
            for (String driver:new String[]{null,"","0","0\n","1","1\n","-1","0 1","enabled","0x0","2"}) {
                LsrCheck check=new LsrCheck(service,driver);
                boolean off=service==0 && ("0".equals(driver)||"0\n".equals(driver));
                boolean on=service==1 && ("1".equals(driver)||"1\n".equals(driver));
                if (check.off()!=off || check.on()!=on || check.describe().isEmpty())
                    throw new AssertionError();
            }
        }
        System.out.println("LSR flag tests passed");
    }
}
