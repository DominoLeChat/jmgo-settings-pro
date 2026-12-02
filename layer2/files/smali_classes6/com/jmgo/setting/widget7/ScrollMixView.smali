.class public final Lcom/jmgo/setting/widget7/ScrollMixView;
.super Lskin/support/widget/SkinCompatScrollView;
.source "ScrollMixView.kt"

# interfaces
.implements Lcom/jmgo/setting/utils/Shadow$Support;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;,
        Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;,
        Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ba\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0002\u0008\u0006\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0008\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\t\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0010\u0007\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\r\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0015\n\u0002\u0008\u0002\n\u0002\u0010 \n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0018\u00002\u00020\u00012\u00020\u0002:\u0003stuB\u001b\u0008\u0007\u0012\u0006\u0010\u0003\u001a\u00020\u0004\u0012\n\u0008\u0002\u0010\u0005\u001a\u0004\u0018\u00010\u0006\u00a2\u0006\u0002\u0010\u0007J\u0008\u00103\u001a\u000204H\u0016J\u0008\u00105\u001a\u000204H\u0002J\u0018\u00106\u001a\u0002042\u0006\u00107\u001a\u00020\"2\u0006\u00108\u001a\u00020\u0015H\u0002J\u0010\u00109\u001a\u00020\u00102\u0006\u0010:\u001a\u00020;H\u0003J\u0016\u0010<\u001a\u0002042\u0006\u0010=\u001a\u00020\"2\u0006\u00108\u001a\u00020\u0015J\u0018\u0010>\u001a\u0002042\u0006\u0010=\u001a\u00020\"2\u0006\u0010?\u001a\u00020\u0012H\u0002J\u0012\u0010@\u001a\u0002042\u0008\u0010A\u001a\u0004\u0018\u00010BH\u0014J\u0012\u0010C\u001a\u00020\u00102\u0008\u0010D\u001a\u0004\u0018\u00010EH\u0016J\u0010\u0010F\u001a\u0004\u0018\u00010\t2\u0006\u0010?\u001a\u00020\u0012J\u0006\u0010G\u001a\u00020\u0010J\u0010\u0010H\u001a\u00020\u00122\u0006\u0010=\u001a\u00020\"H\u0002J\u001a\u0010I\u001a\u0002042\u0006\u0010\u0003\u001a\u00020\u00042\u0008\u0010\u0005\u001a\u0004\u0018\u00010\u0006H\u0002J\u0008\u0010J\u001a\u000204H\u0002J\u0010\u0010K\u001a\u0002042\u0006\u0010\u0003\u001a\u00020\u0004H\u0002J\u0012\u0010L\u001a\u0004\u0018\u00010\"2\u0006\u00108\u001a\u00020\u0015H\u0002J\u0008\u0010M\u001a\u000204H\u0014J\u0008\u0010N\u001a\u000204H\u0014J\"\u0010O\u001a\u0002042\u0006\u0010P\u001a\u00020\u00102\u0006\u0010Q\u001a\u00020\u00122\u0008\u0010R\u001a\u0004\u0018\u00010SH\u0014J\u001c\u0010T\u001a\u0002042\u0008\u0010U\u001a\u0004\u0018\u00010\"2\u0008\u0010V\u001a\u0004\u0018\u00010\"H\u0016J\u001a\u0010W\u001a\u00020\u00102\u0006\u0010X\u001a\u00020\u00122\u0008\u0010D\u001a\u0004\u0018\u00010YH\u0016J\u001a\u0010Z\u001a\u00020\u00102\u0006\u0010X\u001a\u00020\u00122\u0008\u0010D\u001a\u0004\u0018\u00010YH\u0016J \u0010[\u001a\u0002042\u0006\u00108\u001a\u00020\u00152\u0006\u0010=\u001a\u00020\"2\u0006\u0010\\\u001a\u00020\u0010H\u0002J\u000e\u0010]\u001a\u0002042\u0006\u0010^\u001a\u00020_J \u0010`\u001a\u0002042\u0006\u00108\u001a\u00020\u00152\u0006\u0010=\u001a\u00020\"2\u0006\u0010a\u001a\u00020\u0010H\u0002J\u000e\u0010b\u001a\u0002042\u0006\u0010c\u001a\u00020dJ\u000e\u0010e\u001a\u0002042\u0006\u0010f\u001a\u00020gJ\u000e\u0010h\u001a\u0002042\u0006\u0010f\u001a\u00020\u0012J\u0014\u0010i\u001a\u0002042\u000c\u0010^\u001a\u0008\u0012\u0004\u0012\u00020\u00150jJ\u000e\u0010k\u001a\u0002042\u0006\u0010l\u001a\u00020\u0018J\u000e\u0010m\u001a\u0002042\u0006\u0010n\u001a\u00020$J\u0006\u0010o\u001a\u000204J\u0018\u0010p\u001a\u0002042\u0006\u00108\u001a\u00020\u00152\u0006\u0010q\u001a\u00020rH\u0002R\u000e\u0010\u0008\u001a\u00020\tX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\n\u001a\u00020\tX\u0082D\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000b\u001a\u00020\tX\u0082D\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000c\u001a\u00020\tX\u0086D\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u000e\u0010\u000f\u001a\u00020\u0010X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0012X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\u0013\u001a\u0012\u0012\u0004\u0012\u00020\u00150\u0014j\u0008\u0012\u0004\u0012\u00020\u0015`\u0016X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0017\u001a\u0004\u0018\u00010\u0018X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010\u0019\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001a\u0010\u001b\"\u0004\u0008\u001c\u0010\u001dR\u001a\u0010\u001e\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001f\u0010\u001b\"\u0004\u0008 \u0010\u001dR\u0010\u0010!\u001a\u0004\u0018\u00010\"X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010#\u001a\u0004\u0018\u00010$X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001a\u0010%\u001a\u00020\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008&\u0010\u001b\"\u0004\u0008\'\u0010\u001dR\u0014\u0010(\u001a\u00020)X\u0096\u0004\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008*\u0010+R\u001a\u0010,\u001a\u00020\u0010X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008-\u0010.\"\u0004\u0008/\u00100R\u000e\u00101\u001a\u000202X\u0082.\u00a2\u0006\u0002\n\u0000\u00a8\u0006v"
    }
    d2 = {
        "Lcom/jmgo/setting/widget7/ScrollMixView;",
        "Lskin/support/widget/SkinCompatScrollView;",
        "Lcom/jmgo/setting/utils/Shadow$Support;",
        "context",
        "Landroid/content/Context;",
        "attrs",
        "Landroid/util/AttributeSet;",
        "(Landroid/content/Context;Landroid/util/AttributeSet;)V",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG",
        "",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT",
        "APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE",
        "TAG",
        "getTAG",
        "()Ljava/lang/String;",
        "isDown",
        "",
        "itemHeight",
        "",
        "items",
        "Ljava/util/ArrayList;",
        "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
        "Lkotlin/collections/ArrayList;",
        "maxOverListener",
        "Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;",
        "maxValue",
        "getMaxValue",
        "()I",
        "setMaxValue",
        "(I)V",
        "minValue",
        "getMinValue",
        "setMinValue",
        "preView",
        "Landroid/view/View;",
        "seekbarChangeListener",
        "Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;",
        "selectIndex",
        "getSelectIndex",
        "setSelectIndex",
        "shadow",
        "Lcom/jmgo/setting/utils/Shadow;",
        "getShadow",
        "()Lcom/jmgo/setting/utils/Shadow;",
        "showLightReduceTip",
        "getShowLightReduceTip",
        "()Z",
        "setShowLightReduceTip",
        "(Z)V",
        "views",
        "Landroid/widget/LinearLayout;",
        "applySkin",
        "",
        "applyTextSkin",
        "changeRadioSelection",
        "itemView",
        "item",
        "checkAperture",
        "aper",
        "",
        "checkRadioStatus",
        "view",
        "checkSelected",
        "index",
        "dispatchDraw",
        "canvas",
        "Landroid/graphics/Canvas;",
        "dispatchTouchEvent",
        "event",
        "Landroid/view/MotionEvent;",
        "getIndexText",
        "getReduceTip",
        "getViewMeasuredHeight",
        "initAttrs",
        "initData",
        "initView",
        "makeItem",
        "onAttachedToWindow",
        "onDetachedFromWindow",
        "onFocusChanged",
        "gainFocus",
        "direction",
        "previouslyFocusedRect",
        "Landroid/graphics/Rect;",
        "onGlobalFocusChanged",
        "oldFocus",
        "newFocus",
        "onKeyDown",
        "keyCode",
        "Landroid/view/KeyEvent;",
        "onKeyUp",
        "refreshItemLayout",
        "isSelected",
        "refreshLightLayout",
        "data",
        "Lcom/jmgo/setting/data/light/LightData;",
        "refreshOverMaxLayout",
        "over",
        "refreshPicture",
        "videoLiveData",
        "Lcom/jmgo/setting/module/video/VideoLiveData;",
        "refreshSeekBar",
        "value",
        "",
        "refreshSeekLayout",
        "setItems",
        "",
        "setMaxOverListener",
        "onMaxOverListener",
        "setOnSeekbarChangeListener",
        "onSeekbarChangeListener",
        "setSelection",
        "setTitleText",
        "title",
        "Landroid/widget/TextView;",
        "MaxOverListener",
        "OnSeekbarChangeListener",
        "ScrollMixItem",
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


# instance fields
.field private final APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private final TAG:Ljava/lang/String;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field public _$_findViewCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private isDown:Z

.field private itemHeight:I

.field private items:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
            ">;"
        }
    .end annotation

    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private maxOverListener:Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private maxValue:I

