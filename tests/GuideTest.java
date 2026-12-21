package com.jmgo.setting.mqtt;
public class GuideTest {
    static void check(boolean b){if(!b)throw new AssertionError();}
    public static void main(String[] args){
        for(VisualGuide s:VisualGuide.steps){
            if(s.key==null)continue;
            Ent e=Ent.find(s.key);
            check(e!=null&&"number".equals(e.ctl));
            check(VisualGuide.target(e,""+e.min,-1)==null);
            check(VisualGuide.target(e,""+e.max,1)==null);
            String up=VisualGuide.target(e,""+e.min,1);
            check(up!=null&&VisualGuide.target(e,up,-1).equals(Controls.normalize(e,""+e.min)));
        }
        check("0.002".equals(VisualGuide.target(Ent.find("white_duv"),"0",1)));
        check("6000".equals(VisualGuide.target(Ent.find("white_kelvin"),"6500",-1)));
        check("51".equals(VisualGuide.target(Ent.find("brightness"),"50",1)));
        check("50".equals(VisualGuide.compare("50","53","53")));
        check("53".equals(VisualGuide.compare("50","53","50")));
        check(VisualGuide.compare("50","53","54")==null);
        check(VisualGuide.compare("50","50","50")==null);
        check(VisualGuide.compare(null,null,null)==null);
        for(VisualGuide s:VisualGuide.steps)check(!s.tip(true).isEmpty()&&!s.tip(false).isEmpty());
        System.out.println("Guide steps, limits, decimal precision and reversal passed");
    }
}
