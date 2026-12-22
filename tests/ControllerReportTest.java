package com.jmgo.setting.diagnostics;

public final class ControllerReportTest {
    private static void check(boolean value) {
        if (!value) throw new AssertionError();
    }
    private static String text(String[][] rows) {
        StringBuilder b=new StringBuilder();
        for (String[] r:rows) b.append("\n").append(r[0]).append("=").append(r[1]);
        return b.toString();
    }
    public static void main(String[] args) throws Exception {
        int[] expected={0x380,0x214,0x3b1,0x20a,0x3b3,0x200,0x64,0x213,0x212,0x205,0x202,0x207};
        int[] calls={0};
        ControllerReport a=new ControllerReport(0);
        while (!a.complete()) a.next((method,index) -> {
            check(index==expected[calls[0]++]);
            if (index==0x212) { check(method.equals("getArray")); return new int[]{200,300}; }
            if (index==0x205) { check(method.equals("getString")); return "FPGA-6"; }
            check(method.equals("getChecked"));
            if (index==0x202) return 0;
            if (index==0x207) return Integer.MIN_VALUE;
            return index==0x213?200:index==0x380?1:index==0x214?0:-1;
        });
        String text=a.title(31000,null)+text(a.rows(null));
        check(calls[0]==12 && text.contains("STALE") && text.contains("F/2.0") && text.contains("FPGA-6"));
        check(text.contains("LSR enable · raw · 0x202=0 (unverified)") && text.contains("LSR wheel speed · raw · 0x207=unavailable"));
        check(text.contains("ON (1)") && text.contains("OFF (0)") && text.contains("unknown (-1)"));
        ControllerReport b=new ControllerReport(32000);
        try { b.next((m,i)->Integer.MIN_VALUE); throw new AssertionError(); }
        catch (IllegalStateException expectedFailure) { check(!b.complete()); }
        while (!b.complete()) b.next((m,i)->null);
        text=b.title(35000,a)+text(b.rows(a));
        check(text.contains("unavailable") && text.contains("was ON (1)") && !text.contains("STALE"));
        System.out.println("Controller report tests passed");
    }
}
