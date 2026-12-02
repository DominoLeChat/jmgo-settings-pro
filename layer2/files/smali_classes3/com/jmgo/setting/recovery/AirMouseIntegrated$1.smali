.class Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;
.super Landroid/bluetooth/BluetoothGattCallback;
.source "AirMouseIntegrated.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/AirMouseIntegrated;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;


# direct methods
.method constructor <init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)V
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 235
    iput-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-direct {p0}, Landroid/bluetooth/BluetoothGattCallback;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onCharacteristicChanged$9$com-jmgo-setting-recovery-AirMouseIntegrated$1(IIIIIIJ)V
    .locals 10

    .line 270
    move-object v0, p0

    iget-object v1, v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    move v2, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move/from16 v7, p6

    move-wide/from16 v8, p7

    invoke-static/range {v1 .. v9}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$700(Lcom/jmgo/setting/recovery/AirMouseIntegrated;IIIIIIJ)V

    return-void
.end method

.method synthetic lambda$onCharacteristicWrite$7$com-jmgo-setting-recovery-AirMouseIntegrated$1(I)V
    .locals 3

    .line 258
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "BLE_STOP_ACK_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$900(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCharacteristicWrite$8$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "BLE_START_ACK_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onConnectionStateChange$0$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 238
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "GATT_DISCONNECT"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onDescriptorWrite$5$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 253
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "CCCD_ACK_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onDescriptorWrite$6$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "BLE_START_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onServicesDiscovered$1$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 242
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "DISCOVERY_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onServicesDiscovered$2$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 246
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "BLE_CHAR_MISSING"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onServicesDiscovered$3$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 248
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "BLE_SUBSCRIBE_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onServicesDiscovered$4$com-jmgo-setting-recovery-AirMouseIntegrated$1()V
    .locals 2

    .line 250
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const-string v1, "BLE_CCCD_FAIL"

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$800(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Ljava/lang/String;)V

    return-void
.end method

