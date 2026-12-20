package com.jmgo.setting.diagnostics;

final class LsrCheck {
    final int service,driver;
    LsrCheck(int service,String line) {
        this.service=service;
        String s=line==null?"":line.trim();
        driver="1".equals(s)?1:"0".equals(s)?0:-1;
    }
    boolean off() { return service==0 && driver==0; }
    boolean on() { return service==1 && driver==1; }
    String describe() {
        return "JMGO 0x202   "+(service<0?"?":service)+"       Driver lsr_enable   "+(driver<0?"?":driver)+"\n"+
            (on()?"Both report ON · physical motion unknown":
            off()?"Both report OFF":"Unknown or conflicting flags · test blocked");
    }
}
