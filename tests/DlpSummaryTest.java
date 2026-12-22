package com.jmgo.setting.diagnostics;

public final class DlpSummaryTest {
    private static void check(boolean value) { if (!value) throw new AssertionError(); }
    private static void is(DlpSummary.Card c,int level,String value,String note) {
        if (c.level!=level || !c.value.equals(value) || !c.note.contains(note))
            throw new AssertionError(c.level+" | "+c.value+" | "+c.note);
        // A warning always says why, and only a warning does.
        check((c.alert!=null)==(level>=DlpSummary.WARN));
    }
    public static void main(String[] args) {
        final int unknown=DlpSummary.UNKNOWN, good=DlpSummary.GOOD, warn=DlpSummary.WARN, hot=DlpSummary.HOT, plain=DlpSummary.PLAIN;
        double nan=Double.NaN;

        is(DlpSummary.chip(1,1,65),good,"ON","Confirmed by the chip 1 min ago");
        is(DlpSummary.chip(1,0,5),warn,"OFF","Requested ON");
        is(DlpSummary.chip(0,1,5),warn,"ON","Requested OFF");
        is(DlpSummary.chip(1,-1,-1),unknown,"ON","not read yet");
        is(DlpSummary.chip(1,-1,5),unknown,"ON","unknown");
        is(DlpSummary.chip(-1,1,5),unknown,"ON","Read from the chip");

        is(DlpSummary.lasers(true,46.3,58,58.5),good,"46.3 °C","58 °C");
        is(DlpSummary.lasers(true,55.4,58,58.5),good,"55.4 °C","");
        is(DlpSummary.lasers(true,55.5,58,58.5),warn,"55.5 °C","");
        is(DlpSummary.lasers(true,58,58,58.5),hot,"58 °C","");
        is(DlpSummary.lasers(true,58.5,58,58.5),hot,"58.5 °C","Shutdown at 58.5");
        is(DlpSummary.lasers(true,46,nan,nan),unknown,"46 °C","Limit not reported");
        is(DlpSummary.lasers(false,46,58,58.5),unknown,"—","No recent");
        is(DlpSummary.lasers(true,nan,58,58.5),unknown,"—","No recent");
        is(DlpSummary.lasers(true,-273,58,58.5),unknown,"—","No recent");

        is(DlpSummary.dmd(true,52,75),good,"52 °C","75 °C");
        is(DlpSummary.dmd(true,70,75),warn,"70 °C","");
        is(DlpSummary.dmd(true,75,75),hot,"75 °C","");
        for (double placeholder:new double[]{10,11,-273,-999,0}) is(DlpSummary.dmd(true,placeholder,75),unknown,"—","");

        DlpSummary.Card fans=DlpSummary.fans(true,764,930,30,false,false);
        is(fans,good,"764 / 930 RPM","30 %");
        is(DlpSummary.fans(true,0,930,30,false,false),unknown,"0 / 930 RPM","checking again");
        is(DlpSummary.fans(true,0,930,30,true,false),hot,"0 / 930 RPM","cool");
        is(DlpSummary.fans(true,-1,-1,nan,false,false),unknown,"—","");
        is(DlpSummary.fans(true,764,930,nan,false,false),good,"764 / 930 RPM","not reported");

        is(DlpSummary.iris("F/2",1,"1"),plain,"F/2","Dynamic · 1 move today");
        is(DlpSummary.iris("F/4",0,"12"),plain,"F/4","Fixed · 12 moves today");
        is(DlpSummary.iris(null,-1,null),unknown,"—","Mode unknown");
        is(DlpSummary.light(true,"10","—"),plain,"10 / 10","Menu level");
        is(DlpSummary.light(false,"10","8"),unknown,"—","");

        DlpSummary.Card chip=DlpSummary.chip(1,-1,-1), laser=DlpSummary.lasers(true,46,58,58.5), dmd=DlpSummary.dmd(true,52,75);
        check(DlpSummary.headline(chip,laser,dmd,fans).equals("Temperatures and fans are normal"));
        DlpSummary.Card none=DlpSummary.dmd(false,0,0);
        check(DlpSummary.headline(chip,laser,none,fans).equals("Some readings are missing"));
        check(DlpSummary.headline(chip,DlpSummary.lasers(false,0,0,0),none,DlpSummary.fans(false,0,0,0,false,false))
            .equals("Waiting for readings"));
        // The most serious reason comes first.
        DlpSummary.Card wrong=DlpSummary.chip(1,0,5), stopped=DlpSummary.fans(true,0,0,30,true,true);
        check(DlpSummary.headline(wrong,laser,dmd,stopped).equals("Both fans stopped · AI DBL differs from the setting"));
        check(DlpSummary.worst(wrong,laser,dmd,stopped)==hot && DlpSummary.worst(chip,laser,dmd,fans)==good);
        System.out.println("DLP summary tests passed");
    }
}