.method public onCharacteristicChanged(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;)V
    .locals 10

    .line 265
    invoke-virtual {p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getValue()[B

    move-result-object p1

    .line 266
    if-eqz p1, :cond_1

    array-length p2, p1

    const/16 v0, 0x10

    if-lt p2, v0, :cond_1

    const/4 p2, 0x2

    aget-byte p2, p1, p2

    const/16 v0, -0x56

    if-ne p2, v0, :cond_1

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 267
    :cond_0
    const/4 p2, 0x4

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v2

    const/4 p2, 0x6

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v3

    const/16 p2, 0x8

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v4

    .line 268
    const/16 p2, 0xa

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v5

    const/16 p2, 0xc

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v6

    const/16 p2, 0xe

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$600([BI)I

    move-result v7

    .line 269
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J

    move-result-wide v8

    .line 270
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda0;

    move-object v0, p2

    move-object v1, p0

    invoke-direct/range {v0 .. v9}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda0;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;IIIIIIJ)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 271
    return-void

    .line 266
    :cond_1
    :goto_0
    return-void
.end method

.method public onCharacteristicWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattCharacteristic;I)V
    .locals 0

    .line 258
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$300(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p3}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda7;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 259
    :cond_0
    if-eqz p3, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda8;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 260
    :cond_1
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    const/4 p2, 0x1

    invoke-static {p1, p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$402(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Z)Z

    .line 261
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$500(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Ljava/lang/Runnable;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$500(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Ljava/lang/Runnable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 262
    :cond_2
    const-string p1, "JMGO_V68_AIRMOUSE"

    const-string p2, "BLE_STREAM_START_ACK_0"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 263
    return-void
.end method

.method public onConnectionStateChange(Landroid/bluetooth/BluetoothGatt;II)V
    .locals 1

    .line 237
    iget-object v0, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 238
    :cond_0
    if-nez p2, :cond_3

    if-nez p3, :cond_1

    goto :goto_0

    .line 239
    :cond_1
    const/4 p2, 0x2

    if-ne p3, p2, :cond_2

    invoke-virtual {p1}, Landroid/bluetooth/BluetoothGatt;->discoverServices()Z

    .line 240
    :cond_2
    return-void

    .line 238
    :cond_3
    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda9;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onDescriptorWrite(Landroid/bluetooth/BluetoothGatt;Landroid/bluetooth/BluetoothGattDescriptor;I)V
    .locals 0

    .line 253
    if-nez p3, :cond_2

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$000(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Z

    move-result p2

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$200(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 254
    :cond_0
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$200(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    const/4 p3, 0x2

    new-array p3, p3, [B

    fill-array-data p3, :array_0

    invoke-virtual {p2, p3}, Landroid/bluetooth/BluetoothGattCharacteristic;->setValue([B)Z

    .line 255
    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$200(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->writeCharacteristic(Landroid/bluetooth/BluetoothGattCharacteristic;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda6;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 256
    :cond_1
    return-void

    .line 253
    :cond_2
    :goto_0
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda5;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda5;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :array_0
    .array-data 1
        0x6at
        0x1t
    .end array-data
.end method

.method public onServicesDiscovered(Landroid/bluetooth/BluetoothGatt;I)V
    .locals 3

    .line 242
    if-eqz p2, :cond_0

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda1;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 243
    :cond_0
    sget-object p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->SERVICE:Ljava/util/UUID;

    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->getService(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattService;

    move-result-object p2

    .line 244
    const/4 v0, 0x0

    if-nez p2, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->NOTIFY:Ljava/util/UUID;

    invoke-virtual {p2, v1}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v1

    .line 245
    :goto_0
    iget-object v2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->COMMAND:Ljava/util/UUID;

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattService;->getCharacteristic(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object v0

    :goto_1
    invoke-static {v2, v0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$202(Lcom/jmgo/setting/recovery/AirMouseIntegrated;Landroid/bluetooth/BluetoothGattCharacteristic;)Landroid/bluetooth/BluetoothGattCharacteristic;

    .line 246
    if-eqz v1, :cond_7

    iget-object p2, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p2}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$200(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/bluetooth/BluetoothGattCharacteristic;

    move-result-object p2

    if-nez p2, :cond_3

    goto :goto_3

    .line 247
    :cond_3
    sget-object p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->CCCD:Ljava/util/UUID;

    invoke-virtual {v1, p2}, Landroid/bluetooth/BluetoothGattCharacteristic;->getDescriptor(Ljava/util/UUID;)Landroid/bluetooth/BluetoothGattDescriptor;

    move-result-object p2

    .line 248
    if-eqz p2, :cond_6

    const/4 v0, 0x1

    invoke-virtual {p1, v1, v0}, Landroid/bluetooth/BluetoothGatt;->setCharacteristicNotification(Landroid/bluetooth/BluetoothGattCharacteristic;Z)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    .line 249
    :cond_4
    sget-object v0, Landroid/bluetooth/BluetoothGattDescriptor;->ENABLE_NOTIFICATION_VALUE:[B

    invoke-virtual {p2, v0}, Landroid/bluetooth/BluetoothGattDescriptor;->setValue([B)Z

    .line 250
    invoke-virtual {p1, p2}, Landroid/bluetooth/BluetoothGatt;->writeDescriptor(Landroid/bluetooth/BluetoothGattDescriptor;)Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda4;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 251
    :cond_5
    return-void

    .line 248
    :cond_6
    :goto_2
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda3;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 246
    :cond_7
    :goto_3
    iget-object p1, p0, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;->this$0:Lcom/jmgo/setting/recovery/AirMouseIntegrated;

    invoke-static {p1}, Lcom/jmgo/setting/recovery/AirMouseIntegrated;->access$100(Lcom/jmgo/setting/recovery/AirMouseIntegrated;)Landroid/os/Handler;

    move-result-object p1

    new-instance p2, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda2;

    invoke-direct {p2, p0}, Lcom/jmgo/setting/recovery/AirMouseIntegrated$1$$ExternalSyntheticLambda2;-><init>(Lcom/jmgo/setting/recovery/AirMouseIntegrated$1;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
