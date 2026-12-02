.class public final Lcom/jmgo/setting/recovery/RemoteCompactPicker;
.super Ljava/lang/Object;
.source "RemoteCompactPicker.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;,
        Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;,
        Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;
    }
.end annotation


# static fields
.field private static final BACK_CLOSE_GATE:Lcom/jmgo/setting/recovery/PickerBackCloseGate;

.field private static final BG:I = -0xe3dfde

.field private static final CHECKED:I = -0xab237e

.field private static final FG:I = -0xe0e12

.field private static final FOCUS:I = -0x231817

.field private static final FOCUS_FILL:I = -0xb5a9a4

.field private static final ICONS:[I

.field private static final IDS:[Ljava/lang/String;

.field private static final LABELS:[Ljava/lang/String;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MUTED:I = -0x403733

.field private static final OWNER_GROUPS:[Ljava/lang/String;

.field private static final PANEL:I = -0xcfc8c6

.field private static final TAG:Ljava/lang/String; = "JMGO_CompactPicker"

.field private static volatile active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;


# instance fields
.field private final actionsTab:Landroid/widget/TextView;

.field private final appsTab:Landroid/widget/TextView;

.field private final assignedApp:Z

.field private final c:Landroid/content/Context;

.field private cachedApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final dashboardMode:Z

.field private dashboardSection:Ljava/lang/String;

.field private dashboardSubsection:Ljava/lang/String;

.field private volatile diagnosticsOpen:Z

.field private final dialog:Landroid/app/Dialog;

.field private focusEpoch:I

.field private focusedTab:I

.field private focusedTile:I

.field private generation:I

.field private final gridRowStart:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/GridLayout;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final includeMetrics:Z

.field private final keyGate:Lcom/jmgo/setting/recovery/PickerKeyGate;

.field private final list:Landroid/widget/LinearLayout;

.field private nextVisualRow:I

.field private paintedTile:I

.field private pendingReset:I

.field private pendingResetUntil:J

.field private final presetNames:[Landroid/widget/TextView;

.field private final resetBlock:Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;

.field private final scroll:Landroid/widget/ScrollView;

.field private final selectableTiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final selected:Ljava/lang/String;

.field private final selection:Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;

.field private final settingsKey:Z

.field private showingApps:Z

.field private final tileAssigned:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private final tileCols:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final tileNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final tileRows:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final unifiedDashboard:Z

.field private final usedDashboard:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 44
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->MAIN:Landroid/os/Handler;

    .line 48
    new-instance v0, Lcom/jmgo/setting/recovery/PickerBackCloseGate;

    invoke-direct {v0}, Lcom/jmgo/setting/recovery/PickerBackCloseGate;-><init>()V

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->BACK_CLOSE_GATE:Lcom/jmgo/setting/recovery/PickerBackCloseGate;

    .line 60
    const-string v8, "__quick.smart_brightness_up__"

    const-string v9, "__quick.aperture_up__"

    const-string v1, "__quick.none__"

    const-string v2, "__quick.settings_stock__"

    const-string v3, "__quick.next_active_input__"

    const-string v4, "__quick.brightness_down__"

    const-string v5, "__quick.smart_brightness_down__"

    const-string v6, "__quick.aperture_down__"

    const-string v7, "__quick.brightness_up__"

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->IDS:[Ljava/lang/String;

    .line 64
    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s3:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s57:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s560:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s561:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s371:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s56:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s4:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s58:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s55:Ljava/lang/String;

    filled-new-array/range {v1 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->LABELS:[Ljava/lang/String;

    .line 68
    const/16 v0, 0x9

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->ICONS:[I

    .line 511
    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s372:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s373:Ljava/lang/String;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s317:Ljava/lang/String;

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s377:Ljava/lang/String;

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s376:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s329:Ljava/lang/String;

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->OWNER_GROUPS:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x1080038
        0x108004c
        0x1080052
        0x1080059
        0x1080057
        0x108003a
        0x1080059
        0x1080057
        0x108003a
    .end array-data
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZZZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "ZZZZ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;",
            ")V"
        }
    .end annotation

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    .line 88
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    .line 90
    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    .line 91
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    .line 92
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    .line 93
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    .line 94
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    .line 95
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    .line 96
    new-instance v1, Ljava/util/IdentityHashMap;

    invoke-direct {v1}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    .line 97
    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    .line 99
    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingReset:I

    .line 100
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingResetUntil:J

    .line 101
    const/4 v2, 0x2

    new-array v3, v2, [Landroid/widget/TextView;

    iput-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    .line 103
    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    .line 105
    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 107
    new-instance v3, Lcom/jmgo/setting/recovery/PickerKeyGate;

    invoke-direct {v3}, Lcom/jmgo/setting/recovery/PickerKeyGate;-><init>()V

    iput-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->keyGate:Lcom/jmgo/setting/recovery/PickerKeyGate;

    .line 108
    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    .line 128
    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    iput-object p11, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selection:Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selected:Ljava/lang/String;

    iput-boolean p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->assignedApp:Z

    iput-boolean p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->settingsKey:Z

    .line 129
    iput-boolean p7, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    .line 130
    const/4 p1, 0x1

    if-eqz p7, :cond_0

    sget-object p4, Lcom/jmgo/setting/plus/Tr;->s115:Ljava/lang/String;

    invoke-virtual {p4, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_0

    move p4, p1

    goto :goto_0

    :cond_0
    move p4, v0

    :goto_0
    iput-boolean p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->unifiedDashboard:Z

    .line 131
    iput-boolean p8, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->includeMetrics:Z

    .line 132
    new-instance p4, Ljava/util/HashSet;

    if-nez p9, :cond_1

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    goto :goto_1

    :cond_1
    invoke-direct {p4, p9}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    :goto_1
    iput-object p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    .line 133
    iput-object p10, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->resetBlock:Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;

    .line 134
    new-instance p4, Landroid/app/Dialog;

    iget-object p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {p4, p5}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    iput-object p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    iget-object p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {p4, p1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 135
    new-instance p4, Landroid/widget/LinearLayout;

    iget-object p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {p4, p5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 136
    iget-object p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p6, 0x14

    invoke-static {p5, p6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p5

    iget-object p8, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p9, 0xe

    invoke-static {p8, p9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p8

    iget-object p9, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p9, p6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    iget-object p9, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p10, 0xc

    invoke-static {p9, p10}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p9

    invoke-virtual {p4, p5, p8, p6, p9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 137
    iget-object p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayPanel(Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object p5

    invoke-virtual {p4, p5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 138
    iget-object p5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    new-instance p6, Ljava/lang/StringBuilder;

    invoke-direct {p6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object p8, Lcom/jmgo/setting/plus/Tr;->s562:Ljava/lang/String;

    invoke-virtual {p6, p8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p6

    invoke-virtual {p6, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 p6, 0x13

    const p8, -0xe0e12

    invoke-static {p5, p2, p6, p8, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 139
    invoke-virtual {p2}, Landroid/widget/TextView;->setSingleLine()V

    sget-object p5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 140
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p9, 0x20

    invoke-static {p6, p9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    invoke-direct {p5, v1, p6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, p2, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    if-eqz p3, :cond_2

    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s563:Ljava/lang/String;

    goto :goto_2

    :cond_2
    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s564:Ljava/lang/String;

    :goto_2
    const p5, -0x403733

    invoke-static {p2, p3, p10, p5, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 142
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p9, 0x19

    invoke-static {p6, p9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    invoke-direct {p3, v1, p6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 143
    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p9, 0xa

    invoke-static {p6, p9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    iput p6, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 145
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p10, 0x25

    invoke-static {p6, p10}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    invoke-direct {p3, v1, p6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 146
    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p6, p9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    iput p6, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p4, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    sget-object p6, Lcom/jmgo/setting/plus/Tr;->s565:Ljava/lang/String;

    const/16 p9, 0xd

    invoke-static {p3, p6, p9, p8, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    sget-object p6, Lcom/jmgo/setting/plus/Tr;->s566:Ljava/lang/String;

    invoke-static {p3, p6, p9, p8, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p3

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    .line 148
    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    filled-new-array {p3, p6}, [Landroid/widget/TextView;

    move-result-object p3

    move p6, v0

    :goto_3
    const/16 p8, 0x11

    const/high16 p9, 0x3f800000    # 1.0f

    if-ge p6, v2, :cond_3

    aget-object p10, p3, p6

    .line 149
    invoke-virtual {p10, p8}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p10, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {p10, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 150
    new-instance p8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p8, v0, v1, p9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 151
    iget-object p9, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 p11, 0x6

    invoke-static {p9, p11}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p9

    iput p9, p8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p2, p10, p8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    add-int/lit8 p6, p6, 0x1

    goto :goto_3

    .line 153
    :cond_3
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    new-instance p3, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 154
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    new-instance p3, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 155
    new-instance p2, Landroid/widget/ScrollView;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->setSmoothScrollingEnabled(Z)V

    .line 160
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    const/high16 p3, 0x60000

    invoke-virtual {p2, p3}, Landroid/widget/ScrollView;->setDescendantFocusability(I)V

    .line 161
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const p6, 0x7331393e

    const p10, 0x1e93a5ad

    invoke-static {p3, p6, p10, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/ScrollView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 163
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 p3, 0x7

    invoke-static {p2, p3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p2

    iget-object p6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p6, p3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p6

    iget-object p10, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p10, p3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p10

    iget-object p11, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {p11, p3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-virtual {p1, p2, p6, p10, p3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 164
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 165
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v1, v0, p9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p4, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s567:Ljava/lang/String;

    const/16 p3, 0xb

    invoke-static {p1, p2, p3, p5, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 167
    invoke-virtual {p1, p8}, Landroid/widget/TextView;->setGravity(I)V

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 p5, 0x1d

    invoke-static {p3, p5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p3

    invoke-direct {p2, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p4, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1, p4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 169
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0, p7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;Z)V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 174
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    new-instance p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda3;

    invoke-direct {p2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda3;-><init>()V

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    .line 177
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    new-instance p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 180
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    new-instance p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 183
    return-void
.end method

.method private action(Landroid/widget/GridLayout;I)V
    .locals 3

    .line 473
    nop

    .line 475
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    sget-object v2, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->ICONS:[I

    aget v2, v2, p2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 476
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const v1, -0x34352c

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 477
    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    nop

    .line 478
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->IDS:[Ljava/lang/String;

    aget-object v1, v1, p2

    sget-object v2, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->LABELS:[Ljava/lang/String;

    aget-object p2, v2, p2

    invoke-direct {p0, p1, v1, p2, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    .line 479
    return-void
.end method

.method private addDiagnosticsTile()V
    .locals 7

    .line 238
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s568:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 239
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->describedList()Landroid/widget/GridLayout;

    move-result-object v2

    .line 240
    const v5, 0x1080041

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s569:Ljava/lang/String;

    const-string v3, "__diagnostics.input__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s570:Ljava/lang/String;

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 243
    return-void
.end method

.method private approvedLeafs(Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 524
    sget-object p2, Lcom/jmgo/setting/plus/Tr;->s329:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 525
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->renderGroupedSoundCatalogue()V

    .line 526
    return-void

    .line 529
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->describedList()Landroid/widget/GridLayout;

    move-result-object p2

    .line 530
    nop

    .line 531
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->approved()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v0, 0x0

    move v7, v0

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    .line 532
    iget-object v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    .line 533
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "__oem."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "__"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 534
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    .line 535
    :cond_2
    const-string v1, "toggle"

    iget-object v3, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->kind:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 536
    const v1, 0x108006b

    move v4, v1

    goto :goto_2

    .line 537
    :cond_3
    const-string v1, "action"

    iget-object v3, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->kind:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 538
    const v1, 0x1080050

    goto :goto_1

    :cond_4
    const v1, 0x1080042

    :goto_1
    move v4, v1

    .line 539
    :goto_2
    iget-object v3, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    .line 540
    invoke-static {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 539
    move-object v0, p0

    move-object v1, p2

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 541
    add-int/lit8 v7, v7, 0x1

    .line 542
    goto :goto_0

    .line 543
    :cond_5
    if-nez v7, :cond_6

    sget-object p1, Lcom/jmgo/setting/plus/Tr;->s571:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 544
    :cond_6
    return-void
.end method

.method private static bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 115
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 116
    if-lez p3, :cond_0

    invoke-static {p0, p3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private clearResetConfirmation()V
    .locals 2

    .line 360
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingReset:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingResetUntil:J

    .line 361
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    .line 362
    iget-boolean v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->unifiedDashboard:Z

    if-eqz v1, :cond_0

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s572:Ljava/lang/String;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s573:Ljava/lang/String;

    .line 361
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 363
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    aget-object v0, v0, v1

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s574:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    :cond_2
    return-void
.end method

.method private customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 6

    .line 481
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 482
    return-void
.end method

.method private customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 7

    .line 484
    nop

    .line 486
    const/4 v0, 0x0

    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-virtual {v1, p4}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 487
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const p4, -0x34352c

    invoke-virtual {v0, p4}, Landroid/graphics/drawable/Drawable;->setTint(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 488
    :catchall_0
    move-exception p4

    :cond_0
    :goto_0
    move-object v5, v0

    .line 489
    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    .line 490
    return-void
.end method

.method private describedList()Landroid/widget/GridLayout;
    .locals 5

    .line 354
    new-instance v0, Landroid/widget/GridLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 355
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 356
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    return-object v0
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 113
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    int-to-float p1, p1

    mul-float/2addr p0, p1

    const/high16 p1, 0x3f000000    # 0.5f

    add-float/2addr p0, p1

    float-to-int p0, p0

    return p0
.end method

.method private focusOnReady()V
    .locals 4

    .line 834
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v0, :cond_0

    .line 836
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    .line 837
    return-void

    .line 839
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 840
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    .line 841
    return-void

    .line 843
    :cond_1
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-ltz v0, :cond_2

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 845
    :goto_0
    iget v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 846
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    new-instance v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;

    invoke-direct {v3, p0, v1, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;II)V

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 851
    return-void
.end method

.method private focusTab(I)V
    .locals 2

    .line 889
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->clearResetConfirmation()V

    .line 890
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 891
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    .line 892
    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    .line 893
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 894
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->refreshFocusDecor()V

    .line 895
    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    :goto_0
    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    .line 896
    return-void
.end method

.method private focusTile(I)V
    .locals 7

    .line 853
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_7

    if-ltz p1, :cond_7

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto/16 :goto_4

    .line 854
    :cond_0
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 858
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    .line 859
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 860
    :cond_2
    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    .line 861
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->refreshFocusDecor()V

    .line 862
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 866
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v1

    .line 867
    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 868
    :goto_1
    instance-of v3, v2, Landroid/view/View;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    if-eq v2, v3, :cond_3

    .line 869
    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getTop()I

    move-result v3

    add-int/2addr v1, v3

    .line 870
    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    goto :goto_1

    .line 872
    :cond_3
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    .line 873
    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v4, 0xa

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v3

    .line 874
    iget-object v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v4

    .line 875
    nop

    .line 876
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    .line 877
    add-int v5, v4, v3

    const/4 v6, 0x0

    if-ge v1, v5, :cond_4

    sub-int/2addr v1, v3

    invoke-static {v6, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_2

    .line 878
    :cond_4
    add-int v1, v4, v2

    sub-int/2addr v1, v3

    if-le v0, v1, :cond_5

    sub-int/2addr v0, v2

    add-int v4, v0, v3

    .line 879
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 880
    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 881
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v6, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 882
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "STABLE_CURSOR mode="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v3, :cond_6

    const-string v3, "dashboard"

    goto :goto_3

    :cond_6
    const-string v3, "remote"

    :goto_3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " apps="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " tile="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " row="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    .line 883
    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " col="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    .line 884
    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " scroll="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " viewport="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 882
    const-string v0, "JMGO_CompactPicker"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 885
    return-void

    .line 853
    :cond_7
    :goto_4
    return-void
.end method

.method private grid()Landroid/widget/GridLayout;
    .locals 5

    .line 348
    new-instance v0, Landroid/widget/GridLayout;

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 349
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 350
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private handleRemoteKey(I)V
    .locals 9

    .line 300
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 301
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "INPUT_TIMING_PICKER_UI_START key="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "JMGO_CompactPicker"

    invoke-static {v3, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 302
    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    const/4 v4, 0x1

    add-int/2addr v2, v4

    iput v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 303
    iget v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    .line 304
    const/4 v5, 0x4

    if-ne p1, v5, :cond_2

    .line 305
    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 306
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    goto :goto_0

    .line 307
    :cond_0
    iput-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    .line 308
    :goto_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->redrawDashboardActions()V

    goto :goto_1

    .line 310
    :cond_1
    sget-object p1, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->BACK_CLOSE_GATE:Lcom/jmgo/setting/recovery/PickerBackCloseGate;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v0, v1}, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->noteClosed(J)V

    .line 311
    const-string p1, "BACK_CLOSE_DISMISS"

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 312
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 314
    :goto_1
    return-void

    .line 316
    :cond_2
    const/16 v5, 0x17

    const-string v6, " apps="

    if-eq p1, v5, :cond_4

    const/16 v5, 0x42

    if-eq p1, v5, :cond_4

    const/16 v5, 0xa0

    if-ne p1, v5, :cond_3

    goto :goto_2

    .line 325
    :cond_3
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->moveFocus(I)Z

    .line 326
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "INPUT_TIMING_PICKER_FOCUS_END key="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " durationMs="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 327
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    sub-long/2addr v7, v0

    invoke-virtual {v4, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 326
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 328
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FOCUS key="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " from="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " to="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " tab="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 330
    return-void

    .line 318
    :cond_4
    :goto_2
    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-ltz p1, :cond_5

    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_5

    .line 319
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PICKER_SELECT tile="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 320
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    goto :goto_3

    .line 321
    :cond_5
    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    if-ne p1, v4, :cond_6

    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    goto :goto_3

    .line 322
    :cond_6
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->performClick()Z

    .line 323
    :goto_3
    return-void
.end method

.method private hasAvailable(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    .line 515
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->approved()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    .line 516
    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 517
    :cond_0
    if-eqz p2, :cond_1

    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->subgroup:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    .line 518
    :cond_1
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "__oem."

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v1, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "__"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const/4 p1, 0x1

    return p1

    .line 519
    :cond_2
    goto :goto_0

    .line 520
    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private heading(Ljava/lang/String;)V
    .locals 4

    .line 344
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const v1, -0x403733

    const/4 v2, 0x1

    const/16 v3, 0xb

    invoke-static {v0, p1, v3, v1, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 v1, 0x7

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 v2, 0x4

    invoke-static {v1, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 345
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v3, 0x18

    invoke-static {v2, v3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 346
    return-void
.end method

.method static synthetic lambda$new$3(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 174
    const-string p0, "OVERLAY"

    invoke-static {p2, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->onRemoteKey(Landroid/view/KeyEvent;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$onRemoteKey$7(Lcom/jmgo/setting/recovery/RemoteCompactPicker;I)V
    .locals 1

    .line 294
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    if-ne v0, p0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    if-nez v0, :cond_0

    .line 295
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->handleRemoteKey(I)V

    .line 296
    :cond_0
    return-void
.end method

.method static synthetic lambda$showApps$9(Ljava/text/Collator;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;)I
    .locals 4

    .line 804
    iget-wide v0, p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->installedAt:J

    iget-wide v2, p1, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->installedAt:J

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    .line 805
    if-eqz v0, :cond_0

    return v0

    .line 806
    :cond_0
    iget-object v0, p1, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->name:Ljava/lang/String;

    iget-object v1, p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->name:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 807
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    iget-object p0, p1, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->id:Ljava/lang/String;

    iget-object p1, p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->id:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p0

    :goto_0
    return p0
.end method

.method private moveFocus(I)Z
    .locals 9

    .line 920
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->clearResetConfirmation()V

    .line 921
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 922
    :goto_0
    const/16 v3, 0x14

    const/16 v4, 0x16

    const/16 v5, 0x15

    if-eqz v0, :cond_4

    .line 923
    if-ne p1, v5, :cond_1

    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    return v2

    .line 924
    :cond_1
    if-ne p1, v4, :cond_2

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    return v2

    .line 925
    :cond_2
    if-ne p1, v3, :cond_3

    .line 926
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTile(I)V

    return v2

    .line 928
    :cond_3
    return v2

    .line 930
    :cond_4
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    iget v6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-interface {v0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    iget v7, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-interface {v6, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    .line 931
    nop

    .line 932
    const/16 v7, 0x13

    if-ne p1, v7, :cond_6

    .line 933
    if-nez v0, :cond_5

    iget-boolean p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    return v2

    .line 934
    :cond_5
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    .line 935
    :cond_6
    if-ne p1, v3, :cond_7

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 936
    :cond_7
    if-ne p1, v5, :cond_8

    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    .line 937
    :cond_8
    if-ne p1, v4, :cond_f

    add-int/lit8 v6, v6, 0x1

    .line 939
    :goto_1
    nop

    .line 940
    const/4 v3, -0x1

    const/4 v7, 0x4

    :goto_2
    iget-object v8, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v1, v8, :cond_d

    .line 941
    iget-object v8, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    if-eq v8, v0, :cond_9

    goto :goto_3

    .line 942
    :cond_9
    iget-object v8, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    invoke-interface {v8, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    .line 943
    if-eq p1, v5, :cond_a

    if-ne p1, v4, :cond_b

    :cond_a
    if-eqz v8, :cond_b

    goto :goto_3

    .line 944
    :cond_b
    if-ge v8, v7, :cond_c

    move v3, v1

    move v7, v8

    .line 940
    :cond_c
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 946
    :cond_d
    if-ltz v3, :cond_e

    invoke-direct {p0, v3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTile(I)V

    .line 947
    :cond_e
    return v2

    .line 938
    :cond_f
    return v1
.end method

.method public static onRemoteKey(Landroid/view/KeyEvent;)Z
    .locals 1

    .line 260
    const-string v0, "UNKNOWN"

    invoke-static {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->onRemoteKey(Landroid/view/KeyEvent;Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public static onRemoteKey(Landroid/view/KeyEvent;Ljava/lang/String;)Z
    .locals 19

    .line 265
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    return v2

    .line 266
    :cond_0
    sget-object v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    .line 267
    const/4 v4, 0x4

    const/4 v5, 0x1

    if-eqz v3, :cond_7

    iget-object v6, v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v6}, Landroid/app/Dialog;->isShowing()Z

    move-result v6

    if-eqz v6, :cond_7

    iget-boolean v6, v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    if-eqz v6, :cond_1

    goto/16 :goto_1

    .line 272
    :cond_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v6

    .line 273
    const/16 v7, 0x13

    if-eq v6, v7, :cond_2

    const/16 v7, 0x14

    if-eq v6, v7, :cond_2

    const/16 v7, 0x15

    if-eq v6, v7, :cond_2

    const/16 v7, 0x16

    if-eq v6, v7, :cond_2

    const/16 v7, 0x17

    if-eq v6, v7, :cond_2

    const/16 v7, 0x42

    if-eq v6, v7, :cond_2

    const/16 v7, 0xa0

    if-eq v6, v7, :cond_2

    if-eq v6, v4, :cond_2

    .line 276
    return v2

    .line 278
    :cond_2
    monitor-enter v3

    .line 279
    :try_start_0
    iget-object v7, v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->keyGate:Lcom/jmgo/setting/recovery/PickerKeyGate;

    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getAction()I

    move-result v8

    .line 280
    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v10

    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getDownTime()J

    move-result-wide v11

    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v13

    .line 281
    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getDeviceId()I

    move-result v15

    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getSource()I

    move-result v16

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v17

    .line 279
    move v9, v6

    invoke-virtual/range {v7 .. v18}, Lcom/jmgo/setting/recovery/PickerKeyGate;->check(IIIJJIIJ)I

    move-result v4

    .line 282
    iget v7, v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iget-boolean v8, v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    invoke-static {v0, v1, v4, v7, v8}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->record(Landroid/view/KeyEvent;Ljava/lang/String;IIZ)V

    .line 284
    monitor-exit v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 285
    if-nez v4, :cond_4

    .line 286
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 287
    const-string v9, "JMGO_CompactPicker"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "INPUT_TIMING_PICKER_RX route="

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " code="

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v10, " deliveryMs="

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 288
    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getEventTime()J

    move-result-wide v10

    sub-long/2addr v7, v10

    invoke-virtual {v1, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " threadMain="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 289
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v7

    if-ne v1, v7, :cond_3

    move v2, v5

    :cond_3
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 291
    :cond_4
    if-eqz v4, :cond_5

    return v5

    .line 292
    :cond_5
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_6

    invoke-direct {v3, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->handleRemoteKey(I)V

    goto :goto_0

    .line 293
    :cond_6
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda6;

    invoke-direct {v1, v3, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 297
    :goto_0
    return v5

    .line 284
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 270
    :cond_7
    :goto_1
    invoke-virtual/range {p0 .. p0}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    if-ne v0, v4, :cond_8

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->recentlyClosedByBack()Z

    move-result v0

    if-eqz v0, :cond_8

    move v2, v5

    :cond_8
    return v2
.end method

.method private openDashboardFolder(Ljava/lang/String;)V
    .locals 3

    .line 502
    const-string v0, "__folder.root__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    goto :goto_0

    .line 503
    :cond_0
    const-string v0, "__folder.up__"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    goto :goto_0

    .line 504
    :cond_1
    const-string v0, "__folder.sub:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    goto :goto_0

    .line 505
    :cond_2
    const-string v0, "__folder.group:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 506
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    .line 507
    iput-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    .line 509
    :cond_3
    :goto_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->redrawDashboardActions()V

    .line 510
    return-void
.end method

.method private openDiagnostics()V
    .locals 3

    .line 245
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    if-eqz v0, :cond_0

    return-void

    .line 246
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    .line 247
    const-string v0, "DIAGNOSTICS_OPEN"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 249
    :try_start_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    new-instance v1, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;)V

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->show(Landroid/content/Context;Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 256
    goto :goto_0

    .line 253
    :catch_0
    move-exception v0

    .line 254
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    .line 255
    const-string v1, "JMGO_CompactPicker"

    const-string v2, "Diagnostics screen unavailable"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 257
    :goto_0
    return-void
.end method

.method private paintTile(IZ)V
    .locals 3

    .line 898
    if-ltz p1, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_1

    .line 899
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 900
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 901
    invoke-static {v2, p2, v0}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 900
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 902
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    if-eqz p2, :cond_1

    const/4 p2, -0x1

    goto :goto_0

    :cond_1
    if-eqz v0, :cond_2

    const p2, -0x330b24

    goto :goto_0

    :cond_2
    const p2, -0xe0e12

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 903
    return-void

    .line 898
    :cond_3
    :goto_1
    return-void
.end method

.method private static recentlyClosedByBack()Z
    .locals 3

    .line 50
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->BACK_CLOSE_GATE:Lcom/jmgo/setting/recovery/PickerBackCloseGate;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/jmgo/setting/recovery/PickerBackCloseGate;->recent(J)Z

    move-result v0

    return v0
.end method

.method private redrawDashboardActions()V
    .locals 2

    .line 493
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-nez v0, :cond_0

    return-void

    .line 494
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 495
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 496
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    .line 497
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showActions()V

    .line 498
    invoke-direct {p0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    .line 499
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DASH_CATALOG_NAV section="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " subsection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "JMGO_CompactPicker"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 500
    return-void
.end method

.method private refreshFocusDecor()V
    .locals 8

    .line 906
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 907
    :goto_0
    move v3, v1

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_7

    .line 908
    if-nez v3, :cond_1

    iget-object v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->actionsTab:Landroid/widget/TextView;

    goto :goto_2

    :cond_1
    iget-object v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    .line 909
    :goto_2
    iget-boolean v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    if-ne v3, v2, :cond_2

    move v6, v2

    goto :goto_3

    :cond_2
    move v6, v1

    :goto_3
    if-ne v5, v6, :cond_3

    move v5, v2

    goto :goto_4

    :cond_3
    move v5, v1

    .line 910
    :goto_4
    if-eqz v0, :cond_4

    iget v6, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    if-ne v6, v3, :cond_4

    move v6, v2

    goto :goto_5

    :cond_4
    move v6, v1

    .line 911
    :goto_5
    iget-object v7, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 912
    invoke-static {v7, v6, v5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayTab(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    .line 911
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 913
    if-eqz v6, :cond_5

    const/4 v5, -0x1

    goto :goto_6

    :cond_5
    if-eqz v5, :cond_6

    const v5, -0xe0e12

    goto :goto_6

    :cond_6
    const v5, -0x403733

    :goto_6
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 907
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 915
    :cond_7
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    if-ltz v0, :cond_8

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    iget v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-eq v0, v3, :cond_8

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintTile(IZ)V

    .line 916
    :cond_8
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-ltz v0, :cond_9

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    invoke-direct {p0, v0, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintTile(IZ)V

    .line 917
    :cond_9
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    .line 918
    return-void
.end method

.method private renderApps(Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;",
            ">;)V"
        }
    .end annotation

    .line 817
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 818
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 819
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    const/4 v1, -0x1

    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    .line 820
    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    .line 821
    nop

    .line 822
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v3, v0

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;

    .line 823
    iget-boolean v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v5, :cond_1

    iget-object v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    iget-object v4, v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->id:Ljava/lang/String;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 824
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s575:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 825
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v2

    .line 826
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;

    iget-object v5, v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->id:Ljava/lang/String;

    iget-object v6, v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->name:Ljava/lang/String;

    iget-object v4, v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->icon:Landroid/graphics/drawable/Drawable;

    invoke-direct {p0, v2, v5, v6, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 827
    :cond_3
    if-nez v3, :cond_4

    .line 828
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v2, 0xc

    const v3, -0x403733

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s576:Ljava/lang/String;

    invoke-static {p1, v4, v2, v3, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 829
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v4, 0x28

    invoke-static {v3, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-direct {v2, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 831
    :cond_4
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusOnReady()V

    .line 832
    return-void
.end method

.method private renderGroupedSoundCatalogue()V
    .locals 18

    .line 549
    move-object/from16 v6, p0

    const-string v0, "audio.ai.voice.quick"

    const-string v1, "audio.ai.voice.advanced"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s577:Ljava/lang/String;

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "audio.ai.dialogue.quick"

    const-string v1, "audio.ai.dialogue.advanced"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s578:Ljava/lang/String;

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s579:Ljava/lang/String;

    const-string v1, "audio.ai.night.quick"

    const/4 v14, 0x0

    filled-new-array {v0, v1, v14}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "audio.ai.presets.quick"

    const-string v1, "audio.ai.presets.advanced"

    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s580:Ljava/lang/String;

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v10

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s581:Ljava/lang/String;

    const-string v1, "audio.ai.eq.advanced"

    filled-new-array {v0, v14, v1}, [Ljava/lang/String;

    move-result-object v11

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s143:Ljava/lang/String;

    const-string v1, "audio.ai.fine.quick"

    filled-new-array {v0, v1, v14}, [Ljava/lang/String;

    move-result-object v12

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s345:Ljava/lang/String;

    const-string v1, "audio.ai.bass.quick"

    filled-new-array {v0, v1, v14}, [Ljava/lang/String;

    move-result-object v13

    filled-new-array/range {v7 .. v13}, [[Ljava/lang/String;

    move-result-object v7

    .line 558
    const/4 v8, 0x0

    move v9, v8

    :goto_0
    const-string v10, "ru"

    const-string v11, "__"

    const-string v12, "__oem."

    const/4 v0, 0x7

    if-ge v9, v0, :cond_a

    aget-object v13, v7, v9

    .line 559
    const/4 v0, 0x1

    aget-object v1, v13, v0

    const/4 v2, 0x2

    aget-object v15, v13, v2

    .line 560
    if-eqz v1, :cond_0

    iget-object v2, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    move/from16 v16, v0

    goto :goto_1

    :cond_0
    move/from16 v16, v8

    .line 561
    :goto_1
    if-eqz v15, :cond_1

    iget-object v2, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    move/from16 v17, v0

    goto :goto_2

    :cond_1
    move/from16 v17, v8

    .line 562
    :goto_2
    if-nez v16, :cond_2

    if-nez v17, :cond_2

    goto/16 :goto_8

    .line 563
    :cond_2
    aget-object v0, v13, v8

    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 566
    if-eqz v16, :cond_3

    if-eqz v17, :cond_3

    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    goto :goto_3

    :cond_3
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->describedList()Landroid/widget/GridLayout;

    move-result-object v0

    :goto_3
    move-object v10, v0

    .line 567
    if-eqz v16, :cond_6

    .line 568
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 569
    if-eqz v17, :cond_4

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s582:Ljava/lang/String;

    goto :goto_4

    :cond_4
    aget-object v0, v13, v8

    :goto_4
    move-object v3, v0

    .line 571
    if-eqz v17, :cond_5

    move-object v5, v14

    goto :goto_5

    :cond_5
    invoke-static {v1}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 568
    :goto_5
    const v4, 0x1080024

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 573
    :cond_6
    if-eqz v17, :cond_9

    .line 574
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 575
    if-eqz v16, :cond_7

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s583:Ljava/lang/String;

    goto :goto_6

    :cond_7
    aget-object v0, v13, v8

    :goto_6
    move-object v3, v0

    .line 577
    if-eqz v16, :cond_8

    move-object v5, v14

    goto :goto_7

    :cond_8
    invoke-static {v15}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    .line 574
    :goto_7
    const v4, 0x1080049

    move-object/from16 v0, p0

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 558
    :cond_9
    :goto_8
    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_0

    .line 582
    :cond_a
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->approved()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_b
    :goto_9
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    .line 583
    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s329:Ljava/lang/String;

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    goto :goto_9

    .line 584
    :cond_c
    iget-object v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    const-string v2, "audio.ai."

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_9

    .line 585
    :cond_d
    const-string v1, "audio.bass"

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    const-string v1, "audio.mode"

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    goto :goto_9

    .line 586
    :cond_e
    const-string v1, "audio.output"

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    iget-object v1, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 587
    invoke-static {v1}, Lcom/jmgo/setting/recovery/SoundOutputVisibility;->hasAlternative(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_f

    goto :goto_9

    .line 588
    :cond_f
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 589
    iget-object v1, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    invoke-interface {v1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_9

    .line 590
    :cond_10
    iget-object v1, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->name:Ljava/lang/String;

    new-instance v3, Ljava/util/Locale;

    invoke-direct {v3, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v6, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 591
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v1

    .line 592
    iget-object v3, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->name:Ljava/lang/String;

    iget-object v0, v0, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    .line 594
    invoke-static {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 592
    const v4, 0x1080042

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 595
    goto/16 :goto_9

    .line 596
    :cond_11
    return-void
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZLcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z
    .locals 7

    .line 187
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move-object v3, p3

    move v4, p4

    move-object v6, p5

    invoke-static/range {v0 .. v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->show(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZZLcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z

    move-result p0

    return p0
.end method

.method public static show(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZZLcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z
    .locals 16

    .line 191
    move-object/from16 v0, p0

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->swallowReentrantOpen()Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v1, :cond_0

    return v13

    .line 192
    :cond_0
    const/4 v14, 0x0

    if-eqz v0, :cond_3

    invoke-static/range {p0 .. p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 194
    :cond_1
    :try_start_0
    new-instance v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v12, p6

    invoke-direct/range {v1 .. v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;-><init>(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZZZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)V

    .line 196
    iget-object v1, v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 197
    if-nez v1, :cond_2

    return v14

    .line 198
    :cond_2
    const/16 v2, 0x7f6

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 199
    const v2, 0x20008

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 200
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 201
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 202
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const v3, 0x3f19999a    # 0.6f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 203
    iget-object v2, v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    .line 204
    sput-object v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    .line 205
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 206
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x28

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    const/16 v4, 0x302

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 207
    const/16 v4, 0x14

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    const/16 v4, 0x1b5

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 206
    invoke-virtual {v1, v3, v0}, Landroid/view/Window;->setLayout(II)V

    .line 208
    move/from16 v0, p4

    invoke-direct {v15, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->switchTo(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 209
    return v13

    .line 210
    :catchall_0
    move-exception v0

    const-string v1, "JMGO_CompactPicker"

    const-string v2, "Picker failed, OEM fallback"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v14

    .line 192
    :cond_3
    :goto_0
    return v14
.end method

.method private showActions()V
    .locals 25

    .line 656
    move-object/from16 v6, p0

    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v0, :cond_0

    .line 657
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showApprovedDashboard()V

    .line 658
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusOnReady()V

    .line 659
    return-void

    .line 661
    :cond_0
    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    const/4 v7, 0x3

    const v1, 0x1080049

    const/4 v2, 0x2

    const/4 v8, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_7

    .line 662
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s584:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 663
    new-instance v0, Landroid/widget/GridLayout;

    iget-object v4, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 664
    iget-object v4, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    iget v5, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v0, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 665
    iget-object v4, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 666
    const-string v4, "__dash.reset.0"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s573:Ljava/lang/String;

    const v9, 0x108004c

    invoke-direct {v6, v0, v4, v5, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 668
    const-string v4, "__dash.reset.1"

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s574:Ljava/lang/String;

    invoke-direct {v6, v0, v4, v5, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 670
    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->includeMetrics:Z

    if-eqz v0, :cond_3

    .line 671
    nop

    .line 672
    move v0, v8

    move v4, v0

    :goto_0
    const-string v5, "__dash.metric."

    const/4 v9, 0x6

    if-ge v0, v9, :cond_2

    iget-object v9, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v9, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    add-int/lit8 v4, v4, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 673
    :cond_2
    if-lez v4, :cond_3

    .line 674
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s585:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 675
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 676
    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s39:Ljava/lang/String;

    sget-object v15, Lcom/jmgo/setting/plus/Tr;->s586:Ljava/lang/String;

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s587:Ljava/lang/String;

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s588:Ljava/lang/String;

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s86:Ljava/lang/String;

    sget-object v13, Lcom/jmgo/setting/plus/Tr;->s44:Ljava/lang/String;

    filled-new-array/range {v10 .. v15}, [Ljava/lang/String;

    move-result-object v4

    .line 678
    move v10, v8

    :goto_1
    if-ge v10, v9, :cond_3

    .line 679
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aget-object v12, v4, v10

    const v13, 0x1080041

    invoke-direct {v6, v0, v11, v12, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 678
    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    .line 683
    :cond_3
    nop

    .line 684
    move v0, v3

    move v4, v8

    :goto_2
    const-string v5, "__dash.stock."

    const/16 v9, 0x8

    if-gt v0, v9, :cond_5

    iget-object v9, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v9, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    add-int/lit8 v4, v4, 0x1

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    .line 685
    :cond_5
    if-lez v4, :cond_7

    .line 686
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s589:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 687
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 688
    sget-object v16, Lcom/jmgo/setting/plus/Tr;->s45:Ljava/lang/String;

    sget-object v17, Lcom/jmgo/setting/plus/Tr;->s46:Ljava/lang/String;

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s47:Ljava/lang/String;

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s48:Ljava/lang/String;

    sget-object v12, Lcom/jmgo/setting/plus/Tr;->s49:Ljava/lang/String;

    const-string v13, "JMGO Temp"

    sget-object v14, Lcom/jmgo/setting/plus/Tr;->s50:Ljava/lang/String;

    sget-object v15, Lcom/jmgo/setting/plus/Tr;->s51:Ljava/lang/String;

    filled-new-array/range {v10 .. v17}, [Ljava/lang/String;

    move-result-object v4

    .line 690
    move v10, v8

    :goto_3
    if-ge v10, v9, :cond_7

    .line 691
    if-ne v10, v7, :cond_6

    goto :goto_4

    .line 692
    :cond_6
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    add-int/lit8 v12, v10, 0x1

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    aget-object v12, v4, v10

    invoke-direct {v6, v0, v11, v12, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 690
    :goto_4
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 697
    :cond_7
    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    const-string v10, "ru"

    const-string v11, "__"

    const-string v12, "__oem."

    const v13, 0x1080042

    const/4 v14, 0x0

    if-eqz v0, :cond_c

    .line 699
    nop

    .line 700
    nop

    .line 701
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->catalogue()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move-object v4, v14

    move-object v5, v4

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    .line 702
    iget-object v9, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v2, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v2, 0x2

    const/4 v7, 0x3

    goto :goto_5

    .line 703
    :cond_8
    iget-object v2, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    .line 704
    iget-object v2, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    new-instance v4, Ljava/util/Locale;

    invoke-direct {v4, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 705
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v5

    .line 706
    iget-object v4, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->category:Ljava/lang/String;

    .line 708
    :cond_9
    iget-object v2, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    .line 709
    iget-object v7, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    array-length v7, v7

    if-le v7, v3, :cond_a

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->path:[Ljava/lang/String;

    aget-object v7, v7, v8

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v7, " \u00b7 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v7, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->name:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 710
    :cond_a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v9, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->id:Ljava/lang/String;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 711
    iget-boolean v9, v15, Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;->toggle:Z

    if-eqz v9, :cond_b

    const v9, 0x108006b

    goto :goto_6

    .line 712
    :cond_b
    move v9, v13

    .line 710
    :goto_6
    invoke-direct {v6, v5, v7, v2, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 713
    const/4 v2, 0x2

    const/4 v7, 0x3

    goto/16 :goto_5

    .line 715
    :cond_c
    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->settingsKey:Z

    if-eqz v0, :cond_d

    .line 716
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s590:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 717
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 718
    const-string v2, "__quick.settings_compact__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s62:Ljava/lang/String;

    invoke-direct {v6, v0, v2, v4, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 720
    const-string v2, "__quick.settings_full__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s61:Ljava/lang/String;

    invoke-direct {v6, v0, v2, v4, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 723
    :cond_d
    iget-boolean v0, v6, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-nez v0, :cond_19

    .line 725
    const-string v0, "__quick.sound_voice_cycle__"

    const-string v2, "__quick.sound_voice_advanced__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s577:Ljava/lang/String;

    filled-new-array {v4, v0, v2}, [Ljava/lang/String;

    move-result-object v18

    const-string v0, "__quick.sound_dialogue_cycle__"

    const-string v2, "__quick.sound_dialogue_advanced__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s578:Ljava/lang/String;

    filled-new-array {v4, v0, v2}, [Ljava/lang/String;

    move-result-object v19

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s579:Ljava/lang/String;

    const-string v2, "__quick.sound_night_toggle__"

    filled-new-array {v0, v2, v14}, [Ljava/lang/String;

    move-result-object v20

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s581:Ljava/lang/String;

    const-string v2, "__quick.sound_eq_advanced__"

    filled-new-array {v0, v14, v2}, [Ljava/lang/String;

    move-result-object v21

    const-string v0, "__quick.sound_presets_cycle__"

    const-string v2, "__quick.sound_presets_advanced__"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s591:Ljava/lang/String;

    filled-new-array {v4, v0, v2}, [Ljava/lang/String;

    move-result-object v22

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s143:Ljava/lang/String;

    const-string v2, "__quick.sound_fine_toggle__"

    filled-new-array {v0, v2, v14}, [Ljava/lang/String;

    move-result-object v23

    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s345:Ljava/lang/String;

    const-string v2, "__quick.sound_bass_toggle__"

    filled-new-array {v0, v2, v14}, [Ljava/lang/String;

    move-result-object v24

    filled-new-array/range {v18 .. v24}, [[Ljava/lang/String;

    move-result-object v0

    .line 734
    move v2, v8

    :goto_7
    const/4 v4, 0x7

    if-ge v2, v4, :cond_12

    aget-object v4, v0, v2

    .line 735
    aget-object v5, v4, v8

    new-instance v7, Ljava/util/Locale;

    invoke-direct {v7, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v6, v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 736
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v5

    .line 737
    aget-object v7, v4, v3

    if-eqz v7, :cond_f

    aget-object v7, v4, v3

    .line 738
    const/4 v9, 0x2

    aget-object v15, v4, v9

    if-nez v15, :cond_e

    aget-object v9, v4, v8

    goto :goto_8

    :cond_e
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s582:Ljava/lang/String;

    .line 737
    :goto_8
    const v15, 0x1080024

    invoke-direct {v6, v5, v7, v9, v15}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 740
    :cond_f
    const/4 v7, 0x2

    aget-object v9, v4, v7

    if-eqz v9, :cond_11

    aget-object v9, v4, v7

    .line 741
    aget-object v15, v4, v3

    if-nez v15, :cond_10

    aget-object v4, v4, v8

    goto :goto_9

    :cond_10
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s583:Ljava/lang/String;

    .line 740
    :goto_9
    invoke-direct {v6, v5, v9, v4, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 734
    :cond_11
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 744
    :cond_12
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s592:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 745
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v7

    .line 746
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s37:Ljava/lang/String;

    const v1, 0x1080039

    const-string v2, "__quick.airmouse__"

    invoke-direct {v6, v7, v2, v0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 748
    const v4, 0x108004a

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s593:Ljava/lang/String;

    const-string v2, "__quick.open_recents__"

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s7:Ljava/lang/String;

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 751
    const v4, 0x1080052

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s594:Ljava/lang/String;

    const-string v2, "__quick.phone_transfer__"

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s60:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 754
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    :goto_a
    const/4 v1, 0x3

    if-ge v8, v1, :cond_13

    invoke-direct {v6, v0, v8}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->action(Landroid/widget/GridLayout;I)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_a

    .line 755
    :cond_13
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s595:Ljava/lang/String;

    invoke-direct {v6, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 756
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 757
    move v7, v1

    :goto_b
    const/16 v1, 0x9

    if-ge v7, v1, :cond_14

    invoke-direct {v6, v0, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->action(Landroid/widget/GridLayout;I)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_b

    .line 761
    :cond_14
    nop

    .line 762
    nop

    .line 763
    invoke-static {}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->approved()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const-string v0, ""

    :goto_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;

    .line 764
    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    const-string v3, "quick."

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_c

    .line 765
    :cond_15
    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-static {v2}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->get(Ljava/lang/String;)Lcom/jmgo/setting/recovery/OEMExpandedBridge$Leaf;

    move-result-object v2

    if-nez v2, :cond_16

    goto :goto_c

    .line 766
    :cond_16
    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_17

    .line 767
    iget-object v0, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->group:Ljava/lang/String;

    .line 768
    new-instance v2, Ljava/util/Locale;

    invoke-direct {v2, v10}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 769
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->describedList()Landroid/widget/GridLayout;

    move-result-object v2

    move-object v8, v0

    move-object v14, v2

    goto :goto_d

    .line 766
    :cond_17
    move-object v8, v0

    .line 771
    :goto_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->name:Ljava/lang/String;

    .line 772
    const-string v0, "toggle"

    iget-object v4, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->kind:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const v4, 0x108006b

    goto :goto_e

    .line 773
    :cond_18
    move v4, v13

    :goto_e
    iget-object v0, v1, Lcom/jmgo/setting/recovery/OEMExpandedBridge$CatalogEntry;->id:Ljava/lang/String;

    .line 774
    invoke-static {v0}, Lcom/jmgo/setting/recovery/OEMExpandedBridge;->describe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 771
    move-object/from16 v0, p0

    move-object v1, v14

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 775
    move-object v0, v8

    goto :goto_c

    .line 777
    :cond_19
    invoke-direct/range {p0 .. p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusOnReady()V

    .line 778
    return-void
.end method

.method private showApprovedDashboard()V
    .locals 12

    .line 599
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0x108004c

    if-nez v0, :cond_a

    .line 600
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s584:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 601
    new-instance v0, Landroid/widget/GridLayout;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 602
    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    iget v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 603
    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    iget-boolean v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->unifiedDashboard:Z

    const-string v4, "__dash.reset.0"

    if-eqz v3, :cond_4

    .line 605
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s596:Ljava/lang/String;

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 607
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    const-string v3, "__dash.history__"

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 608
    sget-object v2, Lcom/jmgo/setting/plus/Tr;->s597:Ljava/lang/String;

    const v4, 0x108004a

    invoke-direct {p0, v0, v3, v2, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 610
    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s598:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 611
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 612
    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s45:Ljava/lang/String;

    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s46:Ljava/lang/String;

    const-string v2, ""

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s47:Ljava/lang/String;

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s48:Ljava/lang/String;

    sget-object v5, Lcom/jmgo/setting/plus/Tr;->s49:Ljava/lang/String;

    const-string v6, "MEMC"

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s50:Ljava/lang/String;

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s51:Ljava/lang/String;

    filled-new-array/range {v2 .. v10}, [Ljava/lang/String;

    move-result-object v2

    .line 614
    const/4 v3, 0x1

    :goto_0
    const/16 v4, 0x8

    if-gt v3, v4, :cond_3

    .line 615
    const/4 v4, 0x4

    if-ne v3, v4, :cond_1

    goto :goto_1

    .line 616
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "__dash.stock."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "__"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 618
    iget-object v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    .line 619
    aget-object v5, v2, v3

    const v6, 0x1080049

    invoke-direct {p0, v0, v4, v5, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 614
    :cond_2
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 621
    :cond_3
    goto :goto_2

    .line 622
    :cond_4
    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s573:Ljava/lang/String;

    invoke-direct {p0, v0, v4, v3, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 624
    const-string v3, "__dash.reset.1"

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s574:Ljava/lang/String;

    invoke-direct {p0, v0, v3, v4, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 627
    :goto_2
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->includeMetrics:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_7

    .line 628
    nop

    .line 629
    move v0, v2

    move v3, v0

    :goto_3
    const-string v4, "__dash.metric."

    const/4 v5, 0x6

    if-ge v0, v5, :cond_6

    iget-object v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    add-int/lit8 v3, v3, 0x1

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 630
    :cond_6
    if-lez v3, :cond_7

    .line 631
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s585:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 632
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 633
    sget-object v10, Lcom/jmgo/setting/plus/Tr;->s39:Ljava/lang/String;

    sget-object v11, Lcom/jmgo/setting/plus/Tr;->s40:Ljava/lang/String;

    sget-object v6, Lcom/jmgo/setting/plus/Tr;->s41:Ljava/lang/String;

    sget-object v7, Lcom/jmgo/setting/plus/Tr;->s42:Ljava/lang/String;

    sget-object v8, Lcom/jmgo/setting/plus/Tr;->s43:Ljava/lang/String;

    sget-object v9, Lcom/jmgo/setting/plus/Tr;->s44:Ljava/lang/String;

    filled-new-array/range {v6 .. v11}, [Ljava/lang/String;

    move-result-object v3

    .line 635
    move v6, v2

    :goto_4
    if-ge v6, v5, :cond_7

    .line 636
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aget-object v8, v3, v6

    const v9, 0x1080041

    invoke-direct {p0, v0, v7, v8, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 635
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 640
    :cond_7
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s599:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 641
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 642
    sget-object v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->OWNER_GROUPS:[Ljava/lang/String;

    array-length v4, v3

    :goto_5
    if-ge v2, v4, :cond_9

    aget-object v5, v3, v2

    .line 643
    invoke-direct {p0, v5, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->hasAvailable(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 644
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "__folder.group:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u203a"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, 0x1080045

    invoke-direct {p0, v0, v6, v5, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 642
    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 646
    :cond_9
    return-void

    .line 648
    :cond_a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/jmgo/setting/plus/Tr;->s600:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    new-instance v4, Ljava/util/Locale;

    const-string v5, "ru"

    invoke-direct {v4, v5}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 649
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->grid()Landroid/widget/GridLayout;

    move-result-object v0

    .line 650
    iget-object v3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    if-eqz v3, :cond_b

    const-string v3, "__folder.up__"

    goto :goto_6

    :cond_b
    const-string v3, "__folder.root__"

    :goto_6
    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s601:Ljava/lang/String;

    invoke-direct {p0, v0, v3, v4, v2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->customAction(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;I)V

    .line 653
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->approvedLeafs(Ljava/lang/String;Ljava/lang/String;)V

    .line 654
    return-void
.end method

.method private showApps()V
    .locals 6

    .line 780
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->cachedApps:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->cachedApps:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->renderApps(Ljava/util/List;)V

    return-void

    .line 781
    :cond_0
    sget-object v0, Lcom/jmgo/setting/plus/Tr;->s602:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->heading(Ljava/lang/String;)V

    .line 782
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->appsTab:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->requestFocus()Z

    .line 783
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const v2, -0x403733

    const/4 v3, 0x0

    sget-object v4, Lcom/jmgo/setting/plus/Tr;->s603:Ljava/lang/String;

    const/16 v5, 0xc

    invoke-static {v1, v4, v5, v2, v3}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 784
    iget-object v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v5, 0x2a

    invoke-static {v4, v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-direct {v3, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    .line 786
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda12;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;I)V

    const-string v0, "jmgo-picker-apps"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 814
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 815
    return-void
.end method

.method public static showDashboard(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)Z
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZZ",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;",
            "Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;",
            ")Z"
        }
    .end annotation

    .line 216
    move-object/from16 v0, p0

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->swallowReentrantOpen()Z

    move-result v1

    const/4 v13, 0x1

    if-eqz v1, :cond_0

    return v13

    .line 217
    :cond_0
    const/4 v14, 0x0

    if-eqz v0, :cond_3

    invoke-static/range {p0 .. p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_0

    .line 219
    :cond_1
    :try_start_0
    new-instance v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    const/4 v7, 0x1

    const/4 v8, 0x1

    const/4 v4, 0x0

    move-object v1, v15

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move-object/from16 v5, p2

    move/from16 v6, p3

    move/from16 v9, p4

    move-object/from16 v10, p5

    move-object/from16 v11, p6

    move-object/from16 v12, p7

    invoke-direct/range {v1 .. v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;-><init>(Landroid/content/Context;Ljava/lang/String;ZLjava/lang/String;ZZZZLjava/util/Set;Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;)V

    .line 221
    iget-object v1, v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 222
    if-nez v1, :cond_2

    return v14

    .line 223
    :cond_2
    const/16 v2, 0x7f6

    invoke-virtual {v1, v2}, Landroid/view/Window;->setType(I)V

    .line 224
    const v2, 0x20008

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 226
    new-instance v2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v2, v14}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 227
    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 228
    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    const v3, 0x3f19999a    # 0.6f

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 229
    iget-object v2, v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    sput-object v15, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    .line 230
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 231
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    const/16 v4, 0x28

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v3, v4

    const/16 v4, 0x302

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 232
    const/16 v4, 0x14

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    sub-int/2addr v2, v4

    const/16 v4, 0x1b5

    invoke-static {v0, v4}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 231
    invoke-virtual {v1, v3, v0}, Landroid/view/Window;->setLayout(II)V

    .line 233
    move/from16 v0, p3

    invoke-direct {v15, v0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->switchTo(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    return v13

    .line 235
    :catchall_0
    move-exception v0

    const-string v1, "JMGO_CompactPicker"

    const-string v2, "Dashboard picker failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v14

    .line 217
    :cond_3
    :goto_0
    return v14
.end method

.method private static swallowReentrantOpen()Z
    .locals 1

    .line 53
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->recentlyClosedByBack()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 54
    :cond_0
    const-string v0, "BACK_REOPEN_SUPPRESSED"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 55
    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->cancelCompactPicker()V

    .line 56
    const/4 v0, 0x1

    return v0
.end method

.method private switchTo(Z)V
    .locals 2

    .line 332
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v0, :cond_0

    if-nez p1, :cond_0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSection:Ljava/lang/String;

    iput-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardSubsection:Ljava/lang/String;

    .line 333
    :cond_0
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->clearResetConfirmation()V

    .line 334
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    .line 335
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->scroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 336
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 337
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    .line 338
    const/4 v0, -0x1

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    iput v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->paintedTile:I

    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    .line 339
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->refreshFocusDecor()V

    .line 340
    if-eqz p1, :cond_1

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showApps()V

    goto :goto_0

    :cond_1
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showActions()V

    .line 341
    :goto_0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTab(I)V

    .line 342
    :cond_2
    return-void
.end method

.method private tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V
    .locals 6

    .line 366
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V

    .line 367
    return-void
.end method

.method private tile(Landroid/widget/GridLayout;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;Ljava/lang/String;)V
    .locals 16

    .line 369
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    iget-boolean v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v5, :cond_0

    iget-object v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->usedDashboard:Ljava/util/Set;

    invoke-interface {v5, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-void

    .line 370
    :cond_0
    iget-object v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selected:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    iget-boolean v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    if-eqz v5, :cond_1

    iget-boolean v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->assignedApp:Z

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_1
    iget-boolean v5, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->assignedApp:Z

    if-nez v5, :cond_2

    :goto_0
    move v5, v6

    goto :goto_1

    :cond_2
    move v5, v7

    .line 371
    :goto_1
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 372
    const/16 v9, 0x10

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v10, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v11, 0xa

    invoke-static {v10, v11}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v10

    iget-object v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 v13, 0x7

    invoke-static {v12, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v12

    invoke-virtual {v8, v10, v7, v12, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 374
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 375
    iget-object v10, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v10, v7, v5}, Lcom/jmgo/setting/recovery/GlassDashboardTheme;->overlayRow(Landroid/content/Context;ZZ)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 376
    if-eqz v3, :cond_3

    .line 377
    new-instance v10, Landroid/widget/ImageView;

    iget-object v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v10, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 378
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v10, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 379
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v13, 0x16

    invoke-static {v12, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v12

    iget-object v14, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v14, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v13

    invoke-direct {v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 380
    iget-object v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v13, 0x8

    invoke-static {v12, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v12

    iput v12, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v8, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 385
    :cond_3
    iget-boolean v3, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->unifiedDashboard:Z

    if-eqz v3, :cond_4

    const-string v3, "__dash.history__"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 386
    const-string v3, "4\u00d71"

    goto :goto_2

    :cond_4
    iget-boolean v3, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->unifiedDashboard:Z

    if-eqz v3, :cond_5

    const-string v3, "__dash.metric."

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "2\u00d71"

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    .line 387
    :goto_2
    iget-object v10, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    if-eqz v5, :cond_6

    const v12, -0x330b24

    goto :goto_3

    :cond_6
    const v12, -0xe0e12

    :goto_3
    const/16 v13, 0xc

    move-object/from16 v14, p3

    invoke-static {v10, v14, v13, v12, v5}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 388
    invoke-virtual {v10}, Landroid/widget/TextView;->setSingleLine()V

    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 389
    iget-boolean v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz v12, :cond_7

    const-string v12, "__dash.reset."

    invoke-virtual {v2, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    .line 390
    iget-object v13, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->presetNames:[Landroid/widget/TextView;

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    invoke-virtual {v2, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v12

    aput-object v10, v13, v12

    .line 392
    :cond_7
    iget-boolean v12, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    const/4 v13, 0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x1

    if-eqz v12, :cond_8

    if-eqz v4, :cond_8

    .line 393
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-direct {v12, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 394
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 395
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 396
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 397
    const/16 v6, 0x17

    invoke-static {v11, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v9, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 396
    invoke-virtual {v12, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 398
    iget-object v6, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v9, 0xb

    const v11, -0x403733

    invoke-static {v6, v4, v9, v11, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 399
    invoke-virtual {v6, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 400
    const/16 v9, 0x30

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 401
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 402
    const/16 v13, 0x22

    invoke-static {v11, v13}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-direct {v9, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 401
    invoke-virtual {v12, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 403
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 404
    goto :goto_4

    :cond_8
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 405
    :goto_4
    const/4 v6, 0x3

    if-eqz v3, :cond_9

    .line 406
    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const v9, -0x2a1421

    const/16 v11, 0xa

    const/4 v12, 0x1

    invoke-static {v7, v3, v11, v9, v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 407
    const/16 v7, 0x11

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 408
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 409
    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const v9, -0xbab2af

    const v11, -0x9a8c87

    invoke-static {v7, v9, v11, v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->bg(Landroid/content/Context;III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 410
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 411
    const/16 v11, 0x20

    invoke-static {v9, v11}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v9

    iget-object v11, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v12, 0x15

    invoke-static {v11, v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v11

    invoke-direct {v7, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 412
    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v9, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 413
    invoke-virtual {v8, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    :cond_9
    if-eqz v5, :cond_a

    .line 416
    iget-object v3, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v7, 0xd

    const v9, -0xab237e

    const-string v11, "\u2713"

    const/4 v12, 0x1

    invoke-static {v3, v11, v7, v9, v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 417
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v11, 0xe

    invoke-static {v9, v11}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v9

    invoke-direct {v7, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 419
    :cond_a
    new-instance v3, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0, v2, v10}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda9;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;Ljava/lang/String;Landroid/widget/TextView;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 447
    new-instance v2, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v2}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    .line 448
    invoke-virtual/range {p1 .. p1}, Landroid/widget/GridLayout;->getColumnCount()I

    move-result v3

    .line 449
    if-eqz v4, :cond_b

    const/4 v4, 0x1

    if-ne v3, v4, :cond_b

    .line 450
    iget-object v4, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v9, 0x28

    invoke-static {v7, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v7

    sub-int/2addr v4, v7

    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    .line 451
    const/16 v9, 0x302

    invoke-static {v7, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v7

    .line 450
    invoke-static {v4, v7}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 452
    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v9, 0xf0

    invoke-static {v7, v9}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v7

    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v11, 0x4c

    invoke-static {v9, v11}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v9

    sub-int/2addr v4, v9

    invoke-static {v7, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v2, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 453
    iget-object v4, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v7, 0x44

    invoke-static {v4, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 454
    goto :goto_6

    .line 455
    :cond_b
    iget-object v4, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/4 v7, 0x2

    if-ne v3, v7, :cond_c

    const/16 v7, 0x14f

    goto :goto_5

    :cond_c
    const/16 v7, 0xde

    :goto_5
    invoke-static {v4, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/GridLayout$LayoutParams;->width:I

    .line 456
    iget-object v4, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    const/16 v7, 0x2b

    invoke-static {v4, v7}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    iput v4, v2, Landroid/widget/GridLayout$LayoutParams;->height:I

    .line 458
    :goto_6
    iget-object v4, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v4, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v4

    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v7, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v7

    iget-object v9, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v9, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v9

    iget-object v11, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-static {v11, v6}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v2, v4, v7, v9, v6}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 459
    invoke-virtual/range {p1 .. p1}, Landroid/widget/GridLayout;->getChildCount()I

    move-result v4

    .line 460
    iget-object v6, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->gridRowStart:Ljava/util/Map;

    invoke-interface {v6, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    div-int v7, v4, v3

    add-int/2addr v6, v7

    .line 461
    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileRows:Ljava/util/List;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-interface {v7, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v7, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileCols:Ljava/util/List;

    rem-int/2addr v4, v3

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v7, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 462
    iget v3, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    const/4 v4, 0x1

    add-int/2addr v6, v4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->nextVisualRow:I

    .line 463
    invoke-virtual {v1, v8, v2}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    iget-object v1, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    .line 465
    iget-object v2, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selectableTiles:Ljava/util/List;

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 466
    iget-object v2, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileNames:Ljava/util/List;

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 467
    iget-object v2, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->tileAssigned:Ljava/util/List;

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 470
    if-eqz v5, :cond_d

    iget-boolean v2, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-nez v2, :cond_d

    iput v1, v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    .line 471
    :cond_d
    return-void
.end method

.method private static tv(Landroid/content/Context;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .locals 1

    .line 119
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p0, p2

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 120
    const/16 p0, 0x10

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 121
    nop

    .line 122
    if-eqz p4, :cond_0

    const-string p1, "sans-serif-medium"

    goto :goto_0

    :cond_0
    const-string p1, "sans-serif"

    .line 121
    :goto_0
    invoke-static {p1, p0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 123
    return-object v0
.end method


# virtual methods
.method synthetic lambda$focusOnReady$12$com-jmgo-setting-recovery-RemoteCompactPicker(II)V
    .locals 1

    .line 847
    sget-object v0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    if-ne v0, p0, :cond_1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusEpoch:I

    if-ne p1, v0, :cond_1

    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-ltz p1, :cond_0

    goto :goto_0

    .line 849
    :cond_0
    invoke-direct {p0, p2}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusTile(I)V

    .line 850
    return-void

    .line 848
    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$new$0$com-jmgo-setting-recovery-RemoteCompactPicker(Landroid/view/View;)V
    .locals 0

    .line 153
    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->switchTo(Z)V

    return-void
.end method

.method synthetic lambda$new$1$com-jmgo-setting-recovery-RemoteCompactPicker(Landroid/view/View;)V
    .locals 0

    .line 154
    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->switchTo(Z)V

    return-void
.end method

.method synthetic lambda$new$2$com-jmgo-setting-recovery-RemoteCompactPicker(ZLandroid/content/DialogInterface;)V
    .locals 0

    .line 170
    iget p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    .line 171
    sget-object p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    if-ne p2, p0, :cond_0

    const/4 p2, 0x0

    sput-object p2, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->active:Lcom/jmgo/setting/recovery/RemoteCompactPicker;

    .line 172
    :cond_0
    if-nez p1, :cond_1

    invoke-static {}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->cancelCompactPicker()V

    .line 173
    :cond_1
    return-void
.end method

.method synthetic lambda$new$4$com-jmgo-setting-recovery-RemoteCompactPicker(Landroid/view/View;Z)V
    .locals 0

    .line 178
    if-eqz p2, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-gez p1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->refreshFocusDecor()V

    .line 179
    :cond_0
    return-void
.end method

.method synthetic lambda$new$5$com-jmgo-setting-recovery-RemoteCompactPicker(Landroid/view/View;Z)V
    .locals 0

    .line 181
    if-eqz p2, :cond_0

    iget p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTile:I

    if-gez p1, :cond_0

    const/4 p1, 0x1

    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->focusedTab:I

    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->refreshFocusDecor()V

    .line 182
    :cond_0
    return-void
.end method

.method synthetic lambda$openDiagnostics$6$com-jmgo-setting-recovery-RemoteCompactPicker()V
    .locals 1

    .line 250
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->diagnosticsOpen:Z

    .line 251
    const-string v0, "DIAGNOSTICS_CLOSED"

    invoke-static {v0}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 252
    return-void
.end method

.method synthetic lambda$showApps$10$com-jmgo-setting-recovery-RemoteCompactPicker(Ljava/util/List;I)V
    .locals 1

    .line 811
    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->cachedApps:Ljava/util/List;

    .line 812
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->showingApps:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->generation:I

    if-ne p2, v0, :cond_0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->renderApps(Ljava/util/List;)V

    .line 813
    :cond_0
    return-void
.end method

.method synthetic lambda$showApps$11$com-jmgo-setting-recovery-RemoteCompactPicker(I)V
    .locals 13

    .line 787
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 789
    :try_start_0
    iget-object v1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 790
    const/16 v2, 0x80

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ApplicationInfo;

    .line 791
    iget-boolean v4, v3, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-eqz v4, :cond_0

    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    if-nez v4, :cond_1

    goto :goto_0

    .line 792
    :cond_1
    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_2

    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    .line 793
    invoke-virtual {v1, v4}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v4

    if-nez v4, :cond_2

    iget-boolean v4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->assignedApp:Z

    if-eqz v4, :cond_0

    iget-object v4, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    iget-object v5, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selected:Ljava/lang/String;

    .line 794
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v4, :cond_2

    goto :goto_0

    .line 795
    :cond_2
    nop

    .line 797
    const-wide/16 v4, 0x0

    :try_start_1
    iget-object v6, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-virtual {v1, v6, v7}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v6

    .line 798
    if-eqz v6, :cond_3

    iget-wide v6, v6, Landroid/content/pm/PackageInfo;->firstInstallTime:J

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 799
    :catch_0
    move-exception v6

    :cond_3
    :goto_1
    move-wide v11, v4

    .line 800
    :try_start_2
    new-instance v4, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;

    iget-object v8, v3, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v1}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v1}, Landroid/content/pm/ApplicationInfo;->loadIcon(Landroid/content/pm/PackageManager;)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    move-object v7, v4

    invoke-direct/range {v7 .. v12}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;J)V

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 801
    goto :goto_0

    .line 802
    :cond_4
    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {v1}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v1

    .line 803
    new-instance v2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda10;

    invoke-direct {v2, v1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda10;-><init>(Ljava/text/Collator;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 809
    goto :goto_2

    :catchall_0
    move-exception v1

    const-string v2, "JMGO_CompactPicker"

    const-string v3, "App enumeration failed"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 810
    :goto_2
    sget-object v1, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->MAIN:Landroid/os/Handler;

    new-instance v2, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$$ExternalSyntheticLambda11;-><init>(Lcom/jmgo/setting/recovery/RemoteCompactPicker;Ljava/util/List;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 814
    return-void
.end method

.method synthetic lambda$tile$8$com-jmgo-setting-recovery-RemoteCompactPicker(Ljava/lang/String;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 420
    const-string p3, "__diagnostics.input__"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_0

    .line 421
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->openDiagnostics()V

    .line 422
    return-void

    .line 424
    :cond_0
    iget-boolean p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz p3, :cond_1

    const-string p3, "__folder."

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_1

    .line 425
    invoke-direct {p0, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->openDashboardFolder(Ljava/lang/String;)V

    .line 426
    return-void

    .line 428
    :cond_1
    iget-boolean p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dashboardMode:Z

    if-eqz p3, :cond_3

    const-string p3, "__dash.reset."

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->resetBlock:Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;

    if-eqz v0, :cond_3

    .line 429
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p3

    invoke-virtual {p1, p3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 430
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 431
    iget p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingReset:I

    if-ne p3, p1, :cond_2

    iget-wide v2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingResetUntil:J

    cmp-long p3, v0, v2

    if-gtz p3, :cond_2

    .line 432
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->clearResetConfirmation()V

    .line 433
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->resetBlock:Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;

    invoke-interface {p2, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$ResetBlock;->reset(I)V

    .line 434
    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    goto :goto_0

    .line 436
    :cond_2
    invoke-direct {p0}, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->clearResetConfirmation()V

    .line 437
    iput p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingReset:I

    const-wide/16 v2, 0x1964

    add-long/2addr v0, v2

    iput-wide v0, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->pendingResetUntil:J

    .line 438
    sget-object p3, Lcom/jmgo/setting/plus/Tr;->s604:Ljava/lang/String;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "RESET_ARMED block="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "JMGO_CompactPicker"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 441
    :goto_0
    goto :goto_1

    .line 442
    :cond_3
    iget-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->selection:Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;

    invoke-interface {p2, p1}, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;->select(Ljava/lang/String;)Z

    move-result p2

    .line 443
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SELECT id="

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, " callback="

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/jmgo/setting/recovery/RemoteInputDiagnostics;->note(Ljava/lang/String;)V

    .line 444
    if-eqz p2, :cond_4

    iget-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker;->dialog:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 446
    :cond_4
    :goto_1
    return-void
.end method
