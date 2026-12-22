package com.jmgo.setting.mqtt;

/** What to show for a VRR reading, and where it goes in the JMGO gaming bar. No Android dependency. */
final class VrrRules {
    private VrrRules() {}

    /** JMGO's own overlay ignores 0 (VRR inactive) and 55 (its placeholder). Null means nothing to show. */
    static String label(int hz) { return hz <= 0 || hz == 55 || hz > 300 ? null : hz + " Hz"; }

    static boolean title(CharSequence text) {
        String s = text == null ? "" : text.toString().trim();
        return s.equals("VRR") || s.equals("VRR/FreeSync");
    }

    /** The bar draws each entry in a 108 dp square, several times taller than its title. A tile cut by the edge is not square. */
    static boolean tile(int width, int height, int titleHeight) {
        return titleHeight > 0 && height >= titleHeight * 3 && Math.abs(width - height) <= height / 10;
    }

    /** Pixels for a size given in the bar's own dp. */
    static float px(int tileHeight, float dp) { return tileHeight * dp / 108f; }
}
