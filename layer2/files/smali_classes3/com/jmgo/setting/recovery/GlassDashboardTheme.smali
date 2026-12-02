.class public final Lcom/jmgo/setting/recovery/GlassDashboardTheme;
.super Ljava/lang/Object;
.source "GlassDashboardTheme.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/GlassDashboardTheme$FrostedBackdrop;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_HUAWEI_GRAPHITE"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Landroid/content/Context;F)I
    .locals 0

    .line 33
    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static applyPanel(Landroid/app/Dialog;)V
    .locals 5

    .line 254
    if-eqz p0, :cond_3

    const-string v0, "KD11CN"

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 255
    :cond_0
    invoke-virtual {p0}, Landroid/app/Dialog;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 257
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 256
    const-string v3, "dash_content_root"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 258
    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 259
    if-eqz v1, :cond_2

    .line 260
    invoke-static {v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 261
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 262
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 261
    const-string v3, "title_setting"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 263
    invoke-virtual {p0, v1}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 264
    if-eqz p0, :cond_1

    .line 265
    invoke-static {v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->headerAction(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 266
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->tintHeader(Landroid/view/View;)V

    .line 268
    :cond_1
    const-string p0, "JMGO_HUAWEI_GRAPHITE"

    const-string v0, "GRAPHITE_PANEL_APPLIED neutralDark=true blur=false"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 269
    return-void

    .line 259
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string v0, "Dashboard root not found"

    invoke-direct {p0, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 254
    :cond_3
    :goto_0
    return-void
.end method

.method public static card(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 187
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 188
    const v0, 0x10100a7

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->pressed(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 189
    const v0, 0x101009c

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->focused(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 190
    const v0, 0x10100a1

    filled-new-array {v0}, [I

    move-result-object v0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->focused(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 191
    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->infoNormal(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 192
    return-object p1
.end method

.method private static circle(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 207
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 208
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 209
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 210
    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 211
    return-object v0
.end method

.method public static decorateCard(Landroid/view/View;Z)V
    .locals 1

    .line 294
    if-nez p0, :cond_0

    return-void

    .line 295
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->card(Landroid/content/Context;Z)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 298
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setElevation(F)V

    .line 299
    return-void
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 38
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private static focused(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 174
    const v0, -0xa49995

    filled-new-array {v0}, [I

    move-result-object v2

    const v0, 0x16ffffff

    const v1, 0xffffff

    filled-new-array {v0, v1}, [I

    move-result-object v3

    const v5, -0x59352f2e

    const/4 v6, 0x1

    const/high16 v4, 0x41600000    # 14.0f

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static headerAction(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 10

    .line 195
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 196
    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    const v2, -0xa49995

    filled-new-array {v2}, [I

    move-result-object v4

    const v2, 0x12ffffff

    const v9, 0xffffff

    filled-new-array {v2, v9}, [I

    move-result-object v5

    .line 197
    const/high16 v6, 0x41b00000    # 22.0f

    const v7, -0x572c2624

    const/4 v8, 0x1

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 196
    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 200
    const/4 v1, 0x0

    new-array v1, v1, [I

    const v2, -0xbab2af

    filled-new-array {v2}, [I

    move-result-object v4

    const v2, 0xcffffff

    filled-new-array {v2, v9}, [I

    move-result-object v5

    .line 201
    const v7, 0x2e9aa3a8

    invoke-static/range {v3 .. v8}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 200
    invoke-virtual {v0, v1, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 204
    return-object v0
.end method

.method public static iconDisc(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 217
    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 218
    const v0, 0x101009c

    filled-new-array {v0}, [I

    move-result-object v0

    .line 219
    const v1, -0xa49995

    const v2, 0x5d9da6ab    # 1.41999439E18f

    invoke-static {p0, v1, v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->circle(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 218
    invoke-virtual {p1, v0, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 220
    const/4 v0, 0x0

    new-array v0, v0, [I

    const v1, -0xbcb6b3

    const v2, 0x2b8d969b

    invoke-static {p0, v1, v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->circle(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, v0, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 221
    return-object p1
.end method

.method private static infoNormal(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 162
    const v0, -0xc5bfbc

    filled-new-array {v0}, [I

    move-result-object v2

    const v0, 0x2ffffff

    const v1, 0xffffff

    const v3, 0xeffffff

    filled-new-array {v3, v0, v1}, [I

    move-result-object v3

    const v5, 0x2a98a3a9

    const/4 v6, 0x1

    const/high16 v4, 0x41600000    # 14.0f

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 276
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 279
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->focused(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 280
    :cond_0
    if-eqz p2, :cond_1

    const p1, -0xbab2af

    filled-new-array {p1}, [I

    move-result-object v1

    const p1, 0xdffffff

    const p2, 0xffffff

    filled-new-array {p1, p2}, [I

    move-result-object v2

    const v4, 0x7954dc82

    const/4 v5, 0x1

    const/high16 v3, 0x41400000    # 12.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 284
    :cond_1
    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->infoNormal(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method public static overlayTab(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;
    .locals 6

    .line 287
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->focused(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0

    .line 288
    :cond_0
    if-eqz p2, :cond_1

    invoke-static {p0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->headerAction(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    goto :goto_0

    .line 289
    :cond_1
    const p1, -0xc5bfbc

    filled-new-array {p1}, [I

    move-result-object v1

    const p1, 0xaffffff

    const p2, 0xffffff

    filled-new-array {p1, p2}, [I

    move-result-object v2

    const v4, 0x305b676e

    const/4 v5, 0x1

    const/high16 v3, 0x41500000    # 13.0f

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 288
    :goto_0
    return-object p0
.end method

.method public static panel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 65
    const v0, -0xe4e0df

    filled-new-array {v0}, [I

    move-result-object v0

    const v1, 0x42596366

    const/4 v2, 0x1

    const/high16 v3, 0x41b80000    # 23.0f

    invoke-static {p0, v0, v3, v1, v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->rounded(Landroid/content/Context;[IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static pressed(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 7

    .line 180
    const v0, -0x928986

    filled-new-array {v0}, [I

    move-result-object v2

    const v0, 0x19ffffff

    const v1, 0xffffff

    filled-new-array {v0, v1}, [I

    move-result-object v3

    const v5, -0x481e1918

    const/4 v6, 0x1

    const/high16 v4, 0x41600000    # 14.0f

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    return-object p0
.end method

.method private static rounded(Landroid/content/Context;[IFII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 42
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 43
    const/4 v1, 0x0

    aget p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 44
    invoke-static {p0, p2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 45
    if-lez p4, :cond_0

    int-to-float p1, p4

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 46
    :cond_0
    return-object v0
.end method

.method private static singleNormal(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .locals 3

    .line 170
    const v0, 0x1a1d20

    filled-new-array {v0, v0}, [I

    move-result-object v0

    const/high16 v1, 0x41600000    # 14.0f

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2, v2}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->rounded(Landroid/content/Context;[IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method private static softGlass(Landroid/content/Context;[I[IFII)Landroid/graphics/drawable/Drawable;
    .locals 0

    .line 52
    invoke-static {p0, p1, p3, p4, p5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->rounded(Landroid/content/Context;[IFII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method public static styleIcon(Landroid/view/View;Ljava/lang/String;)V
    .locals 3

    .line 224
    if-nez p0, :cond_0

    return-void

    .line 225
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->iconDisc(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 226
    instance-of p1, p0, Landroid/view/ViewGroup;

    if-eqz p1, :cond_1

    .line 227
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    .line 228
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    const-string v2, "ivIcon"

    invoke-virtual {v0, v2, v1, p1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 229
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 230
    instance-of p1, p0, Landroid/widget/ImageView;

    if-eqz p1, :cond_1

    .line 231
    check-cast p0, Landroid/widget/ImageView;

    const p1, -0xf0d0e

    sget-object v0, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p0, p1, v0}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 234
    :cond_1
    return-void
.end method

.method private static tintHeader(Landroid/view/View;)V
    .locals 3

    .line 236
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    const v1, -0xa0a0e

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 237
    :cond_0
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_1

    .line 238
    move-object v0, p0

    check-cast v0, Landroid/widget/ImageView;

    .line 239
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    const v2, -0x191618

    invoke-virtual {v0, v2, v1}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 243
    invoke-virtual {v0}, Landroid/widget/ImageView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 244
    if-eqz v0, :cond_1

    .line 245
    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    .line 248
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2

    .line 249
    check-cast p0, Landroid/view/ViewGroup;

    .line 250
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->tintHeader(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 252
    :cond_2
    return-void
.end method
