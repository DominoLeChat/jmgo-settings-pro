package com.jmgo.setting.mqtt;

import java.math.BigDecimal;

final class VisualGuide {
    final String name,key,hint;
    final int chart;
    VisualGuide(String name,String key,int chart,String hint){
        this.name=name;this.key=key;this.chart=chart;this.hint=hint;
    }
    static final VisualGuide[] steps={
        new VisualGuide("Light output",null,8,"Use your usual SDR source. Set a comfortable white with Picture > Brightness."),
        new VisualGuide("Black level","brightness",10,"Lower until dark steps merge, then raise until 8 and 12 just separate from black."),
        new VisualGuide("White detail","contrast",11,"Reduce contrast if 239 and 247 merge. Keep white bright and neutral."),
        new VisualGuide("Colour clipping","contrast",12,"Check all three rows. Back off contrast if several bright steps disappear."),
        new VisualGuide("Sharpness","sharpness",14,"Lower until bright outlines disappear. Check fine text on your source."),
        new VisualGuide("Colour temperature","white_kelvin",0,"Manual colour only. Compare greys. Warmer to the left, cooler to the right."),
        new VisualGuide("Green / pink tint","white_duv",13,"Skip if unsure. Look for an even, neutral ramp without pink or green."),
        new VisualGuide("Saturation","saturation",16,"Use familiar faces on your source. Avoid oversaturated skin and loss of detail."),
        new VisualGuide("Final check",null,15,"Review a dark scene and a bright face. Go back a step if needed. Changes are live.")
    };
    static String target(Ent item,String value,int delta){
        if(value==null||item==null||Math.abs(delta)!=1)return null;
        BigDecimal step=BigDecimal.valueOf(item.step).setScale(5,java.math.RoundingMode.HALF_UP);
        return Controls.normalize(item,new BigDecimal(value).add(step.multiply(BigDecimal.valueOf(delta))).toPlainString());
    }
}
