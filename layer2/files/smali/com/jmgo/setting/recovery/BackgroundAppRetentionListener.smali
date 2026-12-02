.class final Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;
.super Lkotlin/jvm/internal/Lambda;
.source "BackgroundAppRetentionListener.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/jmgo/setting/widget/ConfigItem;

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;->invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(Lcom/jmgo/setting/widget/ConfigItem;Z)V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/recovery/BackgroundAppRetentionListener;->context:Landroid/content/Context;

    invoke-static {v0, p1, p2}, Lcom/jmgo/setting/recovery/BackgroundAppRetentionController;->apply(Landroid/content/Context;Lcom/jmgo/setting/widget/ConfigItem;Z)V

    return-void
.end method
