.class final Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;
.super Ljava/lang/Object;
.source "JmgoTempDiagnostics.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Pane"
.end annotation


# instance fields
.field acquired:Z

.field apiJson:Ljava/lang/reflect/Method;

.field final body:Landroid/widget/LinearLayout;

.field final c:Landroid/content/Context;

.field final controls:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/Button;",
            ">;"
        }
    .end annotation
.end field

.field cpuChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

.field cpuHeading:Landroid/widget/TextView;

.field eventsText:Landroid/widget/TextView;

.field fanChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

.field fanHeading:Landroid/widget/TextView;

.field focusControl:I

.field focusInPage:Z

.field final foot:Landroid/widget/TextView;

.field final host:Landroid/view/View;

.field lastGraphQueryMs:J

.field lastGraphTs:J

.field latest:Ljava/lang/reflect/Method;

.field final log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

.field monitor:Ljava/lang/Object;

.field final names:[Ljava/lang/String;

.field rangeIndex:I

.field final rangeLabels:[Ljava/lang/String;

.field final ranges:[J

.field release:Ljava/lang/reflect/Method;

.field final root:Landroid/widget/LinearLayout;

.field scrollArea:Landroid/widget/ScrollView;

.field section:I

.field final status:Landroid/widget/TextView;

.field final sub:Landroid/widget/TextView;

.field final tabs:[Landroid/widget/Button;

.field techText:Landroid/widget/TextView;

.field tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

.field tempHeading:Landroid/widget/TextView;

.field final ui:Landroid/os/Handler;

.field windowButton:Landroid/widget/Button;


# direct methods
.method constructor <init>(Landroid/view/View;Landroid/content/Context;)V
    .locals 10

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    const/4 v0, 0x4

    new-array v0, v0, [Landroid/widget/Button;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    .line 92
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    .line 94
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    .line 95
    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    .line 97
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ui:Landroid/os/Handler;

    .line 100
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    iput v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    const-wide/16 v2, -0x1

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphTs:J

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    .line 101
    iput v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    .line 102
    const/4 v2, 0x3

    new-array v2, v2, [J

    fill-array-data v2, :array_0

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ranges:[J

    .line 103
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s202:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s203:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s204:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v4, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeLabels:[Ljava/lang/String;

    .line 107
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s205:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s206:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s207:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s208:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v4, v5, v2, v3}, [Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->names:[Ljava/lang/String;

    .line 109
    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->host:Landroid/view/View;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    .line 110
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 111
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {p2, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p2, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1, v4, v0, v3, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 112
    const/16 p1, 0x14

    const v3, -0x11160e

    const-string v4, "JMGO Temp"

    invoke-static {p2, v4, p1, v3, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 113
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 114
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42180000    # 38.0f

    invoke-static {p2, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s209:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v3, 0xa

    const v4, -0x54594a

    invoke-static {p2, p1, v3, v4, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->sub:Landroid/widget/TextView;

    .line 116
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->sub:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->sub:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 117
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->sub:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static {p2, v7}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v6, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 119
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x421c0000    # 39.0f

    invoke-static {p2, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41100000    # 9.0f

    invoke-static {p2, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    invoke-virtual {v6, p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    move v5, v0

    :goto_0
    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    array-length v6, v6

    const/high16 v7, 0x3f800000    # 1.0f

    if-ge v5, v6, :cond_0

    .line 121
    nop

    .line 122
    new-instance v6, Landroid/widget/Button;

    invoke-direct {v6, p2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iget-object v8, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->names:[Ljava/lang/String;

    aget-object v8, v8, v5

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {v6, v8}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {v6, v2}, Landroid/widget/Button;->setSingleLine(Z)V

    invoke-virtual {v6, v0}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 123
    const/high16 v8, 0x40400000    # 3.0f

    invoke-static {p2, v8}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {p2, v8}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v6, v9, v0, v8, v0}, Landroid/widget/Button;->setPadding(IIII)V

    .line 124
    invoke-virtual {v6, v2}, Landroid/widget/Button;->setFocusable(Z)V

    invoke-virtual {v6, v2}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    .line 125
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v0, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x40800000    # 4.0f

    invoke-static {p2, v7}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 126
    invoke-virtual {p1, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v7, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda0;

    invoke-direct {v7, p0, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;I)V

    invoke-virtual {v6, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    iget-object v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    aput-object v6, v7, v5

    .line 120
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 130
    :cond_0
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s210:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/16 v5, 0xb

    invoke-static {p2, p1, v5, v4, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    .line 131
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 132
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41b80000    # 23.0f

    invoke-static {p2, v8}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v6, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    const/16 v5, 0x8

    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 135
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, v0, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s211:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v3, v4, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    .line 137
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->root:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41a80000    # 21.0f

    invoke-static {p2, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-direct {v3, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->switchTo(I)V

    .line 139
    return-void

    :array_0
    .array-data 8
        0xe10
        0x15180
        0x93a80
    .end array-data
.end method

.method private static addSystemNumber(Ljava/lang/StringBuilder;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 371
    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p2, p3, v0, v1}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p2

    .line 372
    invoke-static {p2, p3}, Ljava/lang/Double;->isFinite(D)Z

    move-result v0

    if-eqz v0, :cond_0

    const-wide/16 v0, 0x0

    cmpl-double v0, p2, v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p2, p3}, Ljava/lang/Math;->round(D)J

    move-result-wide p2

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 373
    :cond_0
    return-void
.end method

.method private static addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 366
    invoke-static {p2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->hasTextValue(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 367
    :cond_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_1

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 368
    :cond_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ": "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 369
    return-void
.end method

.method private focusSurface(IZ)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 152
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 153
    if-eqz p2, :cond_0

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p2

    const v0, -0x50d01

    invoke-virtual {p1, p2, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 154
    :cond_0
    return-object p1
.end method

.method private static hasTextValue(Ljava/lang/String;)Z
    .locals 1

    .line 363
    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u2014"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private indexOf(Ljava/lang/String;)I
    .locals 4

    .line 279
    const-string v0, "cpu"

    const-string v1, "throttle"

    const-string v2, "laser"

    const-string v3, "dmd"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private leave(Landroid/view/View;)V
    .locals 1

    .line 213
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    .line 214
    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 215
    const-string p1, "JMGO_M4_Dpad"

    const-string v0, "returned to OEM left menu"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 216
    return-void
.end method

.method static whole(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 305
    const-string v0, "\u2014"

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-wide/high16 v1, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p0, p1, v1, v2}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    invoke-static {p0, p1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    :cond_1
    :goto_0
    return-object v0
.end method


# virtual methods
.method charts()V
    .locals 10

    .line 219
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextSize(F)V

    .line 220
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setFocusable(Z)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    .line 221
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s212:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeLabels:[Ljava/lang/String;

    iget v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s213:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 222
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    const v3, -0x192417

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v4, -0xcdd3c7

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 223
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    new-instance v3, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 229
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 230
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v4, 0x41e80000    # 29.0f

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v0, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 231
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    invoke-virtual {v3, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s214:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempHeading:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempHeading:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v7, 0x41a80000    # 21.0f

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 233
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v3, v1}, Lcom/jmgo/setting/recovery/JmgoTempChartView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    .line 234
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v5, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {v5, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s215:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanHeading:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanHeading:Landroid/widget/TextView;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v9, v7}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v8, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v5, v2}, Lcom/jmgo/setting/recovery/JmgoTempChartView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    .line 237
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v2, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {v2, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 238
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s216:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuHeading:Landroid/widget/TextView;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuHeading:Landroid/widget/TextView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v6, v7}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v5, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 239
    new-instance v0, Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/4 v5, 0x2

    invoke-direct {v0, v2, v5}, Lcom/jmgo/setting/recovery/JmgoTempChartView;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s217:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 241
    return-void
.end method

.method events()V
    .locals 9

    .line 243
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s218:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 244
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v2, 0x283a3440

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 245
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/16 v2, 0xc

    const v6, -0x11160e

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s219:Ljava/lang/String;

    invoke-static/range {v7 .. v7}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v1, v7, v2, v6, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    const/16 v2, 0x33

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v3, 0x41700000    # 15.0f

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v6, 0x41500000    # 13.0f

    invoke-static {v3, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v8, 0x41400000    # 12.0f

    invoke-static {v7, v8}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v8, v6}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v1, v2, v3, v7, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 247
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s220:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 249
    return-void
.end method

.method heading(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 217
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v1, -0x11160e

    const/4 v2, 0x1

    const/16 v3, 0xd

    invoke-static {v0, p1, v3, v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$charts$1$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Landroid/view/View;)V
    .locals 4

    .line 224
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    const/4 v0, 0x1

    add-int/2addr p1, v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ranges:[J

    array-length v1, v1

    rem-int/2addr p1, v1

    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    .line 225
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s212:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeLabels:[Ljava/lang/String;

    iget v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s213:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 226
    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    .line 227
    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->refreshHistory(ZLorg/json/JSONObject;)V

    .line 228
    return-void
.end method

.method synthetic lambda$new$0$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(ILandroid/view/View;)V
    .locals 0

    .line 127
    const/4 p2, 0x1

    iput-boolean p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->switchTo(I)V

    return-void
.end method

.method synthetic lambda$refreshHistory$7$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(ILorg/json/JSONObject;Lorg/json/JSONArray;)V
    .locals 4

    .line 345
    iget v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    if-eq v0, p1, :cond_0

    goto/16 :goto_2

    .line 346
    :cond_0
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_1

    if-nez p1, :cond_1

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->apiJson:Ljava/lang/reflect/Method;

    if-eqz p1, :cond_1

    .line 349
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->apiJson:Ljava/lang/reflect/Method;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 350
    const-string v0, "history"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 351
    goto :goto_0

    :catch_0
    move-exception p1

    const-string v0, "JmgoTempM4"

    const-string v1, "OEM history bootstrap unavailable"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 353
    :cond_1
    :goto_0
    if-nez p3, :cond_2

    new-instance p3, Lorg/json/JSONArray;

    invoke-direct {p3}, Lorg/json/JSONArray;-><init>()V

    .line 354
    :cond_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {p1, p3, p2}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->submit(Lorg/json/JSONArray;Lorg/json/JSONObject;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {p1, p3, p2}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->submit(Lorg/json/JSONArray;Lorg/json/JSONObject;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {p1, p3, p2}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->submit(Lorg/json/JSONArray;Lorg/json/JSONObject;)V

    .line 355
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->durationSeconds()J

    move-result-wide p1

    .line 356
    iget-object p3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    invoke-virtual {p3}, Lcom/jmgo/setting/recovery/JmgoTempChartView;->sampleCount()I

    move-result p3

    if-nez p3, :cond_3

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s221:Ljava/lang/String;

    invoke-static/range {p1 .. p1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/16 v0, 0x3c

    div-long v2, p1, v0

    invoke-virtual {p3, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s222:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    rem-long/2addr p1, v0

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s223:Ljava/lang/String;

    invoke-static/range {p2 .. p2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 357
    :goto_1
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempHeading:Landroid/widget/TextView;

    if-eqz p2, :cond_4

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempHeading:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s224:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 358
    :cond_4
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanHeading:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanHeading:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s225:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 359
    :cond_5
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuHeading:Landroid/widget/TextView;

    if-eqz p2, :cond_6

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuHeading:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s226:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 360
    :cond_6
    return-void

    .line 345
    :cond_7
    :goto_2
    return-void
.end method

.method synthetic lambda$warnings$2$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Ljava/lang/String;Landroid/widget/Button;[Ljava/lang/String;)V
    .locals 3

    .line 256
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->enabled(Ljava/lang/String;)Z

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s227:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s228:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->indexOf(Ljava/lang/String;)I

    move-result p1

    aget-object p1, p3, p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    if-eqz v0, :cond_1

    const p1, -0x9f2a71

    goto :goto_1

    :cond_1
    const p1, -0x54594a

    :goto_1
    invoke-virtual {p2, p1}, Landroid/widget/Button;->setTextColor(I)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const p3, -0xcdd3c7

    invoke-static {p1, p3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$warnings$3$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Ljava/lang/String;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 257
    iget-object p3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->enabled(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p3, p1, v0}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->enabled(Ljava/lang/String;Z)V

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$warnings$4$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Landroid/widget/Button;)V
    .locals 3

    .line 264
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->enabled(Landroid/content/Context;)Z

    move-result v0

    .line 265
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v0, :cond_0

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s229:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s230:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s231:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 266
    if-eqz v0, :cond_1

    const v0, -0x9f2a71

    goto :goto_1

    :cond_1
    const v0, -0x54594a

    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setTextColor(I)V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v1, -0xcdd3c7

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    return-void
.end method

.method synthetic lambda$warnings$5$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 1

    .line 270
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->enabled(Landroid/content/Context;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    invoke-static {p2, v0}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->enabled(Landroid/content/Context;Z)V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$warnings$6$com-jmgo-setting-recovery-JmgoTempDiagnostics$Pane(Landroid/view/View;)V
    .locals 2

    .line 274
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-virtual {p1}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->test()V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const-string v0, "test"

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s232:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/jmgo/setting/recovery/JmgoTempAlertOverlay;->show(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s233:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method refresh()V
    .locals 30

    .line 307
    move-object/from16 v1, p0

    const-string v0, "ts"

    iget-boolean v2, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    if-eqz v2, :cond_16

    iget-object v2, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    if-nez v2, :cond_0

    goto/16 :goto_10

    .line 309
    :cond_0
    const/4 v2, 0x0

    :try_start_0
    iget-object v3, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->latest:Ljava/lang/reflect/Method;

    iget-object v4, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    new-array v5, v2, [Ljava/lang/Object;

    invoke-virtual {v3, v4, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    if-eqz v3, :cond_15

    const-string v4, "error"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto/16 :goto_e

    .line 310
    :cond_1
    const-string v4, "thermal"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "limits"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 311
    iget-object v6, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-virtual {v6, v3}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->sample(Lorg/json/JSONObject;)V

    .line 312
    iget-object v6, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    invoke-virtual {v6}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->events()Lorg/json/JSONArray;

    move-result-object v6

    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    .line 313
    const-wide/high16 v6, 0x7ff8000000000000L    # Double.NaN

    if-nez v4, :cond_2

    move-wide v10, v6

    goto :goto_0

    :cond_2
    const-string v8, "dmd"

    invoke-virtual {v4, v8, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-wide v10, v8

    .line 314
    :goto_0
    if-nez v4, :cond_3

    move-wide v14, v6

    goto :goto_1

    :cond_3
    const-string v8, "laser_max"

    invoke-virtual {v4, v8, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-wide v14, v8

    .line 315
    :goto_1
    if-nez v5, :cond_4

    move-wide v12, v6

    goto :goto_2

    :cond_4
    const-string v8, "dmd_shutdown"

    invoke-virtual {v5, v8, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-wide v12, v8

    .line 316
    :goto_2
    if-nez v5, :cond_5

    move-wide/from16 v16, v6

    goto :goto_3

    :cond_5
    const-string v8, "laser_derate"

    invoke-virtual {v5, v8, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    move-wide/from16 v16, v8

    .line 317
    :goto_3
    const-string v8, "temp"

    invoke-virtual {v3, v8, v6, v7}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v18

    .line 318
    const-string v6, "trip_passive0"

    const-wide v7, 0x405ec00000000000L    # 123.0

    invoke-virtual {v3, v6, v7, v8}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v20

    const-string v6, "throttled"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v22

    const/4 v6, 0x1

    if-eqz v4, :cond_7

    const-string v7, "fresh"

    invoke-virtual {v4, v7, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    move/from16 v23, v2

    goto :goto_5

    :cond_7
    :goto_4
    move/from16 v23, v6

    :goto_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v26, 0x3e8

    div-long v7, v7, v26

    move-wide/from16 v24, v7

    const-wide/16 v6, 0x0

    invoke-virtual {v3, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    sub-long v8, v24, v8

    invoke-static {v8, v9}, Ljava/lang/Math;->abs(J)J

    move-result-wide v8

    const-wide/16 v28, 0x10

    cmp-long v8, v8, v28

    if-gez v8, :cond_8

    const/16 v24, 0x1

    goto :goto_6

    :cond_8
    move/from16 v24, v2

    :goto_6
    const/16 v25, 0x0

    invoke-static/range {v10 .. v25}, Lcom/jmgo/setting/recovery/ProjectorHealthState;->evaluate(DDDDDDZZZZ)Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;

    move-result-object v8

    .line 319
    invoke-virtual {v3, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    div-long v11, v11, v26

    .line 320
    cmp-long v0, v9, v6

    if-lez v0, :cond_9

    sub-long/2addr v11, v9

    invoke-static {v6, v7, v11, v12}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    goto :goto_7

    :cond_9
    const-wide v6, 0x7fffffffffffffffL

    .line 321
    :goto_7
    if-lez v0, :cond_a

    cmp-long v0, v6, v28

    if-gez v0, :cond_a

    const/4 v0, 0x1

    goto :goto_8

    :cond_a
    move v0, v2

    .line 323
    :goto_8
    if-eqz v0, :cond_c

    iget v6, v8, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    const/4 v4, 0x1

    if-eq v6, v4, :cond_b

    goto :goto_9

    :cond_b
    move v6, v2

    goto :goto_a

    :cond_c
    :goto_9
    const/4 v6, 0x1

    .line 324
    :goto_a
    iget-object v7, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    if-eqz v6, :cond_d

    move v9, v2

    goto :goto_b

    :cond_d
    const/16 v9, 0x8

    :goto_b
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 325
    if-eqz v6, :cond_11

    .line 326
    iget-object v6, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    const/4 v7, 0x2

    if-nez v0, :cond_e

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s234:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_e
    iget v0, v8, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    if-ne v0, v7, :cond_f

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s235:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    :cond_f
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s236:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_c
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 327
    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    iget v6, v8, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    if-ne v6, v7, :cond_10

    const v6, -0x8884

    goto :goto_d

    :cond_10
    const v6, -0x54594a

    :goto_d
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 329
    :cond_11
    iget v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    const/4 v4, 0x1

    if-ne v0, v4, :cond_12

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    if-eqz v0, :cond_12

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    iget-object v4, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->log:Lcom/jmgo/setting/recovery/JmgoTempEventStore;

    const/16 v6, 0x64

    invoke-virtual {v4, v6}, Lcom/jmgo/setting/recovery/JmgoTempEventStore;->readable(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    :cond_12
    iget v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    const/4 v4, 0x3

    if-ne v0, v4, :cond_13

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    if-eqz v0, :cond_13

    invoke-virtual {v1, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->showSystem(Lorg/json/JSONObject;)V

    .line 331
    :cond_13
    iget v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-nez v0, :cond_14

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    if-eqz v0, :cond_14

    invoke-virtual {v1, v2, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->refreshHistory(ZLorg/json/JSONObject;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 332
    :cond_14
    goto :goto_f

    .line 309
    :cond_15
    :goto_e
    return-void

    .line 332
    :catchall_0
    move-exception v0

    const-string v3, "JmgoTempM4"

    const-string v4, "M4 refresh"

    invoke-static {v3, v4, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s237:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 333
    :goto_f
    return-void

    .line 307
    :cond_16
    :goto_10
    return-void
.end method

.method refreshHistory(ZLorg/json/JSONObject;)V
    .locals 8

    .line 336
    iget v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 337
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 338
    iget v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    if-nez v2, :cond_1

    const-wide/16 v2, 0x1388

    goto :goto_0

    :cond_1
    iget v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2

    const-wide/16 v2, 0x7530

    goto :goto_0

    :cond_2
    const-wide/32 v2, 0xea60

    .line 339
    :goto_0
    if-nez p1, :cond_3

    iget-wide v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    const-wide/16 v6, 0x0

    cmp-long p1, v4, v6

    if-lez p1, :cond_3

    iget-wide v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    sub-long v4, v0, v4

    cmp-long p1, v4, v2

    if-gez p1, :cond_3

    return-void

    .line 340
    :cond_3
    iput-wide v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    .line 341
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->rangeIndex:I

    .line 342
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ranges:[J

    aget-wide v1, v0, p1

    .line 343
    nop

    .line 344
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->get(Landroid/content/Context;)Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;

    move-result-object v0

    new-instance v3, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, p1, p2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/jmgo/setting/recovery/JmgoTempHistoryStore;->readRecent(JLcom/jmgo/setting/recovery/JmgoTempHistoryStore$HistoryCallback;)V

    .line 361
    return-void

    .line 336
    :cond_4
    :goto_1
    return-void
.end method

.method remote(Landroid/view/KeyEvent;Landroid/view/View;)Z
    .locals 13

    .line 170
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    .line 171
    const/4 v1, 0x4

    const/16 v2, 0x14

    const/16 v3, 0x13

    const/16 v4, 0x16

    const/16 v5, 0x42

    const/16 v6, 0x17

    const/4 v7, 0x0

    const/16 v8, 0x15

    if-eq v0, v8, :cond_0

    if-eq v0, v4, :cond_0

    if-eq v0, v3, :cond_0

    if-eq v0, v2, :cond_0

    if-eq v0, v6, :cond_0

    if-eq v0, v5, :cond_0

    if-eq v0, v1, :cond_0

    .line 174
    return v7

    .line 175
    :cond_0
    iget-boolean v9, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    const-string v10, "JMGO_M4_Dpad"

    const/4 v11, -0x1

    const/4 v12, 0x1

    if-nez v9, :cond_3

    .line 176
    if-eq v0, v4, :cond_1

    if-eq v0, v6, :cond_1

    if-eq v0, v5, :cond_1

    return v7

    .line 177
    :cond_1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-nez p1, :cond_2

    .line 178
    iput-boolean v12, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    iput v11, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    .line 179
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "entered page, tab="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v10, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 181
    :cond_2
    return v12

    .line 183
    :cond_3
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v9

    if-eqz v9, :cond_4

    return v12

    .line 184
    :cond_4
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-lez p1, :cond_6

    if-eq v0, v6, :cond_5

    if-ne v0, v5, :cond_6

    :cond_5
    return v12

    .line 185
    :cond_6
    if-ne v0, v1, :cond_7

    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->leave(Landroid/view/View;)V

    return v12

    .line 186
    :cond_7
    if-ne v0, v8, :cond_a

    .line 187
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ltz p1, :cond_8

    iput v11, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    goto/16 :goto_1

    .line 188
    :cond_8
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-lez p1, :cond_9

    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    sub-int/2addr p1, v12

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->switchTo(I)V

    goto/16 :goto_1

    .line 189
    :cond_9
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->leave(Landroid/view/View;)V

    goto/16 :goto_1

    .line 190
    :cond_a
    if-ne v0, v4, :cond_c

    .line 191
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ltz p1, :cond_b

    iput v11, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    goto/16 :goto_1

    .line 192
    :cond_b
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    array-length p2, p2

    sub-int/2addr p2, v12

    if-ge p1, p2, :cond_15

    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    add-int/2addr p1, v12

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->switchTo(I)V

    goto/16 :goto_1

    .line 193
    :cond_c
    const/high16 p1, 0x430c0000    # 140.0f

    if-ne v0, v2, :cond_11

    .line 194
    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-gez p2, :cond_e

    .line 195
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_d

    iput v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    goto :goto_0

    .line 196
    :cond_d
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    if-eqz p2, :cond_10

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v7, p1}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    goto :goto_0

    .line 197
    :cond_e
    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v12

    if-ge p2, v1, :cond_f

    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    add-int/2addr p1, v12

    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    goto :goto_0

    .line 198
    :cond_f
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    if-eqz p2, :cond_10

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {p2, v7, p1}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    .line 199
    :cond_10
    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    goto :goto_1

    .line 200
    :cond_11
    if-ne v0, v3, :cond_13

    .line 201
    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ltz p2, :cond_12

    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    sub-int/2addr p1, v12

    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    goto :goto_1

    .line 202
    :cond_12
    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    if-eqz p2, :cond_15

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v1, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result p1

    neg-int p1, p1

    invoke-virtual {p2, v7, p1}, Landroid/widget/ScrollView;->smoothScrollBy(II)V

    goto :goto_1

    .line 203
    :cond_13
    if-eq v0, v6, :cond_14

    if-ne v0, v5, :cond_15

    .line 204
    :cond_14
    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ltz p1, :cond_15

    iget p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    iget-object p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-ge p1, p2, :cond_15

    .line 205
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    .line 206
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "control selected "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v10, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 209
    :cond_15
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "key="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " page="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " control="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget p2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v10, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 210
    return v12
.end method

.method public run()V
    .locals 3

    .line 304
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->refresh()V

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_1
    return-void
.end method

.method showSystem(Lorg/json/JSONObject;)V
    .locals 10

    .line 375
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 376
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 377
    const-string v1, "model"

    const-string v2, ""

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s238:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    const-string v1, "firmware_version"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s239:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 379
    const-string v1, "dlp_version"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "DLP"

    invoke-static {v0, v3, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 380
    const-string v1, "chip"

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s240:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    const-string v1, "freq"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s93:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s241:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, p1, v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemNumber(Ljava/lang/StringBuilder;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 382
    const-string v1, "mem_total"

    const-wide/high16 v2, 0x7ff8000000000000L    # Double.NaN

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 383
    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    const-wide/16 v6, 0x0

    if-eqz v1, :cond_1

    cmpl-double v1, v4, v6

    if-lez v1, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v8, 0x4090000000000000L    # 1024.0

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s242:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s243:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 384
    :cond_1
    const-string v1, "storage_total_kb"

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 385
    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result v1

    if-eqz v1, :cond_2

    cmpl-double v1, v4, v6

    if-lez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-wide/high16 v8, 0x4130000000000000L    # 1048576.0

    div-double/2addr v4, v8

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v4

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s244:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s245:Ljava/lang/String;

    invoke-static/range {v4 .. v4}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 386
    :cond_2
    const-string v1, "output_width"

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    .line 387
    const-string v1, "output_height"

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v8

    .line 388
    const-string v1, "output_hz"

    invoke-virtual {p1, v1, v2, v3}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    .line 389
    invoke-static {v4, v5}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_3

    cmpl-double p1, v4, v6

    if-lez p1, :cond_3

    invoke-static {v8, v9}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_3

    cmpl-double p1, v8, v6

    if-lez p1, :cond_3

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result p1

    if-eqz p1, :cond_3

    cmpl-double p1, v1, v6

    if-lez p1, :cond_3

    .line 390
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v4, v5}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " \u00d7 "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v8, v9}, Ljava/lang/Math;->round(D)J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " / "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-static {v1, v2}, Ljava/lang/Math;->round(D)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s246:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s247:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->addSystemText(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)V

    .line 392
    :cond_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s248:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 393
    return-void
.end method

.method declared-synchronized start()V
    .locals 5

    monitor-enter p0

    .line 291
    :try_start_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 293
    :cond_0
    const/4 v0, 0x0

    :try_start_1
    const-string v1, "io.github.jmgotemp.Monitor"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    .line 294
    const-string v2, "get"

    const-class v3, Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    .line 295
    const-string v2, "acquire"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    new-array v4, v0, [Ljava/lang/Object;

    invoke-virtual {v2, v3, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 296
    const-string v2, "latest"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->latest:Ljava/lang/reflect/Method;

    const-string v2, "apiJson"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    iput-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->apiJson:Ljava/lang/reflect/Method;

    const-string v2, "release"

    new-array v3, v0, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->release:Ljava/lang/reflect/Method;

    .line 297
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ui:Landroid/os/Handler;

    invoke-virtual {v1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const-string v1, "JmgoTempM4"

    const-string v2, "Shared native Monitor acquired; M4 diagnostics"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 298
    :catchall_0
    move-exception v1

    :try_start_2
    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s249:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->status:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "JmgoTempM4"

    const-string v2, "Monitor unavailable"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :goto_0
    nop

    .line 299
    monitor-exit p0

    return-void

    .line 290
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method declared-synchronized stop()V
    .locals 4

    monitor-enter p0

    .line 301
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->ui:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->release:Ljava/lang/reflect/Method;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->release:Ljava/lang/reflect/Method;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;

    new-array v3, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v2, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    const-string v2, "JmgoTempM4"

    const-string v3, "Monitor release error"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 302
    :cond_0
    :goto_0
    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->acquired:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->monitor:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 303
    monitor-exit p0

    return-void

    .line 300
    :catchall_1
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v0
.end method

.method switchTo(I)V
    .locals 6

    .line 141
    iput p1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuChart:Lcom/jmgo/setting/recovery/JmgoTempChartView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->eventsText:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tempHeading:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->fanHeading:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->cpuHeading:Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->windowButton:Landroid/widget/Button;

    .line 142
    if-nez p1, :cond_0

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphTs:J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->lastGraphQueryMs:J

    .line 143
    :cond_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->scrollArea:Landroid/widget/ScrollView;

    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    .line 144
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    array-length v3, v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_4

    .line 145
    if-ne v2, p1, :cond_1

    goto :goto_1

    :cond_1
    move v4, v1

    :goto_1
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    aget-object v3, v3, v2

    if-eqz v4, :cond_2

    move v5, v0

    goto :goto_2

    :cond_2
    const v5, -0x2f352a

    :goto_2
    invoke-virtual {v3, v5}, Landroid/widget/Button;->setTextColor(I)V

    .line 146
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    aget-object v3, v3, v2

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    if-eqz v4, :cond_3

    const v4, -0x92b693

    goto :goto_3

    :cond_3
    const v4, -0xcbd3c5

    :goto_3
    invoke-static {v5, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 144
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 148
    :cond_4
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->charts()V

    goto :goto_4

    :cond_5
    if-ne p1, v4, :cond_6

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->events()V

    goto :goto_4

    :cond_6
    const/4 v0, 0x2

    if-ne p1, v0, :cond_7

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->warnings()V

    goto :goto_4

    :cond_7
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->system()V

    .line 149
    :goto_4
    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->refresh()V

    invoke-virtual {p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->updateNavFocus()V

    .line 150
    return-void
.end method

.method system()V
    .locals 7

    .line 281
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s250:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v4, 0x41d80000    # 27.0f

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 282
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v1, -0x11160e

    const/4 v2, 0x0

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s81:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0xb

    invoke-static {v0, v3, v5, v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->text(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    .line 283
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    const/16 v1, 0x33

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 284
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const v2, 0x283a3440

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->shape(Landroid/content/Context;I)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 285
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v6, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v2

    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v6, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v0, v1, v3, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 286
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 287
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->techText:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 288
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s251:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 289
    return-void
.end method

.method updateNavFocus()V
    .locals 6

    .line 157
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    array-length v2, v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_2

    .line 158
    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    aget-object v2, v2, v1

    iget v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-ne v1, v4, :cond_0

    const v4, -0x92b693

    goto :goto_1

    :cond_0
    const v4, -0xcbd3c5

    :goto_1
    iget-boolean v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    if-eqz v5, :cond_1

    iget v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-gez v5, :cond_1

    iget v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    if-ne v1, v5, :cond_1

    goto :goto_2

    :cond_1
    move v3, v0

    :goto_2
    invoke-direct {p0, v4, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusSurface(IZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 160
    :cond_2
    move v1, v0

    :goto_3
    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 161
    iget-object v2, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 162
    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    if-eqz v4, :cond_3

    iget v4, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ne v4, v1, :cond_3

    move v4, v3

    goto :goto_4

    :cond_3
    move v4, v0

    :goto_4
    const v5, -0xcdd3c7

    invoke-direct {p0, v5, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusSurface(IZ)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 160
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 164
    :cond_4
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusInPage:Z

    if-eqz v0, :cond_6

    .line 165
    iget v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    if-ltz v0, :cond_5

    iget v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_5

    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    iget v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->focusControl:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    goto :goto_5

    :cond_5
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->tabs:[Landroid/widget/Button;

    iget v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->section:I

    aget-object v0, v0, v1

    .line 166
    :goto_5
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 168
    :cond_6
    return-void
.end method

.method warnings()V
    .locals 10

    .line 251
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s252:Ljava/lang/String;

    invoke-static/range {v0 .. v0}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->heading(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v4, 0x41f80000    # 31.0f

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 252
    const-string v0, "cpu"

    const-string v1, "throttle"

    const-string v2, "laser"

    const-string v3, "dmd"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 253
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s253:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s254:Ljava/lang/String;

    invoke-static/range {v2 .. v2}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s255:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s256:Ljava/lang/String;

    invoke-static/range {v5 .. v5}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    .line 254
    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/high16 v5, 0x40a00000    # 5.0f

    const/4 v6, 0x1

    const/4 v7, 0x4

    if-ge v3, v7, :cond_0

    .line 255
    aget-object v7, v0, v3

    new-instance v8, Landroid/widget/Button;

    iget-object v9, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v9, 0x41500000    # 13.0f

    invoke-virtual {v8, v9}, Landroid/widget/Button;->setTextSize(F)V

    .line 256
    new-instance v9, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda2;

    invoke-direct {v9, p0, v7, v8, v1}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;Ljava/lang/String;Landroid/widget/Button;[Ljava/lang/String;)V

    .line 257
    invoke-interface {v9}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    new-instance v6, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda3;

    invoke-direct {v6, p0, v7, v9}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 258
    iget-object v6, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 259
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iget-object v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v7, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 261
    :cond_0
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 262
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 263
    new-instance v3, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;

    invoke-direct {v3, p0, v0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;Landroid/widget/Button;)V

    .line 268
    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    .line 269
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    .line 270
    new-instance v7, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0, v3}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v7}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 272
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v8, 0x420c0000    # 35.0f

    invoke-static {v7, v8}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v3, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-static {v7, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v5, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v0, Landroid/widget/Button;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s257:Ljava/lang/String;

    invoke-static/range {v3 .. v3}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setAllCaps(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    .line 274
    invoke-virtual {v0, v6}, Landroid/widget/Button;->setFocusableInTouchMode(Z)V

    new-instance v1, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 275
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->controls:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 276
    iget-object v1, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->body:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->c:Landroid/content/Context;

    const/high16 v5, 0x421c0000    # 39.0f

    invoke-static {v3, v5}, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    iget-object v0, p0, Lcom/jmgo/setting/recovery/JmgoTempDiagnostics$Pane;->foot:Landroid/widget/TextView;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s258:Ljava/lang/String;

    invoke-static/range {v1 .. v1}, Lcom/jmgo/setting/recovery/SettingsPlusLocaleText;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 278
    return-void
.end method
