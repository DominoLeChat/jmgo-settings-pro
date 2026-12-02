.class public final synthetic Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/jmgo/setting/recovery/RemoteCompactPicker$Selection;


# instance fields
.field public final synthetic f$0:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final select(Ljava/lang/String;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/jmgo/setting/recovery/RemoteKeyBridge$$ExternalSyntheticLambda4;->f$0:Ljava/lang/Object;

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/RemoteKeyBridge;->lambda$showPicker$3(Ljava/lang/Object;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
