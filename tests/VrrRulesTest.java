package com.jmgo.setting.mqtt;

public class VrrRulesTest {
    private static void check(boolean ok, String what) { if (!ok) throw new AssertionError(what); }

    public static void main(String[] args) {
        check("118 Hz".equals(VrrRules.label(118)), "normal rate");
        check("48 Hz".equals(VrrRules.label(48)), "low rate");
        check("240 Hz".equals(VrrRules.label(240)), "high rate");
        for (int hz : new int[]{-1, 0, 55, 301}) check(VrrRules.label(hz) == null, "hidden " + hz);

        check(VrrRules.title("VRR") && VrrRules.title(" VRR/FreeSync "), "both stock titles");
        check(!VrrRules.title(null) && !VrrRules.title("VRR mode is on"), "other texts");

        // 1080p at 320 dpi: 216 px tile, title about 38 px high.
        check(VrrRules.tile(216, 216, 38), "tile");
        check(!VrrRules.tile(120, 216, 38), "tile cut by the edge");
        check(!VrrRules.tile(90, 38, 38), "title row");
        check(!VrrRules.tile(1920, 287, 38), "whole bar");
        check(VrrRules.px(216, 12) == 24f, "bar units");
        System.out.println("VrrRulesTest OK");
    }
}
