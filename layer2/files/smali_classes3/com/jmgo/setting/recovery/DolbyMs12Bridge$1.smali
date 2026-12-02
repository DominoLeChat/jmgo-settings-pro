.class Lcom/jmgo/setting/recovery/DolbyMs12Bridge$1;
.super Ljava/lang/Object;
.source "DolbyMs12Bridge.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->probe(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 164
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 35

    .line 167
    move-object/from16 v1, p2

    .line 168
    const/4 v0, 0x2

    new-array v2, v0, [I

    const/4 v3, 0x0

    const/4 v0, -0x1

    aput v0, v2, v3

    const/4 v4, 0x1

    aput v0, v2, v4

    .line 170
    const/16 v5, 0x8

    :try_start_0
    const-string v0, "com.dolby.android.audio.service.IDolbyAudioService"

    invoke-interface/range {p2 .. p2}, Landroid/os/IBinder;->getInterfaceDescriptor()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 172
    const/4 v0, 0x6

    invoke-static {v1, v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v0

    .line 173
    const/16 v6, 0x19

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    .line 174
    const/16 v6, 0x38

    :try_start_1
    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$100(Landroid/os/IBinder;I)[I

    move-result-object v2

    .line 175
    const/16 v6, 0xd

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v6, :cond_0

    .line 176
    const/16 v6, 0x9

    :try_start_2
    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 177
    const/16 v6, 0xb

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 178
    const/16 v6, 0xc

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 179
    invoke-static {v1, v5}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6

    if-eqz v6, :cond_0

    .line 180
    const/16 v6, 0xa

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v6, :cond_0

    move/from16 v19, v4

    goto :goto_0

    .line 198
    :catchall_0
    move-exception v0

    goto/16 :goto_1

    .line 180
    :cond_0
    move/from16 v19, v3

    .line 181
    :goto_0
    const/16 v6, 0x13

    :try_start_3
    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$000(Landroid/os/IBinder;I)Z

    move-result v20

    .line 182
    const/16 v6, 0x37

    invoke-static {v1, v6}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$100(Landroid/os/IBinder;I)[I

    move-result-object v6

    .line 183
    const/16 v7, 0x31

    invoke-static {v1, v7}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$100(Landroid/os/IBinder;I)[I

    move-result-object v7

    .line 184
    const/16 v8, 0x12

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$200(Landroid/os/IBinder;I)I

    move-result v16

    .line 185
    const/16 v8, 0x24

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$200(Landroid/os/IBinder;I)I

    move-result v17

    .line 186
    const/16 v8, 0x27

    invoke-static {v1, v8}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$200(Landroid/os/IBinder;I)I

    move-result v18

    .line 187
    new-instance v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    aget v11, v6, v3

    aget v12, v6, v4

    aget v13, v7, v3

    aget v21, v7, v4

    const-string v22, "NONE"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    const/4 v7, 0x1

    move-object v6, v14

    move v8, v0

    move/from16 v9, v19

    move/from16 v10, v20

    move-object v5, v14

    move/from16 v14, v21

    move v4, v15

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v18

    move-object/from16 v18, v22

    :try_start_4
    invoke-direct/range {v6 .. v18}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    .line 189
    const-string v6, "JMGO_DOLBY_MS12"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "DOLBY_NATIVE_READ_ONLY "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " allDialogue="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " allRange="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 191
    invoke-static {v2}, Ljava/util/Arrays;->toString([I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 189
    invoke-static {v6, v7}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 192
    if-eqz v0, :cond_1

    .line 193
    const-string v0, "JMGO_DOLBY_MS12"

    const-string v6, "DIALOGUE_WRITES_BLOCKED_NO_NATIVE_BASELINE_GETTER"

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 194
    :cond_1
    if-nez v19, :cond_2

    .line 195
    const-string v0, "JMGO_DOLBY_MS12"

    const-string v6, "DOLBY_DRC_NOT_SUPPORTED_BY_HAL"

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    :cond_2
    if-nez v20, :cond_3

    .line 197
    const-string v0, "JMGO_DOLBY_MS12"

    const-string v6, "DOLBY_LEVELER_NOT_SUPPORTED_BY_HAL"

    invoke-static {v0, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 202
    :cond_3
    move v15, v4

    move-object v14, v5

    goto :goto_2

    .line 198
    :catchall_1
    move-exception v0

    move v15, v4

    goto :goto_1

    :catchall_2
    move-exception v0

    move v4, v15

    goto :goto_1

    .line 171
    :cond_4
    :try_start_5
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v4, "BINDER_DESCRIPTOR_MISMATCH"

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 198
    :catchall_3
    move-exception v0

    move v15, v3

    .line 199
    :goto_1
    const-string v4, "JMGO_DOLBY_MS12"

    const-string v5, "DOLBY_READ_FAILED"

    invoke-static {v4, v5, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 200
    new-instance v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 201
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v34

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, -0x1

    const/16 v28, -0x1

    const/16 v29, -0x1

    const/16 v30, -0x1

    const/16 v31, -0x1

    const/16 v32, -0x1

    const/16 v33, -0x1

    move-object/from16 v22, v14

    invoke-direct/range {v22 .. v34}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    .line 203
    :goto_2
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$300()Ljava/lang/Object;

    move-result-object v4

    monitor-enter v4

    .line 204
    :try_start_6
    iget-boolean v0, v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz v0, :cond_5

    move-object v0, v1

    goto :goto_3

    :cond_5
    const/4 v0, 0x0

    :goto_3
    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$402(Landroid/os/IBinder;)Landroid/os/IBinder;

    .line 205
    iget-boolean v0, v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz v0, :cond_6

    if-eqz v15, :cond_6

    aget v0, v2, v3

    if-nez v0, :cond_6

    const/4 v5, 0x1

    aget v0, v2, v5

    const/16 v2, 0x8

    if-lt v0, v2, :cond_6

    goto :goto_4

    :cond_6
    move v5, v3

    :goto_4
    invoke-static {v5}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$502(Z)Z

    .line 207
    invoke-static {v14}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$602(Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;)Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    iget-boolean v0, v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$702(Z)Z

    invoke-static {v3}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$802(Z)Z

    .line 208
    iget-boolean v0, v14, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;->bound:Z

    if-eqz v0, :cond_7

    .line 209
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$900()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$1000(Landroid/content/Context;Landroid/os/IBinder;)V

    .line 210
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$900()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$1100(Landroid/content/Context;Landroid/os/IBinder;)V

    .line 212
    :cond_7
    monitor-exit v4

    .line 213
    return-void

    .line 212
    :catchall_4
    move-exception v0

    monitor-exit v4
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    throw v0
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 16

    .line 215
    invoke-static {}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$300()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    .line 216
    const/4 v0, 0x0

    :try_start_0
    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$702(Z)Z

    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$802(Z)Z

    const/4 v2, 0x0

    invoke-static {v2}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$402(Landroid/os/IBinder;)Landroid/os/IBinder;

    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$1202(Z)Z

    .line 217
    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$1302(Z)Z

    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$502(Z)Z

    .line 218
    new-instance v0, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    const-string v15, "DISCONNECTED"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, -0x1

    const/4 v14, -0x1

    move-object v3, v0

    invoke-direct/range {v3 .. v15}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;-><init>(ZZZZIIIIIIILjava/lang/String;)V

    invoke-static {v0}, Lcom/jmgo/setting/recovery/DolbyMs12Bridge;->access$602(Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;)Lcom/jmgo/setting/recovery/DolbyMs12Bridge$Status;

    .line 220
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 221
    const-string v0, "JMGO_DOLBY_MS12"

    const-string v1, "DOLBY_SERVICE_DISCONNECTED"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    return-void

    .line 220
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method
