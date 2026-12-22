package com.jmgo.setting.diagnostics;

import android.content.Context;
import android.graphics.Typeface;
import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.view.Gravity;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.jmgo.setting.mqtt.Skin;
import java.util.ArrayList;
import java.util.List;

/** Summary cards, then the technical values in titled groups. Display only. */
final class DlpBoard extends LinearLayout {
    /** Title, then label and value pairs. */
    static final class Group {
        final String title;
        final List<String[]> rows=new ArrayList<>();
        Group(String title) { this.title=title; }
        Group row(String label,String value) { rows.add(new String[]{label,value}); return this; }
        String find(String label) {
            for (String[] r:rows) if (r[0].equals(label)) return r[1];
            return null;
        }
    }
    private static final int GREEN=0xff4fc27d, AMBER=0xffffb84d, RED=0xffff6b61;
    private final TextView headline, note;
    private final TextView[][] cards=new TextView[6][];
    private final LinearLayout details;
    private String drawn="";
    /** Titles and values, in the order of the groups. */
    private final List<TextView> live=new ArrayList<>();

    DlpBoard(Context c) {
        super(c);
        setOrientation(VERTICAL);
        setPadding(0,dp(4),dp(12),dp(6));
        headline=text(17,Skin.normal(c));
        headline.setTypeface(null,Typeface.BOLD);
        addView(headline);
        note=text(13,Skin.value(c));
        addView(note);
        for (int line=0;line<2;line++) {
            LinearLayout row=new LinearLayout(c);
            for (int i=0;i<3;i++) row.addView(card(line*3+i),spaced(i>0));
            LayoutParams p=new LayoutParams(-1,-2);
            p.topMargin=dp(8);
            addView(row,p);
        }
        details=new LinearLayout(c);
        details.setOrientation(VERTICAL);
        addView(details);
    }
    private int dp(int n) { return Math.round(getResources().getDisplayMetrics().density*n); }
    private TextView text(int sp,int color) {
        TextView v=new TextView(getContext());
        v.setTextSize(sp);
        v.setTextColor(color);
        return v;
    }
    private LayoutParams spaced(boolean gap) {
        LayoutParams p=new LayoutParams(0,-1,1f);
        if (gap) p.leftMargin=dp(8);
        return p;
    }
    private LinearLayout card(int index) {
        Context c=getContext();
        LinearLayout box=new LinearLayout(c);
        box.setOrientation(VERTICAL);
        box.setPadding(dp(12),dp(8),dp(10),dp(8));
        Skin.card(box);
        TextView[] v={text(13,Skin.value(c)),text(20,Skin.normal(c)),text(12,Skin.value(c))};
        v[1].setTypeface(null,Typeface.BOLD);
        for (TextView t:v) box.addView(t);
        cards[index]=v;
        return box;
    }
    private static int color(Context c,int level) {
        return level<=DlpSummary.UNKNOWN ? Skin.value(c) :
            Skin.status(level==DlpSummary.GOOD ? GREEN : level==DlpSummary.WARN ? AMBER : RED);
    }
    private static void set(TextView v,CharSequence s) { if (!s.toString().contentEquals(v.getText())) v.setText(s); }

    void summary(String title,int level,String line,DlpSummary.Card... shown) {
        set(headline,title);
        headline.setTextColor(level>=DlpSummary.WARN ? color(getContext(),level) : Skin.normal(getContext()));
        set(note,line);
        for (int i=0;i<cards.length;i++) {
            DlpSummary.Card c=shown[i];
            boolean bad=c.level>=DlpSummary.WARN;
            // The colour goes on the symbol only: a small coloured title is hard to read on the gray theme.
            String symbol=bad ? "▲ " : c.level==DlpSummary.GOOD ? "● " : c.level==DlpSummary.UNKNOWN ? "○ " : "";
            SpannableString name=new SpannableString(symbol+c.title);
            name.setSpan(new ForegroundColorSpan(color(getContext(),c.level)),0,symbol.length(),0);
            cards[i][0].setText(name);
            set(cards[i][1],c.value);
            cards[i][1].setTextColor(bad ? color(getContext(),c.level) : Skin.normal(getContext()));
            set(cards[i][2],c.note);
        }
    }

    /** Wide groups take the full width. The others fill two columns, in reading order. */
    void details(List<Group> wide,List<Group> left,List<Group> right,List<Group> after) {
        StringBuilder key=new StringBuilder();
        List<String> text=new ArrayList<>();
        for (List<Group> part:java.util.Arrays.asList(wide,left,right,after)) {
            key.append('\n').append(part.size());
            for (Group g:part) {
                key.append('\n').append(g.rows.size());
                text.add(g.title);
                for (String[] r:g.rows) { key.append('\n').append(r[0]); text.add(r[1]); }
            }
        }
        // Same rows: change the texts in place. The scroll position holds and the views are not rebuilt every second.
        if (!drawn.equals(key.toString())) {
            drawn=key.toString();
            live.clear();
            details.removeAllViews();
            for (Group g:wide) details.addView(group(g,true));
            LinearLayout pair=new LinearLayout(getContext());
            pair.addView(column(left),new LayoutParams(0,-2,1f));
            LayoutParams p=new LayoutParams(0,-2,1f);
            p.leftMargin=dp(24);
            pair.addView(column(right),p);
            details.addView(pair);
            for (Group g:after) details.addView(group(g,true));
        }
        for (int i=0;i<text.size();i++) set(live.get(i),text.get(i));
    }
    private LinearLayout column(List<Group> groups) {
        LinearLayout box=new LinearLayout(getContext());
        box.setOrientation(VERTICAL);
        for (Group g:groups) box.addView(group(g,false));
        return box;
    }
    private LinearLayout group(Group g,boolean wide) {
        Context c=getContext();
        LinearLayout box=new LinearLayout(c);
        box.setOrientation(VERTICAL);
        box.setPadding(0,dp(14),0,0);
        TextView title=text(15,Skin.title(c));
        title.setTypeface(null,Typeface.BOLD);
        live.add(title);
        box.addView(title);
        for (String[] r:g.rows) {
            LinearLayout line=new LinearLayout(c);
            line.setPadding(0,dp(4),0,0);
            TextView label=text(14,Skin.value(c)), value=text(14,Skin.normal(c));
            label.setText(r[0]);
            live.add(value);
            // Across the full width, a value at the far edge is hard to match with its label.
            if (!wide) value.setGravity(Gravity.END);
            LayoutParams p=new LayoutParams(0,-2,1f);
            p.leftMargin=dp(12);
            line.addView(label,new LayoutParams(wide ? dp(230) : -2,-2));
            line.addView(value,p);
            box.addView(line);
        }
        return box;
    }
}
