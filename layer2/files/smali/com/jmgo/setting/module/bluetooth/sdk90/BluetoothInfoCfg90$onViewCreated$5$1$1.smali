.class public final Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;
.super Ljava/lang/Object;
.source "BluetoothInfoCfg90.kt"

# interfaces
.implements Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5;->invoke(Lcom/jmgo/setting/widget/ConfigItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0013\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0008\u0010\u0002\u001a\u00020\u0003H\u0016J\u0008\u0010\u0004\u001a\u00020\u0003H\u0016\u00a8\u0006\u0005"
    }
    d2 = {
        "com/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1",
        "Lcom/jmgo/setting/widget/CommonDialog$DialogClickListen;",
        "onCancelClick",
        "",
        "onOkClick",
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
.field final synthetic $device:Lcom/jmgo/android90library/bluetooth/CachedBluetoothDevice;

.field final synthetic $this_run:Lcom/jmgo/setting/widget/CommonDialog;

.field final synthetic this$0:Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/widget/CommonDialog;Lcom/jmgo/android90library/bluetooth/CachedBluetoothDevice;Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90;)V
    .locals 0

    iput-object p1, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    iput-object p2, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->$device:Lcom/jmgo/android90library/bluetooth/CachedBluetoothDevice;

    iput-object p3, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->this$0:Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancelClick()V
    .locals 1

    iget-object v0, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    return-void
.end method

.method public onOkClick()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->$this_run:Lcom/jmgo/setting/widget/CommonDialog;

    invoke-virtual {v0}, Lcom/jmgo/setting/widget/CommonDialog;->dismiss()V

    .line 2
    invoke-static {}, Lkotlinx/coroutines/CoroutineScopeKt;->MainScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v1

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v2

    new-instance v4, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1$onOkClick$1;

    iget-object v0, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->$device:Lcom/jmgo/android90library/bluetooth/CachedBluetoothDevice;

    iget-object v3, p0, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1;->this$0:Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v3, v5}, Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90$onViewCreated$5$1$1$onOkClick$1;-><init>(Lcom/jmgo/android90library/bluetooth/CachedBluetoothDevice;Lcom/jmgo/setting/module/bluetooth/sdk90/BluetoothInfoCfg90;Lkotlin/coroutines/Continuation;)V

    const/4 v3, 0x0

    const/4 v5, 0x2

    const/4 v6, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method
