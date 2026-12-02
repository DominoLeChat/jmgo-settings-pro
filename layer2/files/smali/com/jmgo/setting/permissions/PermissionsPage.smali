.class public final Lcom/jmgo/setting/permissions/PermissionsPage;
.super Lcom/jmgo/setting/module/ModuleView;
.source "PermissionsPage.java"


# instance fields
.field private active:Z

.field private apply:Lcom/jmgo/setting/widget/ConfigItem;

.field private busy:Z

.field private destroyed:Z

.field private generation:I

.field private initialized:Z

.field private final label:Ljava/lang/String;

.field private final pkg:Ljava/lang/String;

.field private populated:Z

.field private final rows:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/jmgo/setting/widget/ConfigItem;",
            ">;"
        }
    .end annotation
.end field

.field private final states:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 40
    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    .line 32
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->rows:Ljava/util/Map;

    .line 34
    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    .line 41
    iput-object p2, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    .line 42
    iput-object p3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->label:Ljava/lang/String;

    .line 43
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->initialized:Z

    .line 44
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->onViewCreated(Landroid/view/View;)V

    .line 45
    return-void
.end method

.method static synthetic access$000(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->change(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$100(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/util/Map;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/jmgo/setting/permissions/PermissionsPage;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    return-object p0
.end method

.method static synthetic access$200(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/setting/permissions/PermissionsPage;->render(Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V

    return-void
.end method

.method static synthetic access$300(Lcom/jmgo/setting/permissions/PermissionsPage;)Ljava/lang/String;
    .locals 0

    .line 29
    iget-object p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$400(Lcom/jmgo/setting/permissions/PermissionsPage;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->destroyed:Z

    return p0
.end method

.method static synthetic access$500(Lcom/jmgo/setting/permissions/PermissionsPage;)Z
    .locals 0

    .line 29
    iget-boolean p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->active:Z

    return p0
.end method

.method static synthetic access$600(Lcom/jmgo/setting/permissions/PermissionsPage;)I
    .locals 0

    .line 29
    iget p0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    return p0
.end method

.method static synthetic access$700(Lcom/jmgo/setting/permissions/PermissionsPage;)V
    .locals 0

    .line 29
    invoke-direct {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->unavailable()V

    return-void
.end method

.method static synthetic access$800(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/util/Map;)V
    .locals 0

    .line 29
    invoke-direct {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->show(Ljava/util/Map;)V

    return-void
.end method

.method static synthetic access$902(Lcom/jmgo/setting/permissions/PermissionsPage;Z)Z
    .locals 0

    .line 29
    iput-boolean p1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->busy:Z

    return p1
.end method

.method public static addEntry(Lcom/jmgo/setting/module/ModuleView;Landroid/view/View;)V
    .locals 3

    .line 105
    instance-of v0, p1, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 106
    :cond_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    .line 107
    new-instance v1, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-direct {v1, v0}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;)V

    .line 108
    const v2, 0x7f0a06f5

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setId(I)V

    .line 109
    const-string v2, "button"

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setType(Ljava/lang/String;)V

    .line 110
    const-string v2, "app_permissions_title"

    invoke-static {v0, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    .line 111
    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 112
    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$1;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/permissions/PermissionsPage$1;-><init>(Lcom/jmgo/setting/module/ModuleView;Landroid/content/Context;)V

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)V

    .line 118
    check-cast p1, Landroid/widget/LinearLayout;

    invoke-static {p1, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    .line 119
    return-void
.end method

.method private static addToggleStatus(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)V
    .locals 11

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-string v2, "item_title"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "item_checkedText"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 74
    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 75
    invoke-virtual {p1, v0}, Lcom/jmgo/setting/widget/ConfigItem;->removeView(Landroid/view/View;)V

    .line 76
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 77
    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 78
    const/16 v5, 0x10

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 79
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setDuplicateParentStateEnabled(Z)V

    .line 80
    new-instance v6, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 82
    invoke-virtual {v6, v5, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    .line 83
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 84
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 83
    const-string v9, "config_item_marginLeft"

    const-string v10, "dimen"

    invoke-virtual {v5, v9, v10, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    invoke-virtual {v6, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginStart(I)V

    .line 85
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v1, v5

    float-to-int v1, v1

    invoke-virtual {v6, v1}, Landroid/widget/RelativeLayout$LayoutParams;->setMarginEnd(I)V

    .line 86
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 87
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 88
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setDuplicateParentStateEnabled(Z)V

    .line 89
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v8, "item_sub_title"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v8, v3, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setId(I)V

    .line 92
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 93
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v8, "sp10"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v8, v10, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 92
    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 94
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 95
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v8

    .line 94
    const-string v9, "dark_second_item2_color"

    const-string v10, "color"

    invoke-virtual {v3, v9, v10, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 96
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 97
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 98
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setDuplicateParentStateEnabled(Z)V

    .line 99
    const-string v1, "app_permissions_checking"

    invoke-static {p0, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 100
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-virtual {p1, v2, v6}, Lcom/jmgo/setting/widget/ConfigItem;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 102
    return-void
.end method

.method private buildApps(Landroid/widget/LinearLayout;)V
    .locals 20

    .line 142
    move-object/from16 v0, p1

    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v7

    .line 143
    invoke-virtual {v7}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 144
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 145
    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v11, 0x1

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ApplicationInfo;

    .line 146
    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/2addr v3, v11

    if-nez v3, :cond_0

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v4, 0x800000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    iget v3, v2, Landroid/content/pm/ApplicationInfo;->uid:I

    const v4, 0x186a0

    div-int/2addr v3, v4

    .line 148
    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v5

    div-int/2addr v5, v4

    if-ne v3, v5, :cond_0

    invoke-interface {v9, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 149
    :cond_0
    goto :goto_0

    .line 150
    :cond_1
    new-instance v1, Landroid/content/pm/ApplicationInfo$DisplayNameComparator;

    invoke-direct {v1, v8}, Landroid/content/pm/ApplicationInfo$DisplayNameComparator;-><init>(Landroid/content/pm/PackageManager;)V

    invoke-static {v9, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 151
    const-string v1, "app_permission_row_ids"

    invoke-virtual {v7, v1, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v12

    .line 152
    sget-object v1, Lcom/jmgo/setting/permissions/PermissionResources;->APP_IDS:[I

    array-length v13, v1

    new-array v14, v13, [Z

    .line 153
    invoke-interface {v12}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 154
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ltz v3, :cond_2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-ge v3, v13, :cond_2

    .line 155
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    aput-boolean v11, v14, v2

    .line 156
    :cond_2
    goto :goto_1

    .line 157
    :cond_3
    nop

    .line 158
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    move/from16 v16, v10

    :goto_2
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v6, 0x0

    if-eqz v1, :cond_8

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Landroid/content/pm/ApplicationInfo;

    .line 159
    iget-object v1, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    const/4 v2, -0x1

    invoke-interface {v12, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 160
    if-ltz v1, :cond_4

    if-lt v1, v13, :cond_7

    .line 161
    :cond_4
    move v1, v10

    .line 162
    :goto_3
    if-ge v1, v13, :cond_5

    aget-boolean v2, v14, v1

    if-eqz v2, :cond_5

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 163
    :cond_5
    if-ne v1, v13, :cond_6

    move/from16 v16, v11

    goto :goto_2

    .line 164
    :cond_6
    aput-boolean v11, v14, v1

    .line 165
    invoke-interface {v12}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    iget-object v3, v5, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 167
    :cond_7
    sget-object v2, Lcom/jmgo/setting/permissions/PermissionResources;->APP_IDS:[I

    aget v4, v2, v1

    .line 168
    invoke-virtual {v5, v8}, Landroid/content/pm/ApplicationInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    .line 169
    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$2;

    move-object v1, v2

    move-object v10, v2

    move-object/from16 v2, p0

    move-object/from16 v17, v3

    move-object v3, v7

    move/from16 v18, v4

    move-object v4, v5

    move-object v11, v5

    move-object/from16 v5, v17

    move-object/from16 v19, v8

    move-object v8, v6

    move/from16 v6, v18

    invoke-direct/range {v1 .. v6}, Lcom/jmgo/setting/permissions/PermissionsPage$2;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;Landroid/content/Context;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)V

    move-object/from16 v2, v17

    move/from16 v1, v18

    invoke-static {v7, v1, v2, v8, v10}, Lcom/jmgo/setting/permissions/PermissionsPage;->button(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    .line 175
    iget-object v2, v11, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 176
    invoke-static {v0, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    .line 177
    move-object/from16 v8, v19

    const/4 v10, 0x0

    const/4 v11, 0x1

    goto :goto_2

    .line 178
    :cond_8
    move-object v8, v6

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_a

    if-eqz v16, :cond_9

    goto :goto_4

    :cond_9
    move-object/from16 v3, p0

    goto :goto_6

    .line 179
    :cond_a
    :goto_4
    nop

    .line 180
    if-eqz v16, :cond_b

    const-string v1, "app_permissions_list_full"

    goto :goto_5

    :cond_b
    const-string v1, "app_permissions_empty"

    :goto_5
    invoke-static {v7, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$3;

    move-object/from16 v3, p0

    invoke-direct {v2, v3}, Lcom/jmgo/setting/permissions/PermissionsPage$3;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;)V

    .line 179
    const v4, 0x7f0a06f9

    invoke-static {v7, v4, v1, v8, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->button(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v1

    .line 182
    invoke-static {v0, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    .line 184
    :goto_6
    return-void
.end method

.method private buildPermissions(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 187
    const-string v0, "app_permissions_checking"

    const-string v1, "app_permission_"

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    .line 188
    const-string v3, "app_permissions_apply"

    invoke-static {v2, v3}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/jmgo/setting/permissions/PermissionsPage$4;

    invoke-direct {v4, p0}, Lcom/jmgo/setting/permissions/PermissionsPage$4;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;)V

    const v5, 0x7f0a06f8

    const/4 v6, 0x0

    invoke-static {v2, v5, v3, v6, v4}, Lcom/jmgo/setting/permissions/PermissionsPage;->button(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v3

    iput-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    .line 190
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    const-string v4, "app_permissions_apply_hint"

    invoke-static {v2, v4}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 191
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-static {p1, v3}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V

    .line 193
    :try_start_0
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/jmgo/setting/permissions/PermissionBackend;->target(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v3

    .line 194
    invoke-static {v3}, Lcom/jmgo/setting/permissions/PermissionBackend;->requested(Landroid/content/pm/PackageInfo;)Ljava/util/Set;

    move-result-object v3

    invoke-static {v3}, Lcom/jmgo/setting/permissions/PermissionPolicy;->applicable(Ljava/util/Set;)Ljava/util/List;

    move-result-object v3

    .line 195
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 196
    sget-object v5, Lcom/jmgo/setting/permissions/PermissionResources;->KEYS:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 197
    sget-object v7, Lcom/jmgo/setting/permissions/PermissionResources;->OP_IDS:[I

    aget v5, v7, v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 198
    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 199
    invoke-static {v2, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/jmgo/setting/permissions/PermissionsPage$5;

    invoke-direct {v9, p0, v4}, Lcom/jmgo/setting/permissions/PermissionsPage$5;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    .line 197
    invoke-static {v2, v5, v7, v8, v9}, Lcom/jmgo/setting/permissions/PermissionsPage;->button(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)Lcom/jmgo/setting/widget/ConfigItem;

    move-result-object v5

    .line 202
    invoke-static {v4}, Lcom/jmgo/setting/permissions/PermissionPolicy;->canToggle(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_0

    .line 203
    const-string v7, "toggle"

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setType(Ljava/lang/String;)V

    .line 204
    invoke-static {v2, v5}, Lcom/jmgo/setting/permissions/PermissionsPage;->addToggleStatus(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;)V

    .line 205
    const/high16 v7, 0x60000

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setDescendantFocusability(I)V

    .line 206
    const/4 v7, 0x1

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    .line 207
    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusableInTouchMode(Z)V

    .line 208
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    .line 209
    invoke-virtual {v5, v6}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 210
    invoke-static {v2, v0}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 211
    new-instance v7, Lcom/jmgo/setting/permissions/PermissionsPage$6;

    invoke-direct {v7, p0, v4, v5}, Lcom/jmgo/setting/permissions/PermissionsPage$6;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;)V

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 218
    new-instance v7, Lcom/jmgo/setting/permissions/PermissionsPage$7;

    invoke-direct {v7, p0, v4}, Lcom/jmgo/setting/permissions/PermissionsPage$7;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    goto :goto_1

    .line 227
    :cond_0
    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Lcom/jmgo/setting/widget/ConfigItem;->setArrowVisibility(Z)V

    .line 229
    :goto_1
    iget-object v7, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->rows:Ljava/util/Map;

    invoke-interface {v7, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    invoke-static {p1, v5}, Lcom/jmgo/setting/utils/ViewExtKt;->addConfigItem(Landroid/widget/LinearLayout;Lcom/jmgo/setting/widget/ConfigItem;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 231
    goto/16 :goto_0

    .line 232
    :cond_1
    goto :goto_2

    :catch_0
    move-exception p1

    invoke-direct {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->unavailable()V

    .line 233
    :goto_2
    return-void
.end method

.method static button(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)Lcom/jmgo/setting/widget/ConfigItem;
    .locals 3

    .line 53
    new-instance v0, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/widget/ConfigItem;-><init>(Landroid/content/Context;)V

    .line 54
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setId(I)V

    .line 55
    const-string p1, "button3"

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setType(Ljava/lang/String;)V

    .line 56
    const/high16 p1, 0x60000

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setDescendantFocusability(I)V

    .line 57
    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusable(Z)V

    .line 58
    invoke-virtual {v0, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setFocusableInTouchMode(Z)V

    .line 59
    invoke-virtual {v0, p2}, Lcom/jmgo/setting/widget/ConfigItem;->setMTitleString(Ljava/lang/CharSequence;)V

    .line 60
    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Lcom/jmgo/setting/widget/ConfigItem;->setValueString(Ljava/lang/String;)V

    .line 61
    invoke-virtual {v0, p3}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 63
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p3

    .line 62
    const-string v1, "item_title"

    const-string v2, "id"

    invoke-virtual {p2, v1, v2, p3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {v0, p2}, Lcom/jmgo/setting/widget/ConfigItem;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x435c0000    # 220.0f

    mul-float/2addr p0, p3

    float-to-int p0, p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 65
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 66
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 67
    invoke-virtual {v0, p4}, Lcom/jmgo/setting/widget/ConfigItem;->setOnClickAction(Lcom/jmgo/setting/widget/ConfigItem$ActionListener;)V

    .line 68
    return-object v0
.end method

.method private change(Ljava/lang/String;)V
    .locals 6

    .line 288
    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->busy:Z

    if-nez v0, :cond_a

    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->destroyed:Z

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 289
    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/jmgo/setting/permissions/PermissionPolicy;->canToggle(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 290
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "app_permissions_fixed"

    invoke-static {v1, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 291
    return-void

    .line 293
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 294
    const/4 v2, 0x0

    if-nez p1, :cond_3

    .line 295
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->rows:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/jmgo/setting/permissions/PermissionPolicy;->canToggle(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 297
    :cond_3
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    .line 298
    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, -0x1

    if-ne v3, v4, :cond_4

    goto :goto_1

    .line 303
    :cond_4
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    return-void

    .line 307
    :cond_6
    if-eqz p1, :cond_7

    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v3}, Lcom/jmgo/setting/permissions/PermissionBackend;->allowed(I)Z

    move-result v3

    if-nez v3, :cond_8

    :cond_7
    move v2, v0

    .line 308
    :cond_8
    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->busy:Z

    .line 309
    iget v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    add-int/2addr v3, v0

    iput v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    .line 310
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "app_permissions_updating"

    invoke-static {v3, v4}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 311
    sget-object v0, Lcom/jmgo/setting/permissions/PermissionBackend;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lcom/jmgo/setting/permissions/PermissionsPage$9;

    invoke-direct {v3, p0, v1, v2, p1}, Lcom/jmgo/setting/permissions/PermissionsPage$9;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;Ljava/util/List;ZLjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 339
    return-void

    .line 299
    :cond_9
    :goto_1
    invoke-direct {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->refresh()V

    .line 300
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "app_permissions_checking"

    invoke-static {v0, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 301
    return-void

    .line 288
    :cond_a
    :goto_2
    return-void
.end method

.method private refresh()V
    .locals 3

    .line 245
    iget v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    .line 246
    sget-object v1, Lcom/jmgo/setting/permissions/PermissionBackend;->WORKER:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lcom/jmgo/setting/permissions/PermissionsPage$8;

    invoke-direct {v2, p0, v0}, Lcom/jmgo/setting/permissions/PermissionsPage$8;-><init>(Lcom/jmgo/setting/permissions/PermissionsPage;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 260
    return-void
.end method

.method private render(Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V
    .locals 6

    .line 263
    const/4 v0, 0x1

    if-eqz p3, :cond_3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    const-string v1, "app_permissions_in_use"

    goto :goto_1

    .line 265
    :cond_1
    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-ne v1, v0, :cond_2

    const-string v1, "app_permissions_allowed"

    goto :goto_1

    :cond_2
    const-string v1, "app_permissions_denied"

    goto :goto_1

    .line 263
    :cond_3
    :goto_0
    const-string v1, "app_permissions_unknown"

    .line 266
    :goto_1
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 267
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 268
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 267
    const-string v4, "item_sub_title"

    const-string v5, "id"

    invoke-virtual {v2, v4, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p2, v2}, Lcom/jmgo/setting/widget/ConfigItem;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 269
    if-eqz v2, :cond_4

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    :cond_4
    invoke-static {p1}, Lcom/jmgo/setting/permissions/PermissionPolicy;->canToggle(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-eqz p3, :cond_5

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p3}, Lcom/jmgo/setting/permissions/PermissionBackend;->allowed(I)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p2, v0}, Lcom/jmgo/setting/widget/ConfigItem;->setChecked(Z)V

    .line 271
    :cond_6
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "app_permission_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, ": "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 272
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 271
    invoke-virtual {p2, p1}, Lcom/jmgo/setting/widget/ConfigItem;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 273
    return-void
.end method

.method private show(Ljava/util/Map;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    .line 276
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 277
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 278
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->rows:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/jmgo/setting/widget/ConfigItem;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-direct {p0, v2, v3, v1}, Lcom/jmgo/setting/permissions/PermissionsPage;->render(Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V

    goto :goto_0

    .line 279
    :cond_0
    return-void
.end method

.method static text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 48
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "string"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unavailable()V
    .locals 4

    .line 282
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->states:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 283
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->apply:Lcom/jmgo/setting/widget/ConfigItem;

    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "app_permissions_unavailable"

    invoke-static {v1, v2}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget/ConfigItem;->setMSubTitleString(Ljava/lang/String;)V

    .line 284
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->rows:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/widget/ConfigItem;

    const/4 v3, -0x1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {p0, v2, v1, v3}, Lcom/jmgo/setting/permissions/PermissionsPage;->render(Ljava/lang/String;Lcom/jmgo/setting/widget/ConfigItem;Ljava/lang/Integer;)V

    goto :goto_0

    .line 285
    :cond_1
    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 3

    .line 122
    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0d0180

    invoke-virtual {p1, v2, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 123
    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 242
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->active:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->destroyed:Z

    iget v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    add-int/2addr v1, v0

    iput v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onDestroy()V

    return-void
.end method

.method public onPause()V
    .locals 1

    .line 241
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->active:Z

    iget v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->generation:I

    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 1

    .line 236
    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onResume()V

    .line 237
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->active:Z

    .line 238
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->busy:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->refresh()V

    .line 239
    :cond_0
    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 4

    .line 128
    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->initialized:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->populated:Z

    if-eqz v0, :cond_0

    goto :goto_3

    .line 129
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->populated:Z

    .line 130
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    if-nez v1, :cond_1

    const v1, 0x7f0a06f6

    goto :goto_0

    :cond_1
    const v1, 0x7f0a06f7

    :goto_0
    invoke-virtual {p1, v1}, Landroid/view/View;->setId(I)V

    .line 131
    invoke-virtual {p0}, Lcom/jmgo/setting/permissions/PermissionsPage;->getMContext()Landroid/content/Context;

    move-result-object v1

    .line 132
    const v2, 0x7f0a045b

    invoke-virtual {p1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 133
    iget-object v3, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    if-nez v3, :cond_2

    const-string v3, "app_permissions_title"

    invoke-static {v1, v3}, Lcom/jmgo/setting/permissions/PermissionsPage;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    iget-object v1, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->label:Ljava/lang/String;

    :goto_1
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 134
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 135
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 136
    const v0, 0x7f0a038f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 137
    iget-object v0, p0, Lcom/jmgo/setting/permissions/PermissionsPage;->pkg:Ljava/lang/String;

    if-nez v0, :cond_3

    invoke-direct {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->buildApps(Landroid/widget/LinearLayout;)V

    goto :goto_2

    :cond_3
    invoke-direct {p0, p1}, Lcom/jmgo/setting/permissions/PermissionsPage;->buildPermissions(Landroid/widget/LinearLayout;)V

    .line 138
    :goto_2
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_4

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    .line 139
    :cond_4
    return-void

    .line 128
    :cond_5
    :goto_3
    return-void
.end method
