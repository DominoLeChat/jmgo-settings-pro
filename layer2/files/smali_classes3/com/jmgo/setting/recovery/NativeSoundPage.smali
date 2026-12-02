.class public final Lcom/jmgo/setting/recovery/NativeSoundPage;
.super Landroid/widget/PopupWindow;
.source "NativeSoundPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "JMGO_NATIVE_SOUND_PAGE"


# instance fields
.field private final c:Landroid/content/Context;

.field private callback:Landroid/widget/PopupWindow$OnDismissListener;

.field private final content:Landroid/view/View;

.field private final host:Landroid/widget/FrameLayout;

.field private final oldWidth:I

.field private final previousFocus:Landroid/view/View;

.field private final previousLayout:Landroid/widget/FrameLayout$LayoutParams;

.field private final previousPage:Landroid/view/View;

.field private shown:Z


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/view/View;I)V
    .locals 0

    .line 103
    invoke-direct {p0}, Landroid/widget/PopupWindow;-><init>()V

    .line 104
    iput-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->c:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousPage:Landroid/view/View;

    .line 105
    iput-object p4, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousLayout:Landroid/widget/FrameLayout$LayoutParams;

    iput-object p5, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->content:Landroid/view/View;

    .line 106
    iput-object p6, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    iput p7, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->oldWidth:I

    .line 107
    new-instance p1, Lcom/jmgo/setting/recovery/NativeSoundPage$1;

    invoke-direct {p1, p0, p2}, Lcom/jmgo/setting/recovery/NativeSoundPage$1;-><init>(Lcom/jmgo/setting/recovery/NativeSoundPage;Landroid/widget/FrameLayout;)V

    invoke-virtual {p5, p1}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 118
    return-void
.end method

.method static synthetic access$000(Lcom/jmgo/setting/recovery/NativeSoundPage;)Z
    .locals 0

    .line 21
    iget-boolean p0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    return p0
.end method

.method static synthetic access$002(Lcom/jmgo/setting/recovery/NativeSoundPage;Z)Z
    .locals 0

    .line 21
    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    return p1
.end method

.method static synthetic access$100(Lcom/jmgo/setting/recovery/NativeSoundPage;)I
    .locals 0

    .line 21
    iget p0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->oldWidth:I

    return p0
.end method

.method static synthetic access$200(Lcom/jmgo/setting/recovery/NativeSoundPage;)Landroid/widget/PopupWindow$OnDismissListener;
    .locals 0

    .line 21
    iget-object p0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->callback:Landroid/widget/PopupWindow$OnDismissListener;

    return-object p0
.end method

.method static synthetic lambda$open$0(Landroid/content/Context;)V
    .locals 0

    .line 87
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeSoundHint;->hide(Landroid/content/Context;)V

    return-void
.end method

