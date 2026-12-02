.class public final Lcom/jmgo/setting/module/video/ScreenGainCfg;
.super Lcom/jmgo/setting/module/ModuleView;
.source "ScreenGainCfg.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/module/video/ScreenGainCfg$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000B\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0004\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\u0018\u0000 \u001a2\u00020\u0001:\u0001\u001aB\u0017\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0002\u0010\u0006J\u0010\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u0005H\u0002J\u0010\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016H\u0016J\u0008\u0010\u0017\u001a\u00020\u0011H\u0016J\u0010\u0010\u0018\u001a\u00020\u00112\u0006\u0010\u0019\u001a\u00020\u0014H\u0016R\u000e\u0010\u0007\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\u000cX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000f\u001a\u00020\u000eX\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001b"
    }
    d2 = {
        "Lcom/jmgo/setting/module/video/ScreenGainCfg;",
        "Lcom/jmgo/setting/module/ModuleView;",
        "context",
        "Landroid/content/Context;",
        "source",
        "",
        "(Landroid/content/Context;I)V",
        "enterSizeValue",
        "enterValue",
        "isResetting",
        "",
        "screenGainSeek",
        "Landroid/widget/SeekBar;",
        "screenGainText",
        "Landroid/widget/TextView;",
        "tvTitle",
        "changeProgress",
        "",
        "progress",
        "onCreateView",
        "Landroid/view/View;",
        "inflater",
        "Landroid/view/LayoutInflater;",
        "onStart",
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
.field public static final Companion:Lcom/jmgo/setting/module/video/ScreenGainCfg$Companion;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public static final MAX_VALUE:F = 2.0f

.field public static final MIN_VALUE:F = 0.5f

.field public static final STEP:F = 0.1f


# instance fields
.field private enterSizeValue:I

.field private enterValue:I

.field private isResetting:Z

.field private screenGainSeek:Landroid/widget/SeekBar;

.field private screenGainText:Landroid/widget/TextView;

.field private final source:I

.field private tvTitle:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/jmgo/setting/module/video/ScreenGainCfg$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/jmgo/setting/module/video/ScreenGainCfg$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->Companion:Lcom/jmgo/setting/module/video/ScreenGainCfg$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/ModuleView;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->source:I

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;IILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x1

    .line 2
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/module/video/ScreenGainCfg;-><init>(Landroid/content/Context;I)V

    return-void
.end method

.method public static final synthetic access$changeProgress(Lcom/jmgo/setting/module/video/ScreenGainCfg;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg;->changeProgress(I)V

    return-void
.end method

.method public static final synthetic access$getEnterValue$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)I
    .locals 0

    iget p0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterValue:I

    return p0
.end method

.method public static final synthetic access$getScreenGainSeek$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/SeekBar;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    return-object p0
.end method

.method public static final synthetic access$getScreenGainText$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainText:Landroid/widget/TextView;

    return-object p0
.end method

.method public static final synthetic access$isResetting$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->isResetting:Z

    return p0
.end method

.method public static final synthetic access$setResetting$p(Lcom/jmgo/setting/module/video/ScreenGainCfg;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->isResetting:Z

    return-void
.end method

.method private final changeProgress(I)V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "screenGainSeek"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    const/high16 v0, 0x3f000000    # 0.5f

    int-to-float p1, p1

    const v2, 0x3dcccccd    # 0.1f

    mul-float p1, p1, v2

    add-float/2addr p1, v0

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainText:Landroid/widget/TextView;

    if-nez v0, :cond_1

    const-string v0, "screenGainText"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    move-object v1, v0

    :goto_0
    const/4 v0, 0x1

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-static {v2, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    const-string v2, "%.1f"

    invoke-static {v2, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "format(this, *args)"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3
    sget-object v0, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterSizeValue:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x3a

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v2, 0xa

    int-to-float v2, v2

    mul-float p1, p1, v2

    invoke-static {p1}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->setScreenGainNew(Ljava/lang/String;)V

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

    const v0, 0x7f0d0157

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const-string v0, "inflater.inflate(R.layout.screen_gain_cfg, null)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p1
.end method

.method public onStart()V
    .locals 4

    .line 1
    invoke-super {p0}, Lcom/jmgo/setting/module/ModuleView;->onStart()V

    .line 2
    iget v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->source:I

    const/4 v1, 0x0

    const-string v2, "tvTitle"

    const/4 v3, 0x1

    if-ne v0, v3, :cond_1

    .line 3
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->tvTitle:Landroid/widget/TextView;

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f1105d7

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 4
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->tvTitle:Landroid/widget/TextView;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    const v2, 0x7f110867

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void
.end method

.method public onViewCreated(Landroid/view/View;)V
    .locals 6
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

    const v0, 0x7f0a0541

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    const v0, 0x7f0a0542

    .line 3
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v2, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainText:Landroid/widget/TextView;

    const v0, 0x7f0a0659

    .line 4
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->tvTitle:Landroid/widget/TextView;

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    const-string v2, "screenGainSeek"

    const/4 v3, 0x0

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_0
    const/high16 v4, 0x41700000    # 15.0f

    invoke-static {v4}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 6
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_1
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setKeyProgressIncrement(I)V

    .line 7
    new-instance v0, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;

    invoke-direct {v0, p0}, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$1;-><init>(Lcom/jmgo/setting/module/video/ScreenGainCfg;)V

    invoke-virtual {p0, v0}, Lcom/jmgo/setting/module/ModuleView;->setOnKeyCodeListener(Lkotlin/jvm/functions/Function1;)V

    .line 8
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_2
    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/widget/SeekBar;->setFocusable(Z)V

    .line 9
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_3

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_3
    invoke-static {v0}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 10
    iget-object v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    if-nez v0, :cond_4

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_4
    new-instance v5, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$2;

    invoke-direct {v5, p0, p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$2;-><init>(Lcom/jmgo/setting/module/video/ScreenGainCfg;Landroid/view/View;)V

    invoke-virtual {v0, v5}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 11
    invoke-virtual {p1}, Landroid/view/View;->requestFocusFromTouch()Z

    .line 12
    instance-of v0, p1, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    if-eqz v0, :cond_5

    move-object v0, p1

    check-cast v0, Lcom/jmgo/setting/widget/ConfigLinearLayout;

    goto :goto_0

    :cond_5
    move-object v0, v3

    :goto_0
    if-eqz v0, :cond_6

    new-instance v5, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$3;

    invoke-direct {v5, p1}, Lcom/jmgo/setting/module/video/ScreenGainCfg$onViewCreated$3;-><init>(Landroid/view/View;)V

    invoke-static {v0, v5}, Lcom/jmgo/setting/utils/ViewExtKt;->refocusAfterTouch(Lcom/jmgo/setting/widget/ConfigLinearLayout;Lkotlin/jvm/functions/Function0;)V

    .line 13
    :cond_6
    sget-object p1, Lcom/jmgo/setting/data/video/PictureModeLivedata;->Companion:Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;

    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/PictureModeBean;->getScreenGain()I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterValue:I

    .line 14
    invoke-virtual {p0}, Lcom/jmgo/setting/module/ModuleView;->getMContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/jmgo/setting/data/video/PictureModeLivedata$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/PictureModeLivedata;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeLivedata;->getPictureModeBean()Lcom/jmgo/setting/data/video/PictureModeBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/video/PictureModeBean;->getScreenSize()I

    move-result p1

    iput p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterSizeValue:I

    .line 15
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainSeek:Landroid/widget/SeekBar;

    if-nez p1, :cond_7

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object p1, v3

    :cond_7
    iget v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterValue:I

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    const/high16 v5, 0x3f000000    # 0.5f

    sub-float/2addr v0, v5

    const v5, 0x3dcccccd    # 0.1f

    div-float/2addr v0, v5

    invoke-static {v0}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 16
    iget-object p1, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->screenGainText:Landroid/widget/TextView;

    if-nez p1, :cond_8

    const-string p1, "screenGainText"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_8
    move-object v3, p1

    :goto_1
    new-array p1, v1, [Ljava/lang/Object;

    iget v0, p0, Lcom/jmgo/setting/module/video/ScreenGainCfg;->enterValue:I

    int-to-float v0, v0

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    aput-object v0, p1, v4

    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    const-string v0, "%.1f"

    invoke-static {v0, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "format(this, *args)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