.field private minValue:I

.field private preView:Landroid/view/View;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private seekbarChangeListener:Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation
.end field

.field private selectIndex:I

.field private final shadow:Lcom/jmgo/setting/utils/Shadow;
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation
.end field

.field private showLightReduceTip:Z

.field private views:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation build Lkotlin/jvm/JvmOverloads;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    const/4 v1, 0x2

    invoke-direct {p0, p1, v0, v1, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1    # Landroid/content/Context;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Landroid/util/AttributeSet;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .annotation build Lkotlin/jvm/JvmOverloads;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->_$_findViewCache:Ljava/util/Map;

    .line 2
    invoke-direct {p0, p1, p2}, Lskin/support/widget/SkinCompatScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    .line 3
    iput v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    .line 4
    iput-boolean v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    const-string v0, "ScrollMixView"

    .line 5
    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    const-string v0, "APERTURE_BRIGHTNESS_LIMIT_CONFIG"

    .line 6
    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;

    const-string v0, "null"

    .line 7
    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;

    const-string v0, "float[][]"

    .line 8
    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;

    .line 9
    sget-object v0, Lcom/jmgo/setting/utils/Shadow;->Companion:Lcom/jmgo/setting/utils/Shadow$Companion;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v0, p1, v1}, Lcom/jmgo/setting/utils/Shadow$Companion;->ofRoundRadius(Landroid/content/Context;F)Lcom/jmgo/setting/utils/Shadow;

    move-result-object v0

    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->shadow:Lcom/jmgo/setting/utils/Shadow;

    .line 10
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 11
    invoke-direct {p0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->initView(Landroid/content/Context;)V

    .line 12
    invoke-virtual {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->initShadowSupport()V

    .line 13
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    return-void
.end method

.method public synthetic constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .locals 0

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_0

    const/4 p2, 0x0

    .line 14
    :cond_0
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/widget7/ScrollMixView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public static synthetic a(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/animation/ValueAnimator;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshSeekLayout$lambda-4(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/animation/ValueAnimator;)V

    return-void
.end method

.method public static final synthetic access$getMaxOverListener$p(Lcom/jmgo/setting/widget7/ScrollMixView;)Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxOverListener:Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    return-object p0
.end method

.method public static final synthetic access$getSeekbarChangeListener$p(Lcom/jmgo/setting/widget7/ScrollMixView;)Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;
    .locals 0

    iget-object p0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->seekbarChangeListener:Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;

    return-object p0
.end method

.method public static final synthetic access$refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    return-void
.end method

.method private final applyTextSkin()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v0

    .line 2
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9

    move-object v1, v0

    check-cast v1, Lkotlin/collections/IntIterator;

    invoke-virtual {v1}, Lkotlin/collections/IntIterator;->nextInt()I

    move-result v1

    .line 3
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v3, "items[index]"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 4
    iget-object v3, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v3, :cond_1

    const-string v3, "views"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_1
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 5
    invoke-virtual {v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v4

    const-string v5, "seekbar"

    .line 6
    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "null cannot be cast to non-null type android.widget.LinearLayout"

    const-string v6, "view"

    if-eqz v4, :cond_2

    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, 0x7f0a0560

    .line 7
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/widget/LinearLayout;

    goto :goto_1

    .line 8
    :cond_2
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v4, 0x7f0a0505

    .line 9
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/widget/LinearLayout;

    .line 10
    :goto_1
    invoke-virtual {v4}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_3

    const/4 v4, 0x1

    goto :goto_2

    :cond_3
    const/4 v4, 0x0

    .line 11
    :goto_2
    invoke-virtual {v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v7

    if-eqz v7, :cond_5

    .line 12
    iget v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    if-ne v4, v1, :cond_4

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    :goto_3
    move v4, v5

    :cond_5
    const v1, 0x7f0a0633

    .line 13
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v5, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    const v6, 0x7f06021f

    const v7, 0x7f06021e

    if-eqz v4, :cond_6

    .line 14
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v8

    invoke-virtual {v8, v6}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v8

    goto :goto_4

    .line 15
    :cond_6
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v8

    invoke-virtual {v8, v7}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v8

    .line 16
    :goto_4
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setTextColor(I)V

    .line 17
    invoke-virtual {v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, 0x7f0a027b

    .line 18
    invoke-virtual {v3, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/TextView;

    const v2, 0x7f0a0938

    .line 19
    invoke-virtual {v3, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    if-eqz v4, :cond_7

    .line 20
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v3

    invoke-virtual {v3, v6}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v3

    goto :goto_5

    .line 21
    :cond_7
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v3

    invoke-virtual {v3, v7}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v3

    .line 22
    :goto_5
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v4, :cond_8

    .line 23
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v1

    invoke-virtual {v1, v6}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v1

    goto :goto_6

    .line 24
    :cond_8
    invoke-static {}, Lskin/support/content/res/SkinCompatResources;->getInstance()Lskin/support/content/res/SkinCompatResources;

    move-result-object v1

    invoke-virtual {v1, v7}, Lskin/support/content/res/SkinCompatResources;->getColor(I)I

    move-result v1

    .line 25
    :goto_6
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    goto/16 :goto_0

    :cond_9
    return-void
.end method

.method public static synthetic b(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;ILcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/jmgo/setting/widget7/ScrollMixView;->makeItem$lambda-2$lambda-1(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;ILcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic c(Lcom/jmgo/setting/widget7/ScrollMixView;ILandroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->initData$lambda-0(Lcom/jmgo/setting/widget7/ScrollMixView;ILandroid/view/View;)V

    return-void
.end method

.method private final changeRadioSelection(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->seekbarChangeListener:Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;

    if-eqz v0, :cond_0

    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v1

    invoke-interface {v0, p2, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;->onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V

    :cond_0
    const v0, 0x7f0a0563

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/RelativeLayout;

    const-string v2, "null cannot be cast to non-null type com.jmgo.setting.widget7.RadioItem"

    .line 3
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget7/RadioItem;

    const v3, 0x7f0a0564

    .line 4
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v3, Landroid/widget/RelativeLayout;

    .line 5
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/jmgo/setting/widget7/RadioItem;

    const v4, 0x7f0a0565

    .line 6
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/widget/RelativeLayout;

    .line 7
    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/jmgo/setting/widget7/RadioItem;

    const v5, 0x7f0a0566

    .line 8
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 9
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget7/RadioItem;

    .line 10
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v1

    invoke-virtual {p2, v1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 11
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v1

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    .line 12
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    if-ne v0, v5, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v3, v0}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    .line 13
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    const/4 v0, 0x1

    goto :goto_2

    :cond_3
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v4, v0}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    .line 14
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_4

    const/4 v2, 0x1

    :cond_4
    invoke-virtual {p1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    return-void
.end method

.method private final checkAperture(F)Z
    .locals 18
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "DefaultLocale"
        }
    .end annotation

    .line 1
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v0

    const/16 v1, 0x212

    invoke-virtual {v0, v1}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getArray(I)[I

    move-result-object v0

    const-string v1, "apertures"

    .line 2
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v2, v0

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-eqz v2, :cond_1

    new-array v0, v3, [I

    aput v4, v0, v4

    .line 3
    :cond_1
    sget-object v2, Lcom/jmgo/setting/data/video/ApertureAdjustData;->Companion:Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v5

    const-string v6, "context"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Lcom/jmgo/setting/data/video/ApertureAdjustData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/ApertureAdjustData;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jmgo/setting/data/video/ApertureAdjustData;->getApertureAdjust()Lcom/jmgo/setting/data/video/ApertureAdjustBean;

    move-result-object v2

    invoke-virtual {v2}, Lcom/jmgo/setting/data/video/ApertureAdjustBean;->getApertureGear()I

    move-result v2

    .line 4
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v0, v2}, Lkotlin/collections/ArraysKt;->indexOf([II)I

    move-result v5

    .line 5
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 6
    array-length v6, v0

    const/4 v7, 0x0

    :goto_1
    const/4 v8, -0x1

    if-ge v7, v6, :cond_4

    .line 7
    aget v9, v0, v7

    int-to-float v9, v9

    const/16 v10, 0x64

    int-to-float v10, v10

    mul-float v10, v10, p1

    cmpl-float v9, v9, v10

    if-lez v9, :cond_2

    const/4 v9, 0x1

    goto :goto_2

    :cond_2
    const/4 v9, 0x0

    :goto_2
    if-eqz v9, :cond_3

    goto :goto_3

    :cond_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    const/4 v7, -0x1

    :goto_3
    if-ne v7, v8, :cond_5

    .line 8
    array-length v7, v0

    :cond_5
    move-object/from16 v6, p0

    .line 9
    iget-object v8, v6, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "currentAperture = "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   index = "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "   limit = "

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v8, v2}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-lt v5, v7, :cond_7

    .line 10
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    const v5, 0x7f1100a5

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    .line 11
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v5

    const v8, 0x7f1100a6

    invoke-virtual {v5, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    .line 12
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v8

    const v9, 0x7f11009a

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    .line 13
    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    array-length v1, v0

    invoke-static {v7, v1}, Lkotlin/ranges/RangesKt;->until(II)Lkotlin/ranges/IntRange;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/collections/ArraysKt;->sliceArray([ILkotlin/ranges/IntRange;)[I

    move-result-object v0

    .line 14
    new-instance v9, Ljava/util/ArrayList;

    array-length v1, v0

    invoke-direct {v9, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 15
    array-length v1, v0

    const/4 v7, 0x0

    :goto_4
    if-ge v7, v1, :cond_6

    aget v10, v0, v7

    int-to-double v10, v10

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    div-double/2addr v10, v12

    .line 16
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v13, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    new-array v13, v3, [Ljava/lang/Object;

    invoke-static {v10, v11}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v10

    aput-object v10, v13, v4

    invoke-static {v13, v3}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%.1f"

    invoke-static {v11, v10}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "format(format, *args)"

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_6
    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x3e

    const/16 v17, 0x0

    const-string v10, "\u3001"

    .line 17
    invoke-static/range {v9 .. v17}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 18
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 19
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0, v4}, Lcom/jmgo/setting/utils/ToastSingleton;->show(Landroid/content/Context;Ljava/lang/String;I)V

    return v3

    :cond_7
    return v4
.end method

.method private final checkSelected(Landroid/view/View;I)V
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "zzzzjh checkSelected index = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;)V

    const v0, 0x7f0a0563

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/RelativeLayout;

    const-string v2, "null cannot be cast to non-null type com.jmgo.setting.widget7.RadioItem"

    .line 3
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget7/RadioItem;

    const v3, 0x7f0a0564

    .line 4
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v3, Landroid/widget/RelativeLayout;

    .line 5
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/jmgo/setting/widget7/RadioItem;

    const v4, 0x7f0a0565

    .line 6
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/widget/RelativeLayout;

    .line 7
    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/jmgo/setting/widget7/RadioItem;

    const v5, 0x7f0a0566

    .line 8
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 9
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget7/RadioItem;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez p2, :cond_0

    const/4 v5, 0x1

    goto :goto_0

    :cond_0
    const/4 v5, 0x0

    .line 10
    :goto_0
    invoke-virtual {v0, v5}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    if-ne p2, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    .line 11
    :goto_1
    invoke-virtual {v3, v0}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 12
    :goto_2
    invoke-virtual {v4, v0}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    const/4 v0, 0x3

    if-ne p2, v0, :cond_3

    const/4 v1, 0x1

    .line 13
    :cond_3
    invoke-virtual {p1, v1}, Lcom/jmgo/setting/widget7/RadioItem;->setChecked(Z)V

    return-void
.end method

.method private final getViewMeasuredHeight(Landroid/view/View;)I
    .locals 3

    const/4 v0, 0x0

    .line 1
    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    const v1, 0x1fffffff

    const/high16 v2, -0x80000000

    .line 2
    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 3
    invoke-virtual {p1, v0, v1}, Landroid/view/View;->measure(II)V

    .line 4
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    return p1
.end method

.method private final initAttrs(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 1
    sget-object v0, Lcom/jmgo/setting/x/R$styleable;->SeekMixView:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const-string p2, "context.obtainStyledAttr\u2026 R.styleable.SeekMixView)"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 p2, 0x64

    const/4 v0, 0x0

    .line 2
    invoke-virtual {p1, v0, p2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxValue:I

    const/4 p2, 0x1

    .line 3
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    iput p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    .line 4
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    :cond_0
    return-void
.end method

.method private final initData()V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "views"

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 2
    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v4, :cond_0

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    move-object v2, v4

    :goto_1
    const-string v3, "item"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->makeItem(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 3
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_2
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const-string v4, "views.getChildAt(0)"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->getViewMeasuredHeight(Landroid/view/View;)I

    move-result v0

    iput v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->itemHeight:I

    .line 4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "itemHeight = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->itemHeight:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v0, :cond_3

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v4, 0x0

    :goto_2
    if-ge v4, v0, :cond_6

    .line 6
    iget-object v5, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v5, :cond_4

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v2

    :cond_4
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 7
    iget-object v6, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    const-string v7, "items[i]"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 8
    iget v7, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    const-string v8, "view"

    if-ne v4, v7, :cond_5

    .line 9
    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v7, 0x1

    invoke-direct {p0, v6, v5, v7}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    goto :goto_3

    .line 10
    :cond_5
    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v6, v5, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    .line 11
    :goto_3
    new-instance v6, Lcom/jmgo/setting/widget7/e;

    invoke-direct {v6, p0, v4}, Lcom/jmgo/setting/widget7/e;-><init>(Lcom/jmgo/setting/widget7/ScrollMixView;I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_6
    return-void
.end method

.method private static final initData$lambda-0(Lcom/jmgo/setting/widget7/ScrollMixView;ILandroid/view/View;)V
    .locals 0

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iput p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    .line 2
    invoke-virtual {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setSelection()V

    return-void
.end method

.method private final initView(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    const/4 p1, 0x1

    .line 3
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 p1, 0x20000

    .line 4
    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->setDescendantFocusability(I)V

    .line 5
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez p1, :cond_0

    const-string p1, "views"

    invoke-static {p1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 p1, 0x0

    :cond_0
    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private final makeItem(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)Landroid/view/View;
    .locals 13

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "zzzzjh,item type = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "seekbar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const v1, 0x7f0a0633

    const-string v2, "{\n                Layout\u2026rait, null)\n            }"

    const-string v3, "context"

    const/4 v4, 0x1

    const-string v5, "null cannot be cast to non-null type android.widget.TextView"

    const/4 v6, 0x0

    if-eqz v0, :cond_6

    .line 3
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseSupportPortrait()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/jmgo/setting/data/PortraitModeData;->Companion:Lcom/jmgo/setting/data/PortraitModeData$Companion;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Lcom/jmgo/setting/data/PortraitModeData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/PortraitModeData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/PortraitModeData;->isPortraitMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v3, 0x7f0d01cb

    invoke-virtual {v0, v3, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 5
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 6
    :cond_0
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d01ca

    invoke-virtual {v0, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v2, "{\n                Layout\u2026_duv, null)\n            }"

    .line 8
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    .line 9
    :cond_1
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d015a

    invoke-virtual {v0, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v2, "{\n                Layout\u2026yout, null)\n            }"

    .line 10
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 11
    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    .line 12
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const v2, 0x7f0a055c

    .line 13
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const-string v3, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/SeekBar;

    const v3, 0x7f0a027b

    .line 14
    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Landroid/widget/TextView;

    .line 15
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getTitle()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 16
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result v6

    if-eqz v6, :cond_4

    .line 17
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TYPE_SEEK"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    sget-object v6, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v6}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasOverlap()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 18
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v6

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v7

    sub-int/2addr v6, v7

    add-int/2addr v6, v4

    invoke-virtual {v2, v6}, Landroid/widget/SeekBar;->setMax(I)V

    .line 19
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result v6

    if-eqz v6, :cond_2

    .line 20
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v6

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v7

    sub-int/2addr v6, v7

    add-int/2addr v6, v4

    invoke-virtual {v2, v6}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_1

    .line 21
    :cond_2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v4

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v6

    sub-int/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_1

    .line 22
    :cond_3
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v4

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v6

    sub-int/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 23
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v4

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v6

    sub-int/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_1

    .line 24
    :cond_4
    iget v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxValue:I

    iget v6, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    sub-int/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setMax(I)V

    .line 25
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v4

    iget v6, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    sub-int/2addr v4, v6

    invoke-virtual {v2, v4}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 26
    :goto_1
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 27
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 28
    invoke-direct {p0, p1, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->setTitleText(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/widget/TextView;)V

    .line 29
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getValue()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0a0938

    .line 30
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroid/widget/TextView;

    .line 31
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getSeekBarBeginText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 32
    :cond_5
    invoke-static {v2}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 33
    new-instance v1, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;

    invoke-direct {v1, p1, p0, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$makeItem$1;-><init>(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Lcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;)V

    invoke-virtual {v2, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    goto/16 :goto_6

    .line 34
    :cond_6
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseSupportPortrait()Z

    move-result v0

    if-eqz v0, :cond_7

    sget-object v0, Lcom/jmgo/setting/data/PortraitModeData;->Companion:Lcom/jmgo/setting/data/PortraitModeData$Companion;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Lcom/jmgo/setting/data/PortraitModeData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/PortraitModeData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/data/PortraitModeData;->isPortraitMode()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 35
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v3, 0x7f0d01c9

    invoke-virtual {v0, v3, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 36
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    .line 37
    :cond_7
    invoke-static {}, Lcom/jmgo/setting/ConfigParseKt;->parseSupportContrastAuto()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 38
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d01c8

    invoke-virtual {v0, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v2, "{\n                Layout\u2026rast, null)\n            }"

    .line 39
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    .line 40
    :cond_8
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0159

    invoke-virtual {v0, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v2, "{\n                Layout\u2026adio, null)\n            }"

    .line 41
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 42
    :goto_2
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, v5}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/TextView;

    .line 43
    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f0a0563

    .line 45
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type android.widget.RelativeLayout"

    invoke-static {v1, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/RelativeLayout;

    const-string v3, "null cannot be cast to non-null type com.jmgo.setting.widget7.RadioItem"

    .line 46
    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/jmgo/setting/widget7/RadioItem;

    const v5, 0x7f0a0564

    .line 47
    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v5, Landroid/widget/RelativeLayout;

    .line 48
    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/jmgo/setting/widget7/RadioItem;

    const v6, 0x7f0a0565

    .line 49
    invoke-virtual {v0, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v6, Landroid/widget/RelativeLayout;

    .line 50
    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Lcom/jmgo/setting/widget7/RadioItem;

    const v7, 0x7f0a0566

    .line 51
    invoke-virtual {v0, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v7

    invoke-static {v7, v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v7, Landroid/widget/RelativeLayout;

    .line 52
    invoke-static {v7, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/jmgo/setting/widget7/RadioItem;

    const/4 v2, 0x4

    new-array v3, v2, [Lcom/jmgo/setting/widget7/RadioItem;

    const/4 v8, 0x0

    aput-object v1, v3, v8

    aput-object v5, v3, v4

    const/4 v4, 0x2

    aput-object v6, v3, v4

    const/4 v4, 0x3

    aput-object v7, v3, v4

    const/4 v9, 0x0

    :goto_3
    if-ge v8, v2, :cond_9

    .line 53
    aget-object v10, v3, v8

    add-int/lit8 v11, v9, 0x1

    .line 54
    new-instance v12, Lcom/jmgo/setting/widget7/d;

    invoke-direct {v12, p1, v9, p0, v0}, Lcom/jmgo/setting/widget7/d;-><init>(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;ILcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;)V

    invoke-virtual {v10, v12}, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v8, v8, 0x1

    move v9, v11

    goto :goto_3

    .line 55
    :cond_9
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSize()I

    move-result v3

    if-ne v3, v2, :cond_a

    .line 56
    invoke-static {v7}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    .line 57
    invoke-static {v6}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    goto :goto_4

    .line 58
    :cond_a
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSize()I

    move-result v2

    if-ne v2, v4, :cond_b

    .line 59
    invoke-static {v6}, Lcom/jmgo/setting/widget/ConfigItemKt;->show(Landroid/view/View;)V

    .line 60
    :cond_b
    :goto_4
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_5

    :sswitch_0
    const-string v3, "TYPE_CONTRAST"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_5

    :sswitch_1
    const-string v3, "TYPE_COLORTEMP"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    goto/16 :goto_5

    .line 61
    :cond_c
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11020b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11020d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 63
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110210

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 64
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11020c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 65
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    goto/16 :goto_5

    :sswitch_2
    const-string v3, "TYPE_COLORRANGE"

    .line 66
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    goto/16 :goto_5

    .line 67
    :cond_d
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110447

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 68
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110448

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 69
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110446

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 70
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110445

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 71
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    goto/16 :goto_5

    :sswitch_3
    const-string v3, "TYPE_GAMMA"

    .line 72
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_e

    goto/16 :goto_5

    .line 73
    :cond_e
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11076d

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11076e

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 75
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11076c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    goto/16 :goto_5

    :sswitch_4
    const-string v3, "TYPE_NR"

    .line 77
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto/16 :goto_5

    :sswitch_5
    const-string v3, "TYPE_AUTO"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_f

    goto/16 :goto_5

    .line 78
    :cond_f
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110739

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 79
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11073a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    goto :goto_5

    :sswitch_6
    const-string v3, "TYPE_DYNAMICCONTEAST"

    .line 81
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    goto :goto_5

    .line 82
    :cond_10
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11047c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 83
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11047a

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 84
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f11047b

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 85
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f110479

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Lcom/jmgo/setting/widget7/RadioItem;->setMTitleString(Ljava/lang/String;)V

    .line 86
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    .line 87
    :goto_5
    invoke-static {v1}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 88
    invoke-static {v5}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 89
    invoke-static {v6}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    .line 90
    invoke-static {v7}, Lcom/jmgo/setting/utils/ViewExtKt;->addHoverEffect(Landroid/view/View;)V

    :goto_6
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4d455fb7 -> :sswitch_6
        -0x3938846c -> :sswitch_5
        -0x80d1b17 -> :sswitch_4
        0x12735242 -> :sswitch_3
        0x499801df -> :sswitch_2
        0x54f55ad2 -> :sswitch_1
        0x61442e67 -> :sswitch_0
    .end sparse-switch
.end method

.method private static final makeItem$lambda-2$lambda-1(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;ILcom/jmgo/setting/widget7/ScrollMixView;Landroid/view/View;Landroid/view/View;)V
    .locals 0

    const-string p4, "$item"

    invoke-static {p0, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "this$0"

    invoke-static {p2, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p4, "$view"

    invoke-static {p3, p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    .line 2
    invoke-virtual {p2, p3, p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkRadioStatus(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    .line 3
    invoke-direct {p2, p3, p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->changeRadioSelection(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    return-void
.end method

.method private final refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V
    .locals 5

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "seekbar"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "null cannot be cast to non-null type android.widget.LinearLayout"

    const/4 v2, 0x4

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    const v0, 0x7f0a0560

    .line 2
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0a055c

    .line 3
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const-string v4, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {v1, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v1, Landroid/widget/SeekBar;

    const v4, 0x7f0a027b

    .line 4
    invoke-virtual {p2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v4, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {p2, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p2, Landroid/widget/TextView;

    if-eqz p3, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    .line 5
    :goto_0
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 6
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 7
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 8
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_1

    :cond_1
    if-eqz p3, :cond_2

    const/4 v2, 0x0

    .line 9
    :cond_2
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 10
    :goto_1
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result p3

    if-eqz p3, :cond_3

    .line 11
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f11042e

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 12
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result p2

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    sub-int/2addr p2, p1

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_3

    .line 13
    :cond_3
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDarkNight()Z

    move-result p3

    if-eqz p3, :cond_4

    .line 14
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f110236

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 15
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    invoke-virtual {v1, p1}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_3

    .line 16
    :cond_4
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result p3

    if-eqz p3, :cond_5

    .line 17
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getValue()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 18
    :cond_5
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p3

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    :goto_2
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p2

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-virtual {v1, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_3

    :cond_6
    const v0, 0x7f0a0505

    .line 20
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/LinearLayout;

    if-eqz p3, :cond_7

    const/4 v2, 0x0

    .line 21
    :cond_7
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p3, :cond_8

    .line 22
    invoke-virtual {p0, p2, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkRadioStatus(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    .line 23
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result p1

    invoke-direct {p0, p2, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkSelected(Landroid/view/View;I)V

    .line 24
    :cond_8
    :goto_3
    invoke-direct {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->applyTextSkin()V

    return-void
.end method

.method private final refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V
    .locals 3

    .line 1
    invoke-virtual {p1, p3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setMaxOver(Z)V

    const v0, 0x7f0a027b

    .line 2
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a055c

    .line 3
    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v1, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {p2, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p2, Landroid/widget/SeekBar;

    if-eqz p3, :cond_0

    .line 4
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f11042e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_1

    .line 5
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result p3

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    sub-int/2addr p3, p1

    add-int/lit8 p3, p3, 0x1

    goto :goto_1

    :cond_1
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result p3

    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    sub-int/2addr p3, p1

    :goto_1
    invoke-virtual {p2, p3}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private static final refreshSeekLayout$lambda-4(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/animation/ValueAnimator;)V
    .locals 2

    const-string v0, "$item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "AutoLightReceiver"

    const-string v1, "onAnimationUpdate"

    .line 1
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2
    invoke-virtual {p2}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    const-string v0, "null cannot be cast to non-null type kotlin.Int"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    const-string v0, "selectView"

    .line 3
    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a027b

    .line 4
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    .line 5
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0a055c

    .line 6
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type android.widget.SeekBar"

    invoke-static {p0, v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p0, Landroid/widget/SeekBar;

    .line 7
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result p1

    sub-int/2addr p2, p1

    invoke-virtual {p0, p2}, Landroid/widget/SeekBar;->setProgress(I)V

    return-void
.end method

.method private final setTitleText(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/widget/TextView;)V
    .locals 0

    const/16 p1, 0x8

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method


# virtual methods
.method public _$_clearFindViewByIdCache()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->_$_findViewCache:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    return-void
.end method

.method public _$_findCachedViewById(I)Landroid/view/View;
    .locals 2
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->_$_findViewCache:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_1

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->findViewById(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :cond_1
    :goto_0
    return-object v1
.end method

.method public applySkin()V
    .locals 0

    .line 1
    invoke-super {p0}, Lskin/support/widget/SkinCompatScrollView;->applySkin()V

    .line 2
    invoke-direct {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->applyTextSkin()V

    return-void
.end method

.method public final checkRadioStatus(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V
    .locals 6
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .param p2    # Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "view"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "item"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const v0, 0x7f0a0563

    .line 1
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.widget.RelativeLayout"

    invoke-static {v0, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/RelativeLayout;

    const-string v2, "null cannot be cast to non-null type com.jmgo.setting.widget7.RadioItem"

    .line 2
    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Lcom/jmgo/setting/widget7/RadioItem;

    const v3, 0x7f0a0564

    .line 3
    invoke-virtual {p1, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    invoke-static {v3, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v3, Landroid/widget/RelativeLayout;

    .line 4
    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/jmgo/setting/widget7/RadioItem;

    const v4, 0x7f0a0565

    .line 5
    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    invoke-static {v4, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v4, Landroid/widget/RelativeLayout;

    .line 6
    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/jmgo/setting/widget7/RadioItem;

    const v5, 0x7f0a0566

    .line 7
    invoke-virtual {p1, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast p1, Landroid/widget/RelativeLayout;

    .line 8
    invoke-static {p1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget7/RadioItem;

    .line 9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "zzzzjh checkRadioStatus item = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ",,,"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;)V

    .line 10
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v1

    const/4 v2, 0x0

    const/4 v5, 0x1

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setSelected(Z)V

    .line 11
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    if-ne v0, v5, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    invoke-virtual {v3, v0}, Landroid/widget/RelativeLayout;->setSelected(Z)V

    .line 12
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {v4, v0}, Landroid/widget/RelativeLayout;->setSelected(Z)V

    .line 13
    invoke-virtual {p2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result p2

    const/4 v0, 0x3

    if-ne p2, v0, :cond_3

    const/4 v2, 0x1

    :cond_3
    invoke-virtual {p1, v2}, Landroid/widget/RelativeLayout;->setSelected(Z)V

    const/4 p1, 0x0

    .line 14
    invoke-virtual {p0, p1, p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    if-eqz p1, :cond_0

    .line 1
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->drawShadow(Landroid/graphics/Canvas;)V

    .line 2
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0
    .param p1    # Landroid/view/MotionEvent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 1
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 2
    invoke-virtual {p0}, Landroid/widget/ScrollView;->requestFocusFromTouch()Z

    :cond_0
    return p1
.end method

.method public drawShadow(Landroid/graphics/Canvas;)V
    .locals 0
    .param p1    # Landroid/graphics/Canvas;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    invoke-static {p0, p1}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->drawShadow(Lcom/jmgo/setting/utils/Shadow$Support;Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final getIndexText(I)Ljava/lang/String;
    .locals 2
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "views"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_1

    const v0, 0x7f0a027b

    .line 2
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v1

    :goto_0
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_2

    check-cast p1, Landroid/widget/TextView;

    goto :goto_1

    :cond_2
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_3

    .line 3
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_3
    return-object v1
.end method

.method public final getMaxValue()I
    .locals 1

    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxValue:I

    return v0
.end method

.method public final getMinValue()I
    .locals 1

    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    return v0
.end method

.method public final getReduceTip()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    return v0
.end method

.method public final getSelectIndex()I
    .locals 1

    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    return v0
.end method

.method public getShadow()Lcom/jmgo/setting/utils/Shadow;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->shadow:Lcom/jmgo/setting/utils/Shadow;

    return-object v0
.end method

.method public getShadowLayout()Landroid/view/ViewGroup;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/Nullable;
    .end annotation

    invoke-static {p0}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->getShadowLayout(Lcom/jmgo/setting/utils/Shadow$Support;)Landroid/view/ViewGroup;

    move-result-object v0

    return-object v0
.end method

.method public final getShowLightReduceTip()Z
    .locals 1

    iget-boolean v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    return v0
.end method

.method public final getTAG()Ljava/lang/String;
    .locals 1
    .annotation build Lorg/jetbrains/annotations/NotNull;
    .end annotation

    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method public initShadowSupport()V
    .locals 0

    invoke-static {p0}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->initShadowSupport(Lcom/jmgo/setting/utils/Shadow$Support;)V

    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Landroid/widget/ScrollView;->findFocus()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V

    .line 2
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    .line 3
    invoke-super {p0}, Landroid/widget/ScrollView;->onAttachedToWindow()V

    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    const/4 v0, 0x0

    .line 1
    invoke-virtual {p0, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setShadowView(Landroid/view/View;)V

    .line 2
    invoke-virtual {p0}, Landroid/widget/ScrollView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalFocusChangeListener(Landroid/view/ViewTreeObserver$OnGlobalFocusChangeListener;)V

    .line 3
    invoke-super {p0}, Landroid/widget/ScrollView;->onDetachedFromWindow()V

    return-void
.end method

.method protected onFocusChanged(ZILandroid/graphics/Rect;)V
    .locals 3
    .param p3    # Landroid/graphics/Rect;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 1
    invoke-virtual {p0}, Landroid/widget/ScrollView;->findFocus()Landroid/view/View;

    move-result-object v0

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "gainFocus = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v2, ", currentFocused = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollMixView ScrollMixView "

    invoke-static {v1, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3
    invoke-super {p0, p1, p2, p3}, Landroid/widget/ScrollView;->onFocusChanged(ZILandroid/graphics/Rect;)V

    return-void
.end method

.method public onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V
    .locals 2
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param
    .param p2    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 1
    invoke-static {p2, p0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_2

    .line 2
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    if-eqz p1, :cond_2

    .line 3
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v0

    const-string v1, "radio"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const-string v0, "views"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, p2

    :cond_0
    iget v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    const p2, 0x7f0a0505

    .line 5
    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    :cond_1
    const-string v0, "null cannot be cast to non-null type android.view.ViewGroup"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/view/ViewGroup;

    .line 6
    invoke-virtual {p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type com.jmgo.setting.widget7.RadioItem"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/jmgo/setting/widget7/RadioItem;

    .line 7
    invoke-virtual {p0, p1}, Lcom/jmgo/setting/widget7/ScrollMixView;->setShadowView(Landroid/view/View;)V

    return-void

    .line 8
    :cond_2
    invoke-virtual {p0, p2}, Lcom/jmgo/setting/widget7/ScrollMixView;->setShadowView(Landroid/view/View;)V

    return-void
.end method

.method public onGlobalLayout()V
    .locals 0

    invoke-static {p0}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->onGlobalLayout(Lcom/jmgo/setting/utils/Shadow$Support;)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 16
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    move-object/from16 v1, p0

    move/from16 v2, p1

    const/16 v0, 0x13

    const/16 v3, 0x14

    const/4 v4, 0x0

    if-eq v2, v0, :cond_2b

    if-eq v2, v3, :cond_2b

    .line 1
    iget-object v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getIndices(Ljava/util/Collection;)Lkotlin/ranges/IntRange;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v6, "TYPE_SEEK"

    const/4 v7, 0x0

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v8, v3

    check-cast v8, Ljava/lang/Number;

    invoke-virtual {v8}, Ljava/lang/Number;->intValue()I

    move-result v8

    iget-object v9, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v8}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    goto :goto_0

    :cond_1
    move-object v3, v7

    :goto_0
    check-cast v3, Ljava/lang/Integer;

    const/4 v0, -0x1

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_1

    :cond_2
    const/4 v3, -0x1

    :goto_1
    const/16 v8, 0xdc

    const/16 v9, 0xdd

    if-eq v3, v0, :cond_4

    .line 2
    iget v10, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    if-eq v3, v10, :cond_4

    if-eq v2, v9, :cond_3

    if-ne v2, v8, :cond_4

    :cond_3
    const/4 v10, 0x1

    goto :goto_2

    :cond_4
    const/4 v10, 0x0

    :goto_2
    if-eqz v10, :cond_5

    .line 3
    iput v3, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    .line 4
    invoke-virtual/range {p0 .. p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setSelection()V

    :cond_5
    const-string v10, "ScrollMixView"

    const-string v11, "onKeyDown"

    .line 5
    invoke-static {v10, v11}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 6
    iget-object v11, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    iget v12, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 7
    iget-object v12, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v12, :cond_6

    const-string v12, "views"

    invoke-static {v12}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v12, v7

    :cond_6
    iget v13, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v12

    .line 8
    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "item.type= "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v11, :cond_7

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v14

    goto :goto_3

    :cond_7
    move-object v14, v7

    :goto_3
    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v10, v13}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz v11, :cond_8

    .line 9
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v13

    goto :goto_4

    :cond_8
    move-object v13, v7

    :goto_4
    const-string v14, "seekbar"

    const/4 v15, 0x2

    invoke-static {v13, v14, v4, v15, v7}, Lkotlin/text/StringsKt;->equals$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v13

    const-string v14, "context"

    const/16 v7, 0x16

    const/16 v15, 0x15

    const-string v5, "selectView"

    if-eqz v13, :cond_25

    if-eq v2, v15, :cond_a

    if-eq v2, v7, :cond_a

    if-eq v3, v0, :cond_9

    if-eq v2, v9, :cond_a

    if-ne v2, v8, :cond_9

    goto :goto_5

    :cond_9
    const/4 v0, 0x0

    goto :goto_6

    :cond_a
    :goto_5
    const/4 v0, 0x1

    :goto_6
    if-eqz v0, :cond_2a

    .line 10
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 11
    sget-object v0, Lcom/jmgo/setting/module/light/LightCfg70;->Companion:Lcom/jmgo/setting/module/light/LightCfg70$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70$Companion;->isIrisDiaphragm()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 12
    iget-boolean v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    if-eqz v0, :cond_c

    if-eq v2, v15, :cond_b

    if-ne v2, v8, :cond_c

    .line 13
    :cond_b
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v13, 0x7f11036e

    invoke-virtual {v3, v13}, Landroid/content/res/Resources;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 14
    iput-boolean v4, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    :cond_c
    if-eq v2, v7, :cond_d

    if-ne v2, v9, :cond_10

    .line 15
    :cond_d
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasOverlap()Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v3

    if-ne v0, v3, :cond_10

    .line 16
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result v0

    if-nez v0, :cond_e

    .line 17
    iget-object v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->maxOverListener:Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    if-eqz v0, :cond_e

    const/4 v3, 0x1

    invoke-interface {v0, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;->onMaxOver(Z)V

    .line 18
    :cond_e
    sget-object v0, Lcom/jmgo/setting/data/video/HdrData;->Companion:Lcom/jmgo/setting/data/video/HdrData$Companion;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/data/video/HdrData$Companion;->getInstance(Landroid/content/Context;)Lcom/jmgo/setting/data/video/HdrData;

    move-result-object v0

    invoke-virtual {v0}, Lcom/jmgo/setting/base/BaseLiveData;->getData()Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v0, Lcom/jmgo/setting/data/video/HdrBean;

    invoke-virtual {v0}, Lcom/jmgo/setting/data/video/HdrBean;->getAutoColorTemp()I

    move-result v0

    const/4 v3, 0x1

    if-eq v0, v3, :cond_f

    .line 19
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v11, v12, v3}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    .line 20
    :cond_f
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_10
    if-eq v2, v15, :cond_11

    if-ne v2, v8, :cond_13

    .line 21
    :cond_11
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasOverlap()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxOver()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 22
    iget-object v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->maxOverListener:Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    if-eqz v0, :cond_12

    invoke-interface {v0, v4}, Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;->onMaxOver(Z)V

    .line 23
    :cond_12
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v11, v12, v4}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    .line 24
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 25
    :cond_13
    sget-object v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->checkMutexWithDolbyStatus(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 26
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 27
    :cond_14
    sget-object v0, Lcom/jmgo/setting/module/video/VideoPage;->Companion:Lcom/jmgo/setting/module/video/VideoPage$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/video/VideoPage$Companion;->getHasAperture()Z

    move-result v0

    if-eqz v0, :cond_19

    .line 28
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getInstance(Landroid/content/Context;)Lcom/jmgo/systemlibrary/projector/ApiDlpManager;

    move-result-object v0

    .line 29
    iget-object v14, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG:Ljava/lang/String;

    .line 30
    iget-object v3, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_DEFAULT:Ljava/lang/String;

    .line 31
    iget-object v13, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->APERTURE_BRIGHTNESS_LIMIT_CONFIG_TYPE:Ljava/lang/String;

    .line 32
    invoke-virtual {v0, v14, v3, v13}, Lcom/jmgo/systemlibrary/projector/ApiDlpManager;->getProjectConfig(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "projectConfig"

    .line 33
    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_15

    const/4 v3, 0x1

    goto :goto_7

    :cond_15
    const/4 v3, 0x0

    :goto_7
    if-eqz v3, :cond_17

    .line 34
    :try_start_0
    iget-object v3, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "projectConfig = "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "[]"

    .line 35
    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v3, v13}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_16

    const/16 v3, 0x63

    const/high16 v13, 0x42c60000    # 99.0f

    goto :goto_a

    .line 36
    :cond_16
    sget-object v3, Lcom/jmgo/setting/utils/SystemUtil;->INSTANCE:Lcom/jmgo/setting/utils/SystemUtil;

    invoke-virtual {v3, v0}, Lcom/jmgo/setting/utils/SystemUtil;->parseDeepToStringTo2DArray(Ljava/lang/String;)[[D

    move-result-object v0

    .line 37
    aget-object v3, v0, v4

    const/4 v13, 0x1

    aget-wide v8, v3, v13

    double-to-int v3, v8

    div-int/lit8 v3, v3, 0xb
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    add-int/2addr v3, v13

    .line 38
    :try_start_1
    aget-object v0, v0, v4

    aget-wide v8, v0, v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    double-to-float v13, v8

    goto :goto_a

    :catch_0
    move-exception v0

    goto :goto_8

    :catch_1
    move-exception v0

    const/4 v3, 0x7

    .line 39
    :goto_8
    iget-object v4, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "get defaultLight e = "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9

    :cond_17
    const/4 v3, 0x7

    :goto_9
    const v13, 0x409fae14    # 4.99f

    .line 40
    :goto_a
    iget-object v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "defaultLight = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "   defaultAperIndex = "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 41
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    const/4 v4, 0x1

    add-int/2addr v0, v4

    if-le v0, v3, :cond_19

    if-eq v2, v7, :cond_18

    const/16 v3, 0xdd

    if-ne v2, v3, :cond_19

    .line 42
    :cond_18
    invoke-direct {v1, v13}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkAperture(F)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 43
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 44
    :cond_19
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result v0

    if-eqz v0, :cond_1d

    if-eq v2, v15, :cond_1a

    const/16 v3, 0xdc

    if-ne v2, v3, :cond_1b

    .line 45
    :cond_1a
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v3

    if-le v0, v3, :cond_1b

    .line 46
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getStep()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    :cond_1b
    if-eq v2, v7, :cond_1c

    const/16 v3, 0xdd

    if-ne v2, v3, :cond_21

    .line 47
    :cond_1c
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMaxV()I

    move-result v3

    if-ge v0, v3, :cond_21

    .line 48
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getStep()I

    move-result v3

    add-int/2addr v0, v3

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    goto :goto_b

    :cond_1d
    if-eq v2, v15, :cond_1e

    const/16 v3, 0xdc

    if-ne v2, v3, :cond_1f

    .line 49
    :cond_1e
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    iget v3, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    if-le v0, v3, :cond_1f

    .line 50
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getStep()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    :cond_1f
    if-eq v2, v7, :cond_20

    const/16 v3, 0xdd

    if-ne v2, v3, :cond_21

    .line 51
    :cond_20
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    iget v3, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->maxValue:I

    if-ge v0, v3, :cond_21

    .line 52
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getStep()I

    move-result v3

    add-int/2addr v0, v3

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 53
    :cond_21
    :goto_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "index= "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 54
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result v0

    const-string v3, "null cannot be cast to non-null type android.widget.SeekBar"

    const v4, 0x7f0a055c

    if-eqz v0, :cond_22

    .line 55
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/SeekBar;

    .line 57
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v3

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_c

    .line 58
    :cond_22
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    invoke-virtual {v12, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/SeekBar;

    .line 60
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v3

    iget v4, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    sub-int/2addr v3, v4

    invoke-virtual {v0, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 61
    :goto_c
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v0

    const v3, 0x7f0a027b

    const-string v4, "null cannot be cast to non-null type android.widget.TextView"

    if-eqz v0, :cond_23

    const v0, 0x7f0a0633

    .line 62
    invoke-virtual {v12, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    .line 63
    invoke-direct {v1, v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setTitleText(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/widget/TextView;)V

    goto :goto_d

    .line 64
    :cond_23
    invoke-virtual {v12, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    .line 65
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    :goto_d
    sget-object v0, Lcom/jmgo/setting/module/light/LightCfg70;->Companion:Lcom/jmgo/setting/module/light/LightCfg70$Companion;

    invoke-virtual {v0}, Lcom/jmgo/setting/module/light/LightCfg70$Companion;->getSupportDNight()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_24

    .line 67
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v5

    if-ne v0, v5, :cond_24

    .line 68
    invoke-virtual {v12, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v4}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    check-cast v0, Landroid/widget/TextView;

    .line 69
    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f110236

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x1

    .line 70
    invoke-virtual {v11, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setDarkNight(Z)V

    .line 71
    :cond_24
    iget-object v0, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->seekbarChangeListener:Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;

    if-eqz v0, :cond_2a

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v3

    invoke-interface {v0, v11, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;->onSeekbarChange(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;I)V

    goto :goto_f

    :cond_25
    if-eqz v11, :cond_26

    .line 72
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getUiType()Ljava/lang/String;

    move-result-object v3

    goto :goto_e

    :cond_26
    const/4 v3, 0x0

    :goto_e
    const-string v6, "radio"

    const/4 v8, 0x2

    const/4 v9, 0x0

    invoke-static {v3, v6, v4, v8, v9}, Lkotlin/text/StringsKt;->equals$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2a

    if-ne v2, v15, :cond_27

    .line 73
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v3

    if-lez v3, :cond_27

    .line 74
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v11, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    .line 75
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v12, v11}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkRadioStatus(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    goto :goto_f

    :cond_27
    if-ne v2, v7, :cond_28

    .line 76
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSize()I

    move-result v3

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    if-ge v0, v3, :cond_28

    .line 77
    invoke-virtual {v11}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getRadioSelection()I

    move-result v0

    add-int/2addr v0, v4

    invoke-virtual {v11, v0}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    .line 78
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v12, v11}, Lcom/jmgo/setting/widget7/ScrollMixView;->checkRadioStatus(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    goto :goto_f

    :cond_28
    const/16 v0, 0x17

    if-ne v2, v0, :cond_2a

    if-eqz v11, :cond_2a

    .line 79
    sget-object v0, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->INSTANCE:Lcom/jmgo/setting/mutex/GlobalDimmingMutex;

    invoke-virtual/range {p0 .. p0}, Landroid/widget/ScrollView;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v14}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Lcom/jmgo/setting/mutex/GlobalDimmingMutex;->checkMutexWithDolbyStatus(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_29

    .line 80
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 81
    :cond_29
    invoke-static {v12, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v12, v11}, Lcom/jmgo/setting/widget7/ScrollMixView;->changeRadioSelection(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    .line 82
    :cond_2a
    :goto_f
    invoke-super/range {p0 .. p2}, Landroid/widget/ScrollView;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    :cond_2b
    if-ne v2, v3, :cond_2c

    const/4 v4, 0x1

    .line 83
    :cond_2c
    iput-boolean v4, v1, Lcom/jmgo/setting/widget7/ScrollMixView;->isDown:Z

    const/4 v2, 0x1

    return v2
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 3
    .param p2    # Landroid/view/KeyEvent;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    const-string v0, "ScrollMixView"

    const-string v1, "onKeyUp"

    .line 1
    invoke-static {v0, v1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x13

    const/4 v2, 0x1

    if-eq p1, v1, :cond_2

    const/16 v1, 0x14

    if-eq p1, v1, :cond_0

    .line 2
    invoke-super {p0, p1, p2}, Landroid/widget/ScrollView;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    const-string p1, "KEYCODE_DPAD_DOWN"

    .line 3
    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4
    iget-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    add-int/lit8 v0, p2, 0x1

    if-le p1, v0, :cond_1

    add-int/2addr p2, v2

    .line 5
    iput p2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    .line 6
    invoke-virtual {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setSelection()V

    :cond_1
    return v2

    :cond_2
    const-string p1, "KEYCODE_DPAD_UP"

    .line 7
    invoke-static {v0, p1}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    iget p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    if-lez p1, :cond_3

    add-int/lit8 p1, p1, -0x1

    .line 9
    iput p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    .line 10
    invoke-virtual {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->setSelection()V

    :cond_3
    return v2
.end method

.method public final refreshLightLayout(Lcom/jmgo/setting/data/light/LightData;)V
    .locals 7
    .param p1    # Lcom/jmgo/setting/data/light/LightData;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p1}, Lcom/jmgo/setting/data/light/LightData;->getLightData()Lcom/jmgo/setting/data/light/LightBean;

    move-result-object p1

    invoke-virtual {p1}, Lcom/jmgo/setting/data/light/LightBean;->getOverlap()I

    move-result p1

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ltz v0, :cond_2

    const/4 v2, 0x0

    .line 3
    :goto_0
    iget-object v3, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v3, :cond_0

    const-string v3, "views"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_0
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 4
    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "items[i]"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 5
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v5

    const-string v6, "TYPE_SEEK"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    if-ne p1, v1, :cond_1

    const-string v5, "selectview"

    .line 6
    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4, v3, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshOverMaxLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    :cond_1
    if-eq v2, v0, :cond_2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public final refreshPicture(Lcom/jmgo/setting/module/video/VideoLiveData;)V
    .locals 8
    .param p1    # Lcom/jmgo/setting/module/video/VideoLiveData;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "videoLiveData"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_b

    .line 2
    iget-object v3, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v3, :cond_0

    const-string v3, "views"

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v3, 0x0

    :cond_0
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 3
    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "items[i]"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 4
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v6

    const/4 v7, 0x1

    sparse-switch v6, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v6, "TYPE_CONTRAST"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto/16 :goto_1

    .line 5
    :cond_1
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getContrast()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    goto/16 :goto_1

    :sswitch_1
    const-string v6, "TYPE_COLORTEMP"

    .line 6
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    goto/16 :goto_1

    .line 7
    :cond_2
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getColorTemp()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 8
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    goto/16 :goto_1

    :sswitch_2
    const-string v6, "TYPE_COLORRANGE"

    .line 9
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto/16 :goto_1

    .line 10
    :cond_3
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getColorRange()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 11
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    goto/16 :goto_1

    :sswitch_3
    const-string v6, "TYPE_GAMMA"

    .line 12
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto/16 :goto_1

    .line 13
    :cond_4
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getGamma()I

    move-result v5

    sub-int/2addr v5, v7

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 14
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    goto/16 :goto_1

    :sswitch_4
    const-string v6, "TYPE_NR"

    .line 15
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto/16 :goto_1

    .line 16
    :cond_5
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getNr()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 17
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    goto :goto_1

    :sswitch_5
    const-string v6, "TYPE_SATURARION"

    .line 18
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    .line 19
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getSaturarion()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    goto :goto_1

    :sswitch_6
    const-string v6, "TYPE_BLACK_SCALE"

    .line 20
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_1

    .line 21
    :cond_6
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getBrightness()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    goto :goto_1

    :sswitch_7
    const-string v6, "TYPE_DYNAMICCONTEAST"

    .line 22
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    goto :goto_1

    .line 23
    :cond_7
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getDynamicCon()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 24
    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setRadioSelection(I)V

    goto :goto_1

    :sswitch_8
    const-string v6, "TYPE_SHARPNESS"

    .line 25
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    goto :goto_1

    .line 26
    :cond_8
    invoke-virtual {p1}, Lcom/jmgo/setting/module/video/VideoLiveData;->getVideoData()Lcom/jmgo/setting/module/video/VideoData;

    move-result-object v5

    invoke-virtual {v5}, Lcom/jmgo/setting/module/video/VideoData;->getSharpness()I

    move-result v5

    invoke-virtual {v4, v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 27
    :cond_9
    :goto_1
    iget v5, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    const-string v6, "view"

    if-ne v2, v5, :cond_a

    .line 28
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4, v3, v7}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    goto :goto_2

    .line 29
    :cond_a
    invoke-static {v3, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v4, v3, v1}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_b
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x7ed0d9a4 -> :sswitch_8
        -0x4d455fb7 -> :sswitch_7
        -0x20fbb8bb -> :sswitch_6
        -0x12081ac7 -> :sswitch_5
        -0x80d1b17 -> :sswitch_4
        0x12735242 -> :sswitch_3
        0x499801df -> :sswitch_2
        0x54f55ad2 -> :sswitch_1
        0x61442e67 -> :sswitch_0
    .end sparse-switch
.end method

.method public final refreshSeekBar([I)V
    .locals 8
    .param p1    # [I
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "value"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_6

    .line 2
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    aget v3, p1, v1

    invoke-virtual {v2, v3}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 3
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getDuv()Z

    move-result v2

    const-string v3, "null cannot be cast to non-null type android.widget.TextView"

    const/4 v4, 0x0

    const-string v5, "views"

    if-nez v2, :cond_1

    .line 4
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v2, :cond_0

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v4

    :cond_0
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    const v6, 0x7f0a027b

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/TextView;

    .line 5
    aget v3, p1, v1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 6
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 7
    :cond_1
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    const-string v6, "items[i]"

    invoke-static {v2, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    iget-object v6, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v6, :cond_2

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v4

    :cond_2
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    const v7, 0x7f0a0633

    invoke-virtual {v6, v7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v6

    invoke-static {v6, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Landroid/widget/TextView;

    invoke-direct {p0, v2, v6}, Lcom/jmgo/setting/widget7/ScrollMixView;->setTitleText(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/widget/TextView;)V

    .line 8
    :goto_1
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v2}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getAdjust()Z

    move-result v2

    const-string v3, "null cannot be cast to non-null type android.widget.SeekBar"

    const v6, 0x7f0a055c

    if-eqz v2, :cond_4

    .line 9
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v2, :cond_3

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    move-object v4, v2

    :goto_2
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/SeekBar;

    .line 10
    aget v3, p1, v1

    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    invoke-virtual {v4}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getMinV()I

    move-result v4

    sub-int/2addr v3, v4

    .line 11
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    goto :goto_4

    .line 12
    :cond_4
    iget-object v2, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v2, :cond_5

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    move-object v4, v2

    :goto_3
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v6}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Landroid/widget/SeekBar;

    .line 13
    aget v3, p1, v1

    iget v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    sub-int/2addr v3, v4

    .line 14
    invoke-virtual {v2, v3}, Landroid/widget/SeekBar;->setProgress(I)V

    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_6
    return-void
.end method

.method public final refreshSeekLayout(I)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ltz v0, :cond_2

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 2
    :goto_0
    iget-object v4, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v4, :cond_0

    const-string v4, "views"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v4, 0x0

    :cond_0
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    .line 3
    iget-object v5, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    const-string v6, "items[i]"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 4
    invoke-virtual {v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getType()Ljava/lang/String;

    move-result-object v6

    const-string v7, "TYPE_SEEK"

    invoke-static {v6, v7}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    const/4 v6, 0x2

    new-array v6, v6, [I

    .line 5
    invoke-virtual {v5}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->getIndex()I

    move-result v7

    aput v7, v6, v2

    aput p1, v6, v1

    invoke-static {v6}, Landroid/animation/ValueAnimator;->ofInt([I)Landroid/animation/ValueAnimator;

    move-result-object v6

    const-wide/16 v7, 0x12c

    .line 6
    invoke-virtual {v6, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 7
    new-instance v7, Lcom/jmgo/setting/widget7/c;

    invoke-direct {v7, v4, v5}, Lcom/jmgo/setting/widget7/c;-><init>(Landroid/view/View;Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;)V

    invoke-virtual {v6, v7}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 8
    invoke-virtual {v5, p1}, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;->setIndex(I)V

    .line 9
    invoke-virtual {v6}, Landroid/animation/ValueAnimator;->start()V

    :cond_1
    if-eq v3, v0, :cond_2

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public setDrawShadow(Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->setDrawShadow(Lcom/jmgo/setting/utils/Shadow$Support;Z)V

    return-void
.end method

.method public final setItems(Ljava/util/List;)V
    .locals 1
    .param p1    # Ljava/util/List;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;",
            ">;)V"
        }
    .end annotation

    const-string v0, "data"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 2
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 3
    invoke-direct {p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->initData()V

    return-void
.end method

.method public final setMaxOverListener(Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;)V
    .locals 1
    .param p1    # Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "onMaxOverListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxOverListener:Lcom/jmgo/setting/widget7/ScrollMixView$MaxOverListener;

    return-void
.end method

.method public final setMaxValue(I)V
    .locals 0

    iput p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->maxValue:I

    return-void
.end method

.method public final setMinValue(I)V
    .locals 0

    iput p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->minValue:I

    return-void
.end method

.method public final setOnSeekbarChangeListener(Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;)V
    .locals 1
    .param p1    # Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;
        .annotation build Lorg/jetbrains/annotations/NotNull;
        .end annotation
    .end param

    const-string v0, "onSeekbarChangeListener"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->seekbarChangeListener:Lcom/jmgo/setting/widget7/ScrollMixView$OnSeekbarChangeListener;

    return-void
.end method

.method public final setSelectIndex(I)V
    .locals 0

    iput p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    return-void
.end method

.method public final setSelection()V
    .locals 10

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "setSelection position = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ScrollMixView"

    invoke-static {v1, v0}, Lcom/jmgo/setting/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    if-ltz v0, :cond_5

    iget-object v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-le v0, v1, :cond_0

    goto :goto_2

    .line 3
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    const-string v1, "views"

    const/4 v3, 0x0

    if-nez v0, :cond_1

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v3

    :cond_1
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_4

    .line 4
    iget-object v6, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->views:Landroid/widget/LinearLayout;

    if-nez v6, :cond_2

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v3

    :cond_2
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 5
    iget-object v7, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->items:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    const-string v8, "items[i]"

    invoke-static {v7, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;

    .line 6
    iget v8, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    const-string v9, "view"

    if-ne v5, v8, :cond_3

    .line 7
    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v7, v6, v2}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    goto :goto_1

    .line 8
    :cond_3
    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v7, v6, v4}, Lcom/jmgo/setting/widget7/ScrollMixView;->refreshItemLayout(Lcom/jmgo/setting/widget7/ScrollMixView$ScrollMixItem;Landroid/view/View;Z)V

    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 9
    :cond_4
    iget v0, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->selectIndex:I

    sub-int/2addr v0, v2

    iget v1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->itemHeight:I

    mul-int v0, v0, v1

    invoke-virtual {p0, v4, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 10
    invoke-virtual {p0, v3, p0}, Lcom/jmgo/setting/widget7/ScrollMixView;->onGlobalFocusChanged(Landroid/view/View;Landroid/view/View;)V

    :cond_5
    :goto_2
    return-void
.end method

.method public setShadowView(Landroid/view/View;)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 1
    invoke-static {p0, p1}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->setShadowView(Lcom/jmgo/setting/utils/Shadow$Support;Landroid/view/View;)V

    return-void
.end method

.method public setShadowView(Landroid/view/View;F)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 2
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->setShadowView(Lcom/jmgo/setting/utils/Shadow$Support;Landroid/view/View;F)V

    return-void
.end method

.method public setShadowView(Landroid/view/View;FFF)V
    .locals 0
    .param p1    # Landroid/view/View;
        .annotation build Lorg/jetbrains/annotations/Nullable;
        .end annotation
    .end param

    .line 3
    invoke-static {p0, p1, p2, p3, p4}, Lcom/jmgo/setting/utils/Shadow$Support$DefaultImpls;->setShadowView(Lcom/jmgo/setting/utils/Shadow$Support;Landroid/view/View;FFF)V

    return-void
.end method

.method public final setShowLightReduceTip(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/jmgo/setting/widget7/ScrollMixView;->showLightReduceTip:Z

    return-void
.end method
