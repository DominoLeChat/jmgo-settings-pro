.class public final Lcom/jmgo/setting/module/video/ScreenSizeCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ScreenSizeCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/ScreenSizeCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u0000 \u00172\u00020\u0001:\u0001\u0017B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u0006H\u0002J\u0010\u0010\u0011\u001a\u00020\u00122\u0006\u0010\u0013\u001a\u00020\u0014H\u0016J\u0010\u0010\u0015\u001a\u00020\u000f2\u0006\u0010\u0016\u001a\u00020\u0012H\u0016R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\u000bX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000c\u001a\u00020\rX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/ScreenSizeCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "(Landroid/content/Context;)V",
        "enterGainValue",
        "",
        "enterValue",
        "isResetting",
        "",
        "screenSizeSeek",
        "Landroid/widget/SeekBar;",
        "screenSizeText",
        "Landroid/widget/TextView;",
        "changeProgress",
        "",
        "progress",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onViewCreated",
        "view",
        "Companion",
        "app_release"
    }
    k = 0x1
    mv = {
        0x1,
        0x7,
        0x1
    }
    xi = 0x30
.end annotation


# static fields
.field public static final Companion:Lcom/jmgo/setting/module/video/ScreenSizeCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final MAX_VALUE:I = 0x12c

.field public static final MIN_VALUE:I = 0x3c

.field public static final STEP:I = 0xa


# instance fields
.field private enterGainValue:I

.field private enterValue:I

.field private isResetting:Z

.field private screenSizeSeek:Landroid/widget/SeekBar;

.field private screenSizeText:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->Companion:Lcom/jmgo/setting/module/video/ScreenSizeCfg$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public static final synthetic access$changeProgress(Lcom/jmgo/setting/module/video/ScreenSizeCfg;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->changeProgress(I)V

    return-void
.end method

.method public static final synthetic access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)I
    .locals 0

    iget p0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterValue:I

    return p0
.end method

.method public static final synthetic access$getScreenSizeSeek$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method public static final synthetic access$getScreenSizeText$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeText:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$isResetting$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->isResetting:Z

    return p0
.end method

.method public static final synthetic access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenSizeCfg;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->isResetting:Z

    return-void
.end method

.method private final changeProgress(I)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "screenSizeSeek"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    mul-int/lit8 p1, p1, 0xa

    add-int/lit8 p1, p1, 0x3c

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeText:Landroid/widget/TextView;

    if-nez v0, :cond_1

    const-string v0, "screenSizeText"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x3a

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterGainValue:I

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setScreenSizeNew(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;)Landroid/view/View;
    .locals 2
    .param p1    # Landroid/view/LayoutInflater;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0d0158

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layout.screen_size_cfg, null)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 5
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getSettingViewModel()Lcom/jmgo/setting/vm/SettingViewModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/SettingViewModel;->getMainLiveData()Lcom/jmgo/setting/vm/MainLiveData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/vm/MainLiveData;->getData()Lcom/jmgo/setting/vm/MainData;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/vm/MainData;->setTransparent(Z)V

    const v0, 0x7f0a0549

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    const v0, 0x7f0a054a

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeText:Landroid/widget/TextView;

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    const-string v2, "screenSizeSeek"

    const/4 v3, 0x0

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_0
    const/16 v4, 0x18

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 6
    new-instance v0, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/ScreenSizeCfg;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/ModuleView;->setOnKeyCodeListener(Lkotlin/jvm/functions/Function1;)V

    .line 7
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 8
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_3
    invoke-static {v0}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_4
    new-instance v1, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;

    invoke-direct {v1, p0, p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/ScreenSizeCfg;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 10
    invoke-virtual {p1}, Landroid/view/View;->requestFocusFromTouch()Z

    .line 11
    instance-of v0, p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v0, :cond_5

    move-object v0, p1

    check-cast v0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    goto :goto_0

    :cond_5
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_6

    new-instance v1, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$3;

    invoke-direct {v1, p1}, Lcom/jmgo/setting/module/video/ScreenSizeCfg$onViewCreated$3;-><init>(Landroid/view/View;)V

    invoke-static {v0, v1}, Lcom/jmgo/setting/utils/ViewExtKt;->refocusAfterTouch(Lcom/jmgo/setting/widget/ConfigLinearLayout;Lkotlin/jvm/functions/Function0;)V

    .line 12
    :cond_6
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getScreenSize()I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterValue:I

    .line 13
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getScreenGain()I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterGainValue:I

    .line 14
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeSeek:Landroid/widget/SeekBar;

    if-nez p1, :cond_7

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_7
    iget v0, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterValue:I

    add-int/lit8 v0, v0, -0x3c

    div-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 15
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->screenSizeText:Landroid/widget/TextView;

    if-nez p1, :cond_8

    const-string p1, "screenSizeText"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    move-object v3, p1

    :goto_1
    iget p1, p0, Lcom/jmgo/setting/module/video/ScreenSizeCfg;->enterValue:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