.method public static open(Landroid/content/Context;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)Lcom/jmgo/setting/recovery/NativeSoundPage;
    .locals 11

    .line 54
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 56
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 57
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 56
    const-string v2, "second_container"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 58
    invoke-virtual {p1}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 59
    instance-of v1, v0, Landroid/widget/FrameLayout;

    if-eqz v1, :cond_2

    .line 61
    move-object v4, v0

    check-cast v4, Landroid/widget/FrameLayout;

    .line 62
    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 65
    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    .line 66
    if-eqz v10, :cond_0

    invoke-static {p1, v10}, Lcom/jmgo/setting/recovery/NativeSoundPage;->within(Landroid/view/View;Landroid/view/View;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 69
    new-instance p1, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;

    invoke-direct {p1, p0}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;-><init>(Landroid/content/Context;)V

    .line 70
    invoke-virtual {p1, v1}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->setFillViewport(Z)V

    .line 71
    invoke-virtual {p1, v1}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->setVerticalScrollBarEnabled(Z)V

    .line 72
    const/4 v2, 0x2

    invoke-virtual {p1, v2}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->setOverScrollMode(I)V

    .line 73
    invoke-virtual {p1, v0}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->setBackgroundColor(I)V

    .line 74
    invoke-virtual {p2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 75
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v3, -0x1

    invoke-direct {v0, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, p2, v0}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 76
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    .line 77
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    invoke-direct {v6, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    .line 78
    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 79
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    invoke-static {p0, v4, p4}, Lcom/jmgo/setting/recovery/NativePaneWidth;->expand(Landroid/content/Context;Landroid/view/View;I)I

    move-result p2

    .line 82
    new-instance v0, Lcom/jmgo/setting/recovery/NativeSoundPage;

    move-object v2, v0

    move-object v3, p0

    move-object v5, v10

    move-object v7, p1

    move-object v8, p3

    move v9, p2

    invoke-direct/range {v2 .. v9}, Lcom/jmgo/setting/recovery/NativeSoundPage;-><init>(Landroid/content/Context;Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/view/View;I)V

    .line 84
    iput-object v0, p1, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->owner:Lcom/jmgo/setting/recovery/NativeSoundPage;

    .line 85
    iput-boolean v1, v0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    .line 86
    invoke-static {p0}, Lcom/jmgo/setting/recovery/NativeSoundHint;->hide(Landroid/content/Context;)V

    .line 87
    new-instance p3, Lcom/jmgo/setting/recovery/NativeSoundPage$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0}, Lcom/jmgo/setting/recovery/NativeSoundPage$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x3c

    invoke-virtual {p1, p3, v1, v2}, Lcom/jmgo/setting/recovery/NativeSoundPage$KeyRouter;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 88
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "OPEN_NATIVE_SUBPAGE requested="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " oldWidth="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " page="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 89
    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 88
    const-string p1, "JMGO_NATIVE_SOUND_PAGE"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 90
    return-object v0

    .line 67
    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Sound row outside native pane"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 63
    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Native second pane childCount="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    .line 64
    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 60
    :cond_2
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Native second pane absent"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 55
    :cond_3
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Sound anchor detached"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static within(Landroid/view/View;Landroid/view/View;)Z
    .locals 1

    .line 93
    nop

    .line 94
    :goto_0
    if-eqz p0, :cond_2

    .line 95
    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    return p0

    .line 96
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    .line 97
    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/view/View;

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    .line 98
    :goto_1
    goto :goto_0

    .line 99
    :cond_2
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public dismiss()V
    .locals 4

    .line 124
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    if-nez v0, :cond_0

    return-void

    .line 125
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    .line 126
    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->content:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v2, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    if-ne v1, v2, :cond_1

    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->content:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 127
    :cond_1
    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousPage:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_2

    .line 128
    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousPage:Landroid/view/View;

    iget-object v3, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousLayout:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    iget-object v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousPage:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 131
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->host:Landroid/widget/FrameLayout;

    iget v1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->oldWidth:I

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/NativePaneWidth;->restore(Landroid/view/View;I)V

    .line 132
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->callback:Landroid/widget/PopupWindow$OnDismissListener;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->callback:Landroid/widget/PopupWindow$OnDismissListener;

    invoke-interface {v0}, Landroid/widget/PopupWindow$OnDismissListener;->onDismiss()V

    .line 133
    :cond_3
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    if-eqz v0, :cond_4

    .line 134
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    new-instance v1, Lcom/jmgo/setting/recovery/NativeSoundPage$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/jmgo/setting/recovery/NativeSoundPage$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/NativeSoundPage;)V

    const-wide/16 v2, 0x41

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 139
    :cond_4
    const-string v0, "JMGO_NATIVE_SOUND_PAGE"

    const-string v1, "CLOSE_NATIVE_SUBPAGE"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 140
    return-void
.end method

.method public isShowing()Z
    .locals 1

    .line 122
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->shown:Z

    return v0
.end method

.method synthetic lambda$dismiss$1$com-jmgo-setting-recovery-NativeSoundPage()V
    .locals 1

    .line 135
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 136
    iget-object v0, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->previousFocus:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 137
    :cond_0
    return-void
.end method

.method public setOnDismissListener(Landroid/widget/PopupWindow$OnDismissListener;)V
    .locals 0

    .line 120
    iput-object p1, p0, Lcom/jmgo/setting/recovery/NativeSoundPage;->callback:Landroid/widget/PopupWindow$OnDismissListener;

    .line 121
    return-void
.end method
