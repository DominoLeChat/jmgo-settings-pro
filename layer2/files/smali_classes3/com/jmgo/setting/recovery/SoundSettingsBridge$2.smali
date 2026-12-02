.class Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;
.super Ljava/lang/Object;
.source "SoundSettingsBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/SoundSettingsBridge;->showAiDialogue(Landroid/content/Context;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$busy:[Z

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$desired:[I

.field final synthetic val$generation:I

.field final synthetic val$known:[Z

.field final synthetic val$manualPrefs:Landroid/content/SharedPreferences;

.field final synthetic val$manualSaved:[I

.field final synthetic val$pop:[Landroid/widget/PopupWindow;

.field final synthetic val$revision:[I


# direct methods
.method constructor <init>(I[I[Landroid/widget/PopupWindow;[Z[ILandroid/content/Context;Landroid/content/SharedPreferences;[I[Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 716
    iput p1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$generation:I

    iput-object p2, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$revision:[I

    iput-object p3, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$pop:[Landroid/widget/PopupWindow;

    iput-object p4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$busy:[Z

    iput-object p5, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$desired:[I

    iput-object p6, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$ctx:Landroid/content/Context;

    iput-object p7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$manualPrefs:Landroid/content/SharedPreferences;

    iput-object p8, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$manualSaved:[I

    iput-object p9, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$known:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$run$0([ZZ[III[ZLandroid/content/Context;)V
    .locals 2

    .line 736
    const/4 v0, 0x0

    aput-boolean v0, p0, v0

    .line 737
    const-string p0, "/"

    const-string v1, "JMGO_EQ_UI"

    if-eqz p1, :cond_0

    .line 738
    aput p3, p2, v0

    const/4 p1, 0x1

    aput p4, p2, p1

    .line 739
    aput-boolean p1, p5, v0

    .line 740
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AI_MANUAL_LIVE_SAVED "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 742
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "AI_MANUAL_LIVE_APPLY_FAILED "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 743
    sget-object p0, Lcom/jmgo/setting/plus/Tr;->s689:Ljava/lang/String;

    invoke-static {p6, p0}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 745
    :goto_0
    return-void
.end method

.method static synthetic lambda$run$1(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[Z)V
    .locals 9

    .line 731
    invoke-static {p0, p1, p2}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->access$200(Landroid/content/Context;II)Z

    move-result v0

    .line 732
    if-eqz v0, :cond_0

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "saved"

    const/4 v1, 0x1

    invoke-interface {p3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 733
    const-string v0, "voice"

    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "accomp"

    invoke-interface {p3, v0, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    move v3, v0

    goto :goto_0

    .line 732
    :cond_0
    move v3, v0

    .line 734
    :goto_0
    nop

    .line 735
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->access$000()Landroid/os/Handler;

    move-result-object p3

    new-instance v0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda0;

    move-object v1, v0

    move-object v2, p4

    move-object v4, p5

    move v5, p1

    move v6, p2

    move-object v7, p6

    move-object v8, p0

    invoke-direct/range {v1 .. v8}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda0;-><init>([ZZ[III[ZLandroid/content/Context;)V

    invoke-virtual {p3, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 746
    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 718
    iget v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$generation:I

    iget-object v1, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$revision:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    if-ne v0, v1, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$pop:[Landroid/widget/PopupWindow;

    aget-object v0, v0, v2

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$pop:[Landroid/widget/PopupWindow;

    aget-object v0, v0, v2

    .line 719
    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 720
    :cond_0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$busy:[Z

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_1

    .line 721
    invoke-static {}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->access$000()Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x82

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 722
    return-void

    .line 724
    :cond_1
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$desired:[I

    aget v5, v0, v2

    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$desired:[I

    const/4 v1, 0x1

    aget v6, v0, v1

    .line 725
    add-int v0, v5, v6

    if-nez v0, :cond_2

    .line 726
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$ctx:Landroid/content/Context;

    sget-object v1, Lcom/jmgo/setting/plus/Tr;->s690:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/SoundSettingsBridge;->access$100(Landroid/content/Context;Ljava/lang/String;)V

    .line 727
    return-void

    .line 729
    :cond_2
    iget-object v0, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$busy:[Z

    aput-boolean v1, v0, v2

    .line 730
    new-instance v0, Ljava/lang/Thread;

    iget-object v4, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$manualPrefs:Landroid/content/SharedPreferences;

    iget-object v8, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$busy:[Z

    iget-object v9, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$manualSaved:[I

    iget-object v10, p0, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2;->val$known:[Z

    new-instance v1, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;

    move-object v3, v1

    invoke-direct/range {v3 .. v10}, Lcom/jmgo/setting/recovery/SoundSettingsBridge$2$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;IILandroid/content/SharedPreferences;[Z[I[Z)V

    const-string v2, "JMGO-Dialogue-Live-Mix"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 746
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 747
    return-void

    .line 719
    :cond_3
    :goto_0
    return-void
.end method
