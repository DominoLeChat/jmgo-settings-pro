.class public Lcom/jmgo/vendor/middleware/utils/Utility;
.super Ljava/lang/Object;
.source "Utility.java"


# static fields
.field public static final HOLATEK_FAIL:I = 0x0

.field public static final HOLATEK_SUCESS:I = 0x1

.field private static final TAG:Ljava/lang/String; = "Utility"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static String2Array(Ljava/lang/String;)[I
    .locals 4
    .param p0, "str"    # Ljava/lang/String;

    .line 98
    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 99
    .local v0, "data":[I
    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 100
    .local v1, "strs":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 101
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v2

    .line 100
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 103
    .end local v2    # "i":I
    :cond_0
    return-object v0
.end method

.method public static String2Array(Ljava/lang/String;Ljava/lang/String;)[I
    .locals 4
    .param p0, "str"    # Ljava/lang/String;
    .param p1, "sp"    # Ljava/lang/String;

    .line 106
    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 107
    .local v0, "data":[I
    if-eqz p1, :cond_0

    .line 108
    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 109
    .local v1, "strs":[Ljava/lang/String;
    array-length v2, v1

    new-array v0, v2, [I

    .line 110
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 111
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v0, v2

    .line 110
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 114
    .end local v1    # "strs":[Ljava/lang/String;
    .end local v2    # "i":I
    :cond_0
    return-object v0
.end method

.method public static String2LongArray(Ljava/lang/String;)[J
    .locals 6
    .param p0, "str"    # Ljava/lang/String;

    .line 118
    const/16 v0, 0x9

    new-array v0, v0, [J

    .line 119
    .local v0, "data":[J
    const-string v1, "-"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 120
    .local v1, "strs":[Ljava/lang/String;
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_0

    .line 121
    aget-object v3, v1, v2

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    aput-wide v3, v0, v2

    .line 122
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "---data---"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    aget-wide v4, v0, v2

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "---i--"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "---Utility--tsang---"

    invoke-static {v4, v3}, Lcom/jmgo/vendor/middleware/utils/Log;->i(Ljava/lang/String;Ljava/lang/String;)V

    .line 120
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 124
    .end local v2    # "i":I
    :cond_0
    return-object v0
.end method

.method public static array2String([I)Ljava/lang/String;
    .locals 4
    .param p0, "data"    # [I

    .line 82
    const-string v0, ""

    .line 83
    .local v0, "str":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 84
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v3, p0, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 83
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 86
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static array2String([J)Ljava/lang/String;
    .locals 5
    .param p0, "data"    # [J

    .line 90
    const-string v0, ""

    .line 91
    .local v0, "str":Ljava/lang/String;
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    .line 92
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget-wide v3, p0, v1

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 91
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 94
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static calKeyStoneCoordinate(IIDIII)[I
    .locals 39
    .param p0, "hAngle"    # I
    .param p1, "vAngle"    # I
    .param p2, "throwRatio"    # D
    .param p4, "width"    # I
    .param p5, "height"    # I
    .param p6, "projectionMode"    # I

    .line 391
    move/from16 v0, p0

    move/from16 v1, p1

    move/from16 v2, p4

    move/from16 v3, p5

    move/from16 v4, p6

    const-wide/16 v5, 0x0

    .line 392
    .local v5, "dHangle":D
    const-wide/16 v7, 0x0

    .line 394
    .local v7, "dVangle":D
    int-to-double v9, v0

    const-wide v11, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v9, v11

    const-wide v13, 0x4066800000000000L    # 180.0

    div-double/2addr v9, v13

    .line 395
    .end local v5    # "dHangle":D
    .local v9, "dHangle":D
    int-to-double v5, v1

    mul-double/2addr v5, v11

    div-double/2addr v5, v13

    .line 397
    .end local v7    # "dVangle":D
    .local v5, "dVangle":D
    const/4 v7, 0x4

    const/4 v8, 0x2

    filled-new-array {v7, v8}, [I

    move-result-object v11

    sget-object v12, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v12, v11}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, [[D

    .line 398
    .local v11, "srcCoodinate":[[D
    filled-new-array {v7, v8}, [I

    move-result-object v12

    sget-object v13, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v13, v12}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [[D

    .line 399
    .local v12, "transFormVertical":[[D
    filled-new-array {v7, v8}, [I

    move-result-object v13

    sget-object v14, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v14, v13}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [[D

    .line 400
    .local v13, "transFormHorizontal":[[D
    filled-new-array {v7, v8}, [I

    move-result-object v14

    sget-object v15, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v14}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [[D

    .line 401
    .local v14, "rectangleCoodinate":[[D
    filled-new-array {v7, v8}, [I

    move-result-object v15

    sget-object v7, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v7, v15}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[D

    .line 402
    .local v7, "inverseHorizontal":[[D
    move-object/from16 v17, v7

    const/4 v15, 0x4

    .end local v7    # "inverseHorizontal":[[D
    .local v17, "inverseHorizontal":[[D
    filled-new-array {v15, v8}, [I

    move-result-object v7

    sget-object v15, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v15, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[D

    .line 405
    .local v7, "inverseVertical":[[D
    move-wide/from16 v18, v9

    .end local v9    # "dHangle":D
    .local v18, "dHangle":D
    const-wide/high16 v8, 0x4059000000000000L    # 100.0

    .line 406
    .local v8, "f":D
    const-wide/high16 v20, 0x3fe0000000000000L    # 0.5

    div-double v20, v20, p2

    .line 407
    .local v20, "tanBeta":D
    move-object v15, v11

    .end local v11    # "srcCoodinate":[[D
    .local v15, "srcCoodinate":[[D
    int-to-double v10, v3

    move-object/from16 v23, v12

    move-object/from16 v24, v13

    .end local v12    # "transFormVertical":[[D
    .end local v13    # "transFormHorizontal":[[D
    .local v23, "transFormVertical":[[D
    .local v24, "transFormHorizontal":[[D
    int-to-double v12, v2

    mul-double v12, v12, p2

    div-double v11, v10, v12

    .line 409
    .local v11, "tanAlpha":D
    const/16 v13, 0x8

    new-array v10, v13, [I

    .line 410
    .local v10, "coordinate":[I
    const-string v13, "Utility"

    const/16 v25, 0x7

    const/16 v26, 0x6

    const/16 v27, 0x5

    const/16 v28, 0x3

    const/16 v29, 0x1

    const/16 v30, 0x0

    if-nez v0, :cond_1

    if-eqz v1, :cond_0

    move-object/from16 v22, v10

    goto :goto_0

    .line 449
    :cond_0
    aput v30, v10, v30

    .line 450
    aput v30, v10, v29

    .line 451
    const/16 v22, 0x2

    aput v2, v10, v22

    .line 452
    aput v30, v10, v28

    .line 453
    const/16 v16, 0x4

    aput v30, v10, v16

    .line 454
    aput v3, v10, v27

    .line 455
    aput v2, v10, v26

    .line 456
    aput v3, v10, v25

    move v1, v2

    move-object v0, v7

    move-object/from16 v22, v10

    move-wide/from16 v33, v11

    move-object/from16 v7, v17

    move-wide/from16 v11, v18

    move-object/from16 v10, v23

    move-object/from16 v2, v24

    move-wide/from16 v18, v5

    goto/16 :goto_3

    .line 410
    :cond_1
    move-object/from16 v22, v10

    .line 411
    .end local v10    # "coordinate":[I
    .local v22, "coordinate":[I
    :goto_0
    sget-object v31, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_FRONT:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    invoke-virtual/range {v31 .. v31}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->ordinal()I

    move-result v10

    const-wide/16 v33, 0x0

    const-wide/high16 v35, -0x4010000000000000L    # -1.0

    if-eq v4, v10, :cond_3

    sget-object v10, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->PROJECTION_MODEL_REAR:Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;

    .line 412
    invoke-virtual {v10}, Lcom/jmgo/vendor/middleware/projector/JmGOOSConfig$DLP_VAL_PROJECTION_MODEL;->ordinal()I

    move-result v10

    if-ne v4, v10, :cond_2

    goto :goto_1

    .line 422
    :cond_2
    aget-object v10, v15, v30

    mul-double v37, v8, v35

    mul-double v37, v37, v20

    aput-wide v37, v10, v30

    .line 423
    aget-object v10, v15, v30

    aput-wide v33, v10, v29

    .line 424
    aget-object v10, v15, v29

    aget-object v31, v15, v30

    aget-wide v33, v31, v30

    mul-double v33, v33, v35

    aput-wide v33, v10, v30

    .line 425
    aget-object v10, v15, v29

    aget-object v31, v15, v30

    aget-wide v33, v31, v29

    aput-wide v33, v10, v29

    .line 426
    const/4 v10, 0x2

    aget-object v31, v15, v10

    aget-object v32, v15, v30

    aget-wide v32, v32, v30

    aput-wide v32, v31, v30

    .line 427
    aget-object v31, v15, v10

    mul-double v32, v8, v35

    mul-double v32, v32, v11

    aput-wide v32, v31, v29

    .line 428
    aget-object v31, v15, v28

    aget-object v32, v15, v30

    aget-wide v32, v32, v30

    mul-double v32, v32, v35

    aput-wide v32, v31, v30

    .line 429
    aget-object v31, v15, v28

    const/4 v10, 0x2

    aget-object v32, v15, v10

    aget-wide v32, v32, v29

    aput-wide v32, v31, v29

    goto :goto_2

    .line 413
    :cond_3
    :goto_1
    aget-object v31, v15, v30

    mul-double v37, v8, v35

    mul-double v37, v37, v20

    aput-wide v37, v31, v30

    .line 414
    aget-object v31, v15, v30

    mul-double v37, v8, v11

    aput-wide v37, v31, v29

    .line 415
    aget-object v31, v15, v29

    aget-object v32, v15, v30

    aget-wide v37, v32, v30

    mul-double v37, v37, v35

    aput-wide v37, v31, v30

    .line 416
    aget-object v31, v15, v29

    aget-object v32, v15, v30

    aget-wide v37, v32, v29

    aput-wide v37, v31, v29

    .line 417
    const/4 v10, 0x2

    aget-object v31, v15, v10

    aget-object v32, v15, v30

    aget-wide v37, v32, v30

    aput-wide v37, v31, v30

    .line 418
    aget-object v31, v15, v10

    aput-wide v33, v31, v29

    .line 419
    aget-object v31, v15, v28

    aget-object v32, v15, v30

    aget-wide v37, v32, v30

    mul-double v37, v37, v35

    aput-wide v37, v31, v30

    .line 420
    aget-object v31, v15, v28

    aput-wide v33, v31, v29

    .line 432
    :goto_2
    invoke-static {v15, v5, v6, v8, v9}, Lcom/jmgo/vendor/middleware/utils/Utility;->transformVerticalCoordinate([[DDD)[[D

    move-result-object v10

    .line 433
    .end local v23    # "transFormVertical":[[D
    .local v10, "transFormVertical":[[D
    move-wide/from16 v33, v11

    move-wide/from16 v11, v18

    .end local v18    # "dHangle":D
    .local v11, "dHangle":D
    .local v33, "tanAlpha":D
    invoke-static {v10, v11, v12, v8, v9}, Lcom/jmgo/vendor/middleware/utils/Utility;->transformHorizontalCoordinate([[DDD)[[D

    move-result-object v4

    .line 434
    .end local v24    # "transFormHorizontal":[[D
    .local v4, "transFormHorizontal":[[D
    invoke-static {v4, v0, v1, v2, v3}, Lcom/jmgo/vendor/middleware/utils/Utility;->findMaxRectangle([[DIIII)[[D

    move-result-object v14

    .line 435
    invoke-static {v14, v11, v12, v8, v9}, Lcom/jmgo/vendor/middleware/utils/Utility;->inverseHorizontalCoordinate([[DDD)[[D

    move-result-object v0

    .line 436
    .end local v17    # "inverseHorizontal":[[D
    .local v0, "inverseHorizontal":[[D
    invoke-static {v0, v5, v6, v8, v9}, Lcom/jmgo/vendor/middleware/utils/Utility;->inverseVerticalCoordinate([[DDD)[[D

    move-result-object v7

    .line 438
    move-object/from16 v17, v0

    .end local v0    # "inverseHorizontal":[[D
    .restart local v17    # "inverseHorizontal":[[D
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "calKeyStoneCoordinate mWidth:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " , mHeight "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v13, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 440
    int-to-double v0, v2

    aget-object v18, v15, v30

    aget-wide v18, v18, v30

    aget-object v23, v7, v30

    aget-wide v23, v23, v30

    sub-double v18, v18, v23

    mul-double v0, v0, v18

    aget-object v18, v15, v30

    aget-wide v18, v18, v30

    aget-object v23, v15, v29

    aget-wide v23, v23, v30

    sub-double v18, v18, v23

    div-double v0, v0, v18

    double-to-int v0, v0

    aput v0, v22, v30

    .line 441
    int-to-double v0, v3

    aget-object v18, v15, v30

    aget-wide v18, v18, v29

    aget-object v23, v7, v30

    aget-wide v23, v23, v29

    sub-double v18, v18, v23

    mul-double v0, v0, v18

    aget-object v18, v15, v30

    aget-wide v18, v18, v29

    const/16 v23, 0x2

    aget-object v24, v15, v23

    aget-wide v31, v24, v29

    sub-double v18, v18, v31

    div-double v0, v0, v18

    double-to-int v0, v0

    aput v0, v22, v29

    .line 442
    int-to-double v0, v2

    aget-object v18, v15, v30

    aget-wide v18, v18, v30

    aget-object v24, v7, v29

    aget-wide v31, v24, v30

    sub-double v18, v18, v31

    mul-double v0, v0, v18

    aget-object v18, v15, v30

    aget-wide v18, v18, v30

    aget-object v24, v15, v29

    aget-wide v31, v24, v30

    sub-double v18, v18, v31

    div-double v0, v0, v18

    double-to-int v0, v0

    const/4 v1, 0x2

    aput v0, v22, v1

    .line 443
    int-to-double v1, v3

    aget-object v0, v15, v30

    aget-wide v18, v0, v29

    aget-object v0, v7, v29

    aget-wide v31, v0, v29

    sub-double v18, v18, v31

    mul-double v1, v1, v18

    aget-object v0, v15, v30

    aget-wide v18, v0, v29

    const/4 v0, 0x2

    aget-object v23, v15, v0

    aget-wide v23, v23, v29

    sub-double v18, v18, v23

    div-double v1, v1, v18

    double-to-int v1, v1

    aput v1, v22, v28

    .line 444
    move/from16 v1, p4

    move-object v2, v4

    move-wide/from16 v18, v5

    .end local v4    # "transFormHorizontal":[[D
    .end local v5    # "dVangle":D
    .local v2, "transFormHorizontal":[[D
    .local v18, "dVangle":D
    int-to-double v4, v1

    aget-object v6, v15, v30

    aget-wide v23, v6, v30

    aget-object v6, v7, v0

    aget-wide v31, v6, v30

    sub-double v23, v23, v31

    mul-double v4, v4, v23

    aget-object v6, v15, v30

    aget-wide v23, v6, v30

    aget-object v6, v15, v29

    aget-wide v31, v6, v30

    sub-double v23, v23, v31

    div-double v4, v4, v23

    double-to-int v4, v4

    const/4 v5, 0x4

    aput v4, v22, v5

    .line 445
    int-to-double v4, v3

    aget-object v6, v15, v30

    aget-wide v23, v6, v29

    const/4 v0, 0x2

    aget-object v6, v7, v0

    aget-wide v31, v6, v29

    sub-double v23, v23, v31

    mul-double v4, v4, v23

    aget-object v6, v15, v30

    aget-wide v23, v6, v29

    aget-object v6, v15, v0

    aget-wide v31, v6, v29

    sub-double v23, v23, v31

    div-double v4, v4, v23

    double-to-int v4, v4

    aput v4, v22, v27

    .line 446
    int-to-double v4, v1

    aget-object v6, v15, v30

    aget-wide v23, v6, v30

    aget-object v6, v7, v28

    aget-wide v31, v6, v30

    sub-double v23, v23, v31

    mul-double v4, v4, v23

    aget-object v6, v15, v30

    aget-wide v23, v6, v30

    aget-object v6, v15, v29

    aget-wide v31, v6, v30

    sub-double v23, v23, v31

    div-double v4, v4, v23

    double-to-int v4, v4

    aput v4, v22, v26

    .line 447
    int-to-double v4, v3

    aget-object v6, v15, v30

    aget-wide v23, v6, v29

    aget-object v6, v7, v28

    aget-wide v26, v6, v29

    sub-double v23, v23, v26

    mul-double v4, v4, v23

    aget-object v6, v15, v30

    aget-wide v23, v6, v29

    const/4 v0, 0x2

    aget-object v0, v15, v0

    aget-wide v26, v0, v29

    sub-double v23, v23, v26

    div-double v4, v4, v23

    double-to-int v0, v4

    aput v0, v22, v25

    move-object v0, v7

    move-object/from16 v7, v17

    .line 459
    .end local v17    # "inverseHorizontal":[[D
    .local v0, "inverseVertical":[[D
    .local v7, "inverseHorizontal":[[D
    :goto_3
    const/4 v4, 0x0

    .local v4, "i":I
    :goto_4
    const/16 v5, 0x8

    if-ge v4, v5, :cond_4

    .line 460
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "cor ("

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ") ="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    aget v6, v22, v4

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v13, v5}, Lcom/jmgo/vendor/middleware/utils/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 459
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 463
    .end local v4    # "i":I
    :cond_4
    return-object v22
.end method

.method public static calculateData([III)[J
    .locals 56
    .param p0, "data"    # [I
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 176
    const/16 v0, 0x9

    new-array v0, v0, [J

    .line 181
    .local v0, "cal_data":[J
    const/4 v1, 0x3

    filled-new-array {v1, v1}, [I

    move-result-object v2

    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v3, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [[D

    .line 182
    .local v2, "P":[[D
    filled-new-array {v1, v1}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[D

    .line 185
    .local v3, "Q":[[D
    move/from16 v4, p1

    int-to-float v5, v4

    .line 186
    .local v5, "PS_PANEL_ACT_HW":F
    move/from16 v6, p2

    int-to-float v7, v6

    .line 188
    .local v7, "PS_PANEL_ACT_VW":F
    move v8, v5

    .line 189
    .local v8, "FHW":F
    move v9, v7

    .line 192
    .local v9, "FVW":F
    const/4 v10, 0x0

    aget v11, p0, v10

    .line 193
    .local v11, "tl_x":I
    const/4 v12, 0x1

    aget v13, p0, v12

    .line 194
    .local v13, "tl_y":I
    const/4 v14, 0x2

    aget v15, p0, v14

    .line 195
    .local v15, "tr_x":I
    aget v14, p0, v1

    .line 196
    .local v14, "tr_y":I
    const/16 v17, 0x4

    aget v1, p0, v17

    .line 197
    .local v1, "bl_x":I
    const/16 v19, 0x5

    aget v12, p0, v19

    .line 198
    .local v12, "bl_y":I
    const/16 v21, 0x6

    aget v22, p0, v21

    .line 199
    .local v22, "br_x":I
    const/16 v23, 0x7

    aget v24, p0, v23

    .line 201
    .local v24, "br_y":I
    sub-int v25, v11, v15

    sub-int v26, v22, v1

    add-int v10, v25, v26

    int-to-float v10, v10

    .line 202
    .local v10, "hg_sx":F
    sub-int v25, v13, v14

    sub-int v26, v24, v12

    add-int v4, v25, v26

    int-to-float v4, v4

    .line 203
    .local v4, "hg_sy":F
    move/from16 v25, v5

    .end local v5    # "PS_PANEL_ACT_HW":F
    .local v25, "PS_PANEL_ACT_HW":F
    sub-int v5, v15, v22

    int-to-float v5, v5

    .line 204
    .local v5, "hg_dx1":F
    sub-int v6, v1, v22

    int-to-float v6, v6

    .line 205
    .local v6, "hg_dx2":F
    move/from16 v26, v7

    .end local v7    # "PS_PANEL_ACT_VW":F
    .local v26, "PS_PANEL_ACT_VW":F
    sub-int v7, v14, v24

    int-to-float v7, v7

    .line 206
    .local v7, "hg_dy1":F
    move-object/from16 v28, v0

    .end local v0    # "cal_data":[J
    .local v28, "cal_data":[J
    sub-int v0, v12, v24

    int-to-float v0, v0

    .line 207
    .local v0, "hg_dy2":F
    mul-float v29, v5, v0

    mul-float v30, v7, v6

    sub-float v29, v29, v30

    .line 208
    .local v29, "hg_z":F
    mul-float v30, v10, v0

    mul-float v31, v4, v6

    sub-float v30, v30, v31

    div-float v30, v30, v29

    .line 209
    .local v30, "hg_g":F
    mul-float v31, v4, v5

    mul-float v32, v10, v7

    sub-float v31, v31, v32

    div-float v31, v31, v29

    .line 211
    .local v31, "hg_h":F
    move/from16 v32, v0

    .end local v0    # "hg_dy2":F
    .local v32, "hg_dy2":F
    int-to-float v0, v15

    const/high16 v33, 0x3f800000    # 1.0f

    add-float v34, v30, v33

    mul-float v0, v0, v34

    move/from16 v34, v4

    .end local v4    # "hg_sy":F
    .local v34, "hg_sy":F
    int-to-float v4, v11

    sub-float/2addr v0, v4

    .line 212
    .local v0, "hg_sys0":F
    int-to-float v4, v1

    add-float v35, v31, v33

    mul-float v4, v4, v35

    move/from16 v35, v1

    .end local v1    # "bl_x":I
    .local v35, "bl_x":I
    int-to-float v1, v11

    sub-float/2addr v4, v1

    .line 213
    .local v4, "hg_sys1":F
    int-to-float v1, v11

    .line 214
    .local v1, "hg_sys2":F
    move/from16 v36, v5

    .end local v5    # "hg_dx1":F
    .local v36, "hg_dx1":F
    int-to-float v5, v14

    add-float v37, v30, v33

    mul-float v5, v5, v37

    move/from16 v37, v6

    .end local v6    # "hg_dx2":F
    .local v37, "hg_dx2":F
    int-to-float v6, v13

    sub-float/2addr v5, v6

    .line 215
    .local v5, "hg_sys3":F
    int-to-float v6, v12

    add-float v33, v31, v33

    mul-float v6, v6, v33

    move/from16 v33, v7

    .end local v7    # "hg_dy1":F
    .local v33, "hg_dy1":F
    int-to-float v7, v13

    sub-float/2addr v6, v7

    .line 216
    .local v6, "hg_sys4":F
    int-to-float v7, v13

    .line 217
    .local v7, "hg_sys5":F
    move/from16 v38, v30

    .line 218
    .local v38, "hg_sys6":F
    move/from16 v39, v31

    .line 220
    .local v39, "hg_sys7":F
    const/16 v27, 0x0

    aget-object v40, v2, v27

    move/from16 v42, v10

    move/from16 v41, v11

    .end local v10    # "hg_sx":F
    .end local v11    # "tl_x":I
    .local v41, "tl_x":I
    .local v42, "hg_sx":F
    float-to-double v10, v0

    aput-wide v10, v40, v27

    .line 221
    aget-object v10, v2, v27

    move/from16 v40, v12

    .end local v12    # "bl_y":I
    .local v40, "bl_y":I
    float-to-double v11, v4

    const/16 v20, 0x1

    aput-wide v11, v10, v20

    .line 222
    aget-object v10, v2, v27

    float-to-double v11, v1

    const/16 v16, 0x2

    aput-wide v11, v10, v16

    .line 223
    aget-object v10, v2, v20

    float-to-double v11, v5

    aput-wide v11, v10, v27

    .line 224
    aget-object v10, v2, v20

    float-to-double v11, v6

    aput-wide v11, v10, v20

    .line 225
    aget-object v10, v2, v20

    float-to-double v11, v7

    const/16 v16, 0x2

    aput-wide v11, v10, v16

    .line 226
    aget-object v10, v2, v16

    move v12, v0

    move/from16 v11, v38

    move/from16 v38, v1

    .end local v0    # "hg_sys0":F
    .end local v1    # "hg_sys2":F
    .local v11, "hg_sys6":F
    .local v12, "hg_sys0":F
    .local v38, "hg_sys2":F
    float-to-double v0, v11

    const/16 v27, 0x0

    aput-wide v0, v10, v27

    .line 227
    aget-object v0, v2, v16

    move v10, v4

    move/from16 v1, v39

    move/from16 v39, v5

    .end local v4    # "hg_sys1":F
    .end local v5    # "hg_sys3":F
    .local v1, "hg_sys7":F
    .local v10, "hg_sys1":F
    .local v39, "hg_sys3":F
    float-to-double v4, v1

    aput-wide v4, v0, v20

    .line 228
    aget-object v0, v2, v16

    const-wide/high16 v4, 0x3ff0000000000000L    # 1.0

    aput-wide v4, v0, v16

    .line 230
    aget-object v0, v2, v27

    aget-wide v4, v0, v27

    aget-object v0, v2, v20

    aget-wide v43, v0, v20

    mul-double v4, v4, v43

    aget-object v0, v2, v16

    aget-wide v43, v0, v16

    mul-double v4, v4, v43

    aget-object v0, v2, v20

    aget-wide v43, v0, v27

    aget-object v0, v2, v16

    aget-wide v45, v0, v20

    mul-double v43, v43, v45

    aget-object v0, v2, v27

    aget-wide v45, v0, v16

    mul-double v43, v43, v45

    add-double v4, v4, v43

    aget-object v0, v2, v16

    aget-wide v43, v0, v27

    aget-object v0, v2, v27

    aget-wide v45, v0, v20

    mul-double v43, v43, v45

    aget-object v0, v2, v20

    aget-wide v45, v0, v16

    mul-double v43, v43, v45

    add-double v4, v4, v43

    aget-object v0, v2, v27

    aget-wide v43, v0, v27

    aget-object v0, v2, v16

    aget-wide v45, v0, v20

    mul-double v43, v43, v45

    aget-object v0, v2, v20

    aget-wide v45, v0, v16

    mul-double v43, v43, v45

    sub-double v4, v4, v43

    aget-object v0, v2, v16

    aget-wide v43, v0, v27

    aget-object v0, v2, v20

    aget-wide v45, v0, v20

    mul-double v43, v43, v45

    aget-object v0, v2, v27

    aget-wide v45, v0, v16

    mul-double v43, v43, v45

    sub-double v4, v4, v43

    aget-object v0, v2, v20

    aget-wide v43, v0, v27

    aget-object v0, v2, v27

    aget-wide v45, v0, v20

    mul-double v43, v43, v45

    aget-object v0, v2, v16

    aget-wide v45, v0, v16

    mul-double v43, v43, v45

    sub-double v4, v4, v43

    .line 237
    .local v4, "det":D
    aget-object v0, v3, v27

    aget-object v43, v2, v20

    aget-wide v43, v43, v20

    aget-object v45, v2, v16

    aget-wide v45, v45, v16

    mul-double v43, v43, v45

    aget-object v45, v2, v20

    aget-wide v45, v45, v16

    aget-object v47, v2, v16

    aget-wide v47, v47, v20

    mul-double v45, v45, v47

    sub-double v43, v43, v45

    div-double v43, v43, v4

    move/from16 v45, v6

    move/from16 v46, v7

    .end local v6    # "hg_sys4":F
    .end local v7    # "hg_sys5":F
    .local v45, "hg_sys4":F
    .local v46, "hg_sys5":F
    float-to-double v6, v8

    mul-double v43, v43, v6

    const/4 v6, 0x0

    aput-wide v43, v0, v6

    .line 238
    aget-object v0, v3, v20

    aget-object v7, v2, v20

    aget-wide v43, v7, v16

    aget-object v7, v2, v16

    aget-wide v47, v7, v6

    mul-double v43, v43, v47

    aget-object v7, v2, v20

    aget-wide v47, v7, v6

    aget-object v7, v2, v16

    aget-wide v49, v7, v16

    mul-double v47, v47, v49

    sub-double v43, v43, v47

    div-double v43, v43, v4

    move/from16 v47, v10

    move v7, v11

    .end local v10    # "hg_sys1":F
    .end local v11    # "hg_sys6":F
    .local v7, "hg_sys6":F
    .local v47, "hg_sys1":F
    float-to-double v10, v9

    mul-double v43, v43, v10

    aput-wide v43, v0, v6

    .line 239
    aget-object v0, v3, v16

    const/4 v10, 0x1

    aget-object v11, v2, v10

    aget-wide v43, v11, v6

    aget-object v11, v2, v16

    aget-wide v48, v11, v10

    mul-double v43, v43, v48

    aget-object v11, v2, v10

    aget-wide v48, v11, v10

    aget-object v10, v2, v16

    aget-wide v10, v10, v6

    mul-double v48, v48, v10

    sub-double v43, v43, v48

    div-double v43, v43, v4

    aput-wide v43, v0, v6

    .line 241
    aget-object v0, v3, v6

    aget-object v10, v2, v6

    aget-wide v10, v10, v16

    aget-object v27, v2, v16

    const/16 v20, 0x1

    aget-wide v43, v27, v20

    mul-double v10, v10, v43

    aget-object v43, v2, v6

    aget-wide v43, v43, v20

    aget-object v6, v2, v16

    aget-wide v48, v6, v16

    mul-double v43, v43, v48

    sub-double v10, v10, v43

    div-double/2addr v10, v4

    move/from16 v43, v7

    .end local v7    # "hg_sys6":F
    .local v43, "hg_sys6":F
    float-to-double v6, v8

    mul-double/2addr v10, v6

    aput-wide v10, v0, v20

    .line 242
    aget-object v0, v3, v20

    const/4 v6, 0x0

    aget-object v7, v2, v6

    aget-wide v10, v7, v6

    aget-object v7, v2, v16

    aget-wide v48, v7, v16

    mul-double v10, v10, v48

    aget-object v7, v2, v6

    aget-wide v48, v7, v16

    aget-object v7, v2, v16

    aget-wide v50, v7, v6

    mul-double v48, v48, v50

    sub-double v10, v10, v48

    div-double/2addr v10, v4

    float-to-double v6, v9

    mul-double/2addr v10, v6

    const/4 v6, 0x1

    aput-wide v10, v0, v6

    .line 243
    aget-object v0, v3, v16

    const/4 v7, 0x0

    aget-object v10, v2, v7

    aget-wide v10, v10, v6

    aget-object v20, v2, v16

    aget-wide v48, v20, v7

    mul-double v10, v10, v48

    aget-object v20, v2, v7

    aget-wide v48, v20, v7

    aget-object v20, v2, v16

    aget-wide v50, v20, v6

    mul-double v48, v48, v50

    sub-double v10, v10, v48

    div-double/2addr v10, v4

    aput-wide v10, v0, v6

    .line 245
    aget-object v0, v3, v7

    aget-object v10, v2, v7

    aget-wide v10, v10, v6

    aget-object v20, v2, v6

    aget-wide v48, v20, v16

    mul-double v10, v10, v48

    aget-object v20, v2, v7

    aget-wide v48, v20, v16

    aget-object v7, v2, v6

    aget-wide v50, v7, v6

    mul-double v48, v48, v50

    sub-double v10, v10, v48

    div-double/2addr v10, v4

    float-to-double v6, v8

    mul-double/2addr v10, v6

    aput-wide v10, v0, v16

    .line 246
    const/4 v0, 0x1

    aget-object v6, v3, v0

    const/4 v7, 0x0

    aget-object v10, v2, v7

    aget-wide v10, v10, v16

    aget-object v20, v2, v0

    aget-wide v48, v20, v7

    mul-double v10, v10, v48

    aget-object v20, v2, v7

    aget-wide v48, v20, v7

    aget-object v27, v2, v0

    aget-wide v50, v27, v16

    mul-double v48, v48, v50

    sub-double v10, v10, v48

    div-double/2addr v10, v4

    move v0, v8

    .end local v8    # "FHW":F
    .local v0, "FHW":F
    float-to-double v7, v9

    mul-double/2addr v10, v7

    aput-wide v10, v6, v16

    .line 247
    aget-object v6, v3, v16

    const/4 v7, 0x0

    aget-object v8, v2, v7

    aget-wide v10, v8, v7

    const/4 v8, 0x1

    aget-object v20, v2, v8

    aget-wide v48, v20, v8

    mul-double v10, v10, v48

    aget-object v20, v2, v7

    aget-wide v48, v20, v8

    aget-object v27, v2, v8

    aget-wide v50, v27, v7

    mul-double v48, v48, v50

    sub-double v10, v10, v48

    div-double/2addr v10, v4

    const/4 v8, 0x2

    aput-wide v10, v6, v8

    .line 249
    aget-object v6, v3, v7

    aget-wide v10, v6, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    move/from16 v44, v0

    move v6, v1

    .end local v0    # "FHW":F
    .end local v1    # "hg_sys7":F
    .local v6, "hg_sys7":F
    .local v44, "FHW":F
    const-wide/high16 v0, 0x4033000000000000L    # 19.0

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v48

    mul-double v10, v10, v48

    const-wide/high16 v48, 0x3fe0000000000000L    # 0.5

    add-double v10, v10, v48

    double-to-long v10, v10

    const-wide/32 v50, 0x7ffffff

    and-long v10, v10, v50

    const/16 v27, 0x0

    aput-wide v10, v28, v27

    .line 250
    aget-object v10, v3, v27

    const/4 v11, 0x1

    aget-wide v52, v10, v11

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v54

    mul-double v52, v52, v54

    add-double v0, v52, v48

    double-to-long v0, v0

    and-long v0, v0, v50

    aput-wide v0, v28, v11

    .line 251
    aget-object v0, v3, v11

    aget-wide v0, v0, v27

    move v10, v12

    const-wide/high16 v11, 0x4033000000000000L    # 19.0

    .end local v12    # "hg_sys0":F
    .local v10, "hg_sys0":F
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v52

    mul-double v0, v0, v52

    add-double v0, v0, v48

    double-to-long v0, v0

    and-long v0, v0, v50

    const/16 v18, 0x3

    aput-wide v0, v28, v18

    .line 252
    const/4 v0, 0x1

    aget-object v1, v3, v0

    aget-wide v52, v1, v0

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double v52, v52, v0

    add-double v0, v52, v48

    double-to-long v0, v0

    and-long v0, v0, v50

    aput-wide v0, v28, v17

    .line 253
    const/4 v0, 0x2

    aget-object v1, v3, v0

    const/4 v11, 0x0

    aget-wide v16, v1, v11

    const-wide/high16 v11, 0x4039000000000000L    # 25.0

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v52

    mul-double v16, v16, v52

    add-double v7, v16, v48

    double-to-long v7, v7

    and-long v7, v7, v50

    aput-wide v7, v28, v21

    .line 254
    aget-object v1, v3, v0

    const/4 v7, 0x1

    aget-wide v16, v1, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v11

    mul-double v16, v16, v11

    add-double v11, v16, v48

    double-to-long v11, v11

    and-long v11, v11, v50

    aput-wide v11, v28, v23

    .line 255
    const/4 v1, 0x0

    aget-object v1, v3, v1

    aget-wide v11, v1, v0

    const-wide/high16 v0, 0x4024000000000000L    # 10.0

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v17

    mul-double v11, v11, v17

    add-double v11, v11, v48

    double-to-long v11, v11

    and-long v11, v11, v50

    const/16 v16, 0x2

    aput-wide v11, v28, v16

    .line 256
    const/4 v11, 0x1

    aget-object v11, v3, v11

    aget-wide v11, v11, v16

    invoke-static {v7, v8, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    mul-double/2addr v11, v0

    add-double v11, v11, v48

    double-to-long v0, v11

    and-long v0, v0, v50

    aput-wide v0, v28, v19

    .line 257
    aget-object v0, v3, v16

    aget-wide v0, v0, v16

    const-wide/high16 v11, 0x4033000000000000L    # 19.0

    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v7

    mul-double/2addr v0, v7

    add-double v0, v0, v48

    double-to-long v0, v0

    and-long v0, v0, v50

    const/16 v7, 0x8

    aput-wide v0, v28, v7

    .line 263
    return-object v28
.end method

.method public static checkInputValue(III)I
    .locals 1
    .param p0, "min"    # I
    .param p1, "max"    # I
    .param p2, "val"    # I

    .line 22
    if-lt p2, p0, :cond_1

    if-le p2, p1, :cond_0

    goto :goto_0

    .line 25
    :cond_0
    const/4 v0, 0x1

    return v0

    .line 23
    :cond_1
    :goto_0
    const/4 v0, 0x0

    return v0
.end method

.method public static checkInputValue([II)I
    .locals 3
    .param p0, "limit"    # [I
    .param p1, "val"    # I

    .line 28
    const/4 v0, 0x0

    aget v1, p0, v0

    if-lt p1, v1, :cond_1

    const/4 v1, 0x1

    aget v2, p0, v1

    if-le p1, v2, :cond_0

    goto :goto_0

    .line 31
    :cond_0
    return v1

    .line 29
    :cond_1
    :goto_0
    return v0
.end method

.method private static findMaxRectangle([[DIIII)[[D
    .locals 26
    .param p0, "srcCo"    # [[D
    .param p1, "hAngle"    # I
    .param p2, "vAngle"    # I
    .param p3, "width"    # I
    .param p4, "height"    # I

    .line 298
    move/from16 v0, p3

    move/from16 v1, p4

    const/4 v2, 0x0

    aget-object v3, p0, v2

    aget-wide v3, v3, v2

    const/4 v5, 0x2

    aget-object v6, p0, v5

    aget-wide v6, v6, v2

    cmpl-double v3, v3, v6

    if-lez v3, :cond_0

    aget-object v3, p0, v2

    aget-wide v3, v3, v2

    goto :goto_0

    :cond_0
    aget-object v3, p0, v5

    aget-wide v3, v3, v2

    .line 299
    .local v3, "leftX":D
    :goto_0
    aget-object v6, p0, v2

    const/4 v7, 0x1

    aget-wide v8, v6, v7

    aget-object v6, p0, v7

    aget-wide v10, v6, v7

    cmpl-double v6, v8, v10

    if-lez v6, :cond_1

    aget-object v6, p0, v7

    aget-wide v8, v6, v7

    goto :goto_1

    :cond_1
    aget-object v6, p0, v2

    aget-wide v8, v6, v7

    .line 300
    .local v8, "topY":D
    :goto_1
    aget-object v6, p0, v7

    aget-wide v10, v6, v2

    const/4 v6, 0x3

    aget-object v12, p0, v6

    aget-wide v12, v12, v2

    cmpl-double v10, v10, v12

    if-lez v10, :cond_2

    aget-object v10, p0, v6

    aget-wide v10, v10, v2

    goto :goto_2

    :cond_2
    aget-object v10, p0, v7

    aget-wide v10, v10, v2

    .line 301
    .local v10, "rightX":D
    :goto_2
    aget-object v12, p0, v5

    aget-wide v12, v12, v7

    aget-object v14, p0, v6

    aget-wide v14, v14, v7

    cmpl-double v12, v12, v14

    if-lez v12, :cond_3

    aget-object v12, p0, v5

    aget-wide v12, v12, v7

    goto :goto_3

    :cond_3
    aget-object v12, p0, v6

    aget-wide v12, v12, v7

    .line 303
    .local v12, "bottomY":D
    :goto_3
    sub-double v14, v10, v3

    int-to-double v6, v0

    div-double/2addr v14, v6

    int-to-double v6, v1

    mul-double/2addr v14, v6

    .line 304
    .local v14, "tmpHeight":D
    sub-double v6, v8, v12

    .line 306
    .local v6, "rectHeight":D
    cmpl-double v18, v14, v6

    if-lez v18, :cond_4

    .line 307
    move-wide/from16 v19, v3

    .end local v3    # "leftX":D
    .local v19, "leftX":D
    int-to-double v2, v1

    div-double v2, v6, v2

    move-wide/from16 v21, v6

    .end local v6    # "rectHeight":D
    .local v21, "rectHeight":D
    int-to-double v5, v0

    mul-double/2addr v2, v5

    .line 308
    .local v2, "dWidth":D
    move-wide/from16 v5, v21

    .local v5, "dHeight":D
    goto :goto_4

    .line 310
    .end local v2    # "dWidth":D
    .end local v5    # "dHeight":D
    .end local v19    # "leftX":D
    .end local v21    # "rectHeight":D
    .restart local v3    # "leftX":D
    .restart local v6    # "rectHeight":D
    :cond_4
    move-wide/from16 v19, v3

    move-wide/from16 v21, v6

    .end local v3    # "leftX":D
    .end local v6    # "rectHeight":D
    .restart local v19    # "leftX":D
    .restart local v21    # "rectHeight":D
    sub-double v2, v10, v19

    .line 311
    .restart local v2    # "dWidth":D
    move-wide v5, v14

    .line 314
    .restart local v5    # "dHeight":D
    :goto_4
    const/4 v7, 0x4

    const/4 v4, 0x2

    filled-new-array {v7, v4}, [I

    move-result-object v7

    sget-object v4, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v7}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, [[D

    .line 315
    .local v7, "destCo":[[D
    if-ltz p1, :cond_6

    .line 316
    if-ltz p2, :cond_5

    .line 317
    const/16 v18, 0x0

    aget-object v4, v7, v18

    aput-wide v19, v4, v18

    .line 318
    aget-object v4, v7, v18

    add-double v24, v12, v5

    const/16 v16, 0x1

    aput-wide v24, v4, v16

    .line 319
    aget-object v4, v7, v16

    add-double v24, v19, v2

    aput-wide v24, v4, v18

    .line 320
    aget-object v4, v7, v16

    add-double v24, v12, v5

    aput-wide v24, v4, v16

    .line 321
    const/4 v4, 0x2

    aget-object v23, v7, v4

    aput-wide v19, v23, v18

    .line 322
    aget-object v4, v7, v4

    aput-wide v12, v4, v16

    .line 323
    const/4 v4, 0x3

    aget-object v17, v7, v4

    add-double v23, v19, v2

    aput-wide v23, v17, v18

    .line 324
    aget-object v4, v7, v4

    aput-wide v12, v4, v16

    goto/16 :goto_5

    .line 326
    :cond_5
    const/16 v16, 0x1

    const/16 v18, 0x0

    aget-object v23, v7, v18

    aput-wide v19, v23, v18

    .line 327
    aget-object v23, v7, v18

    aput-wide v8, v23, v16

    .line 328
    aget-object v23, v7, v16

    add-double v24, v19, v2

    aput-wide v24, v23, v18

    .line 329
    aget-object v23, v7, v16

    aput-wide v8, v23, v16

    .line 330
    const/4 v4, 0x2

    aget-object v23, v7, v4

    aput-wide v19, v23, v18

    .line 331
    aget-object v4, v7, v4

    sub-double v23, v8, v5

    aput-wide v23, v4, v16

    .line 332
    const/4 v4, 0x3

    aget-object v17, v7, v4

    add-double v23, v19, v2

    aput-wide v23, v17, v18

    .line 333
    aget-object v4, v7, v4

    sub-double v17, v8, v5

    aput-wide v17, v4, v16

    goto :goto_5

    .line 336
    :cond_6
    const/16 v16, 0x1

    const/16 v18, 0x0

    if-ltz p2, :cond_7

    .line 337
    aget-object v23, v7, v18

    sub-double v24, v10, v2

    aput-wide v24, v23, v18

    .line 338
    aget-object v23, v7, v18

    add-double v24, v12, v5

    aput-wide v24, v23, v16

    .line 339
    aget-object v23, v7, v16

    aput-wide v10, v23, v18

    .line 340
    aget-object v23, v7, v16

    add-double v24, v12, v5

    aput-wide v24, v23, v16

    .line 341
    const/4 v4, 0x2

    aget-object v23, v7, v4

    sub-double v24, v10, v2

    aput-wide v24, v23, v18

    .line 342
    aget-object v4, v7, v4

    aput-wide v12, v4, v16

    .line 343
    const/4 v4, 0x3

    aget-object v17, v7, v4

    aput-wide v10, v17, v18

    .line 344
    aget-object v4, v7, v4

    aput-wide v12, v4, v16

    goto :goto_5

    .line 346
    :cond_7
    aget-object v23, v7, v18

    sub-double v24, v10, v2

    aput-wide v24, v23, v18

    .line 347
    aget-object v23, v7, v18

    aput-wide v8, v23, v16

    .line 348
    aget-object v23, v7, v16

    aput-wide v10, v23, v18

    .line 349
    aget-object v23, v7, v16

    aput-wide v8, v23, v16

    .line 350
    const/4 v4, 0x2

    aget-object v23, v7, v4

    sub-double v24, v10, v2

    aput-wide v24, v23, v18

    .line 351
    aget-object v4, v7, v4

    sub-double v23, v8, v5

    aput-wide v23, v4, v16

    .line 352
    const/4 v4, 0x3

    aget-object v17, v7, v4

    aput-wide v10, v17, v18

    .line 353
    aget-object v4, v7, v4

    sub-double v17, v8, v5

    aput-wide v17, v4, v16

    .line 358
    :goto_5
    return-object v7
.end method

.method private static inverseHorizontalCoordinate([[DDD)[[D
    .locals 12
    .param p0, "srcCo"    # [[D
    .param p1, "angle"    # D
    .param p3, "focus"    # D

    .line 362
    const/4 v0, 0x4

    const/4 v1, 0x2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    .line 364
    .local v0, "destCo":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 366
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v4, 0x0

    aget-wide v5, v3, v4

    div-double/2addr v5, p3

    invoke-static {v5, v6}, Ljava/lang/Math;->atan(D)D

    move-result-wide v5

    sub-double/2addr v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->tan(D)D

    move-result-wide v5

    mul-double/2addr v5, p3

    aput-wide v5, v2, v4

    .line 367
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v5, 0x1

    aget-wide v6, v3, v5

    aget-object v3, v0, v1

    aget-wide v8, v3, v4

    aget-object v3, v0, v1

    aget-wide v10, v3, v4

    mul-double/2addr v8, v10

    mul-double v10, p3, p3

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    div-double/2addr v6, p3

    aget-object v3, v0, v1

    aget-wide v3, v3, v4

    div-double/2addr v3, p3

    .line 368
    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    add-double/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v6, v3

    aput-wide v6, v2, v5

    .line 364
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 373
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private static inverseVerticalCoordinate([[DDD)[[D
    .locals 12
    .param p0, "srcCo"    # [[D
    .param p1, "angle"    # D
    .param p3, "focus"    # D

    .line 377
    const/4 v0, 0x4

    const/4 v1, 0x2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    .line 379
    .local v0, "destCo":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 380
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v4, 0x1

    aget-wide v5, v3, v4

    div-double/2addr v5, p3

    invoke-static {v5, v6}, Ljava/lang/Math;->atan(D)D

    move-result-wide v5

    sub-double/2addr v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->tan(D)D

    move-result-wide v5

    mul-double/2addr v5, p3

    aput-wide v5, v2, v4

    .line 381
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v5, 0x0

    aget-wide v6, v3, v5

    aget-object v3, v0, v1

    aget-wide v8, v3, v4

    aget-object v3, v0, v1

    aget-wide v10, v3, v4

    mul-double/2addr v8, v10

    mul-double v10, p3, p3

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    mul-double/2addr v6, v8

    div-double/2addr v6, p3

    aget-object v3, v0, v1

    aget-wide v3, v3, v4

    div-double/2addr v3, p3

    .line 382
    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    add-double/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    mul-double/2addr v6, v3

    aput-wide v6, v2, v5

    .line 379
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 386
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static isCoordinateError([III)Z
    .locals 12
    .param p0, "data"    # [I
    .param p1, "width"    # I
    .param p2, "height"    # I

    .line 128
    const/4 v0, 0x0

    .line 129
    .local v0, "result":I
    array-length v1, p0

    const/16 v2, 0x8

    if-eq v1, v2, :cond_0

    .line 130
    const/4 v0, 0x1

    .line 133
    :cond_0
    const/4 v1, 0x0

    aget v3, p0, v1

    const/4 v4, 0x1

    if-ltz v3, :cond_1

    aget v3, p0, v4

    if-gez v3, :cond_2

    .line 134
    :cond_1
    const/4 v0, 0x2

    .line 137
    :cond_2
    const/4 v3, 0x2

    aget v5, p0, v3

    const/4 v6, 0x3

    if-gt v5, p1, :cond_3

    aget v5, p0, v6

    if-gez v5, :cond_4

    .line 138
    :cond_3
    const/4 v0, 0x3

    .line 141
    :cond_4
    const/4 v5, 0x4

    aget v7, p0, v5

    const/4 v8, 0x5

    if-ltz v7, :cond_5

    aget v7, p0, v8

    if-le v7, p2, :cond_6

    .line 142
    :cond_5
    const/4 v0, 0x4

    .line 145
    :cond_6
    const/4 v7, 0x6

    aget v9, p0, v7

    const/4 v10, 0x7

    if-gt v9, p1, :cond_7

    aget v9, p0, v10

    if-le v9, p2, :cond_8

    .line 146
    :cond_7
    const/4 v0, 0x5

    .line 149
    :cond_8
    aget v9, p0, v1

    div-int/lit8 v11, p1, 0x2

    if-gt v9, v11, :cond_9

    aget v9, p0, v5

    div-int/lit8 v11, p1, 0x2

    if-le v9, v11, :cond_a

    .line 150
    :cond_9
    const/4 v0, 0x6

    .line 153
    :cond_a
    aget v9, p0, v3

    div-int/lit8 v11, p1, 0x2

    if-lt v9, v11, :cond_b

    aget v9, p0, v7

    div-int/lit8 v11, p1, 0x2

    if-ge v9, v11, :cond_c

    .line 154
    :cond_b
    const/4 v0, 0x7

    .line 157
    :cond_c
    aget v9, p0, v4

    div-int/lit8 v11, p2, 0x2

    if-gt v9, v11, :cond_d

    aget v9, p0, v6

    div-int/lit8 v11, p2, 0x2

    if-le v9, v11, :cond_e

    .line 158
    :cond_d
    const/16 v0, 0x8

    .line 161
    :cond_e
    aget v9, p0, v8

    div-int/lit8 v11, p2, 0x2

    if-lt v9, v11, :cond_f

    aget v9, p0, v10

    div-int/lit8 v11, p2, 0x2

    if-ge v9, v11, :cond_10

    .line 162
    :cond_f
    const/16 v0, 0x9

    .line 164
    :cond_10
    if-eqz v0, :cond_12

    .line 165
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "isCoordinateError: true, code:"

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v11, "Utility"

    invoke-static {v11, v9}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    array-length v9, p0

    if-ne v9, v2, :cond_11

    .line 167
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "value: "

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    aget v1, p0, v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v9, p0, v4

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, p0, v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, p0, v6

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, p0, v5

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, p0, v8

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v3, p0, v7

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    aget v2, p0, v10

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v11, v1}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_11
    return v4

    .line 171
    :cond_12
    return v1
.end method

.method public static mSleep(I)V
    .locals 2
    .param p0, "ms"    # I

    .line 468
    int-to-long v0, p0

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 471
    goto :goto_0

    .line 469
    :catch_0
    move-exception v0

    .line 470
    .local v0, "e":Ljava/lang/InterruptedException;
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    .line 472
    .end local v0    # "e":Ljava/lang/InterruptedException;
    :goto_0
    return-void
.end method

.method public static readSysfs(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "path"    # Ljava/lang/String;

    .line 36
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v1, 0x0

    const-string v2, "Utility"

    if-nez v0, :cond_0

    .line 37
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File not found: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 38
    return-object v1

    .line 41
    :cond_0
    const/4 v0, 0x0

    .line 42
    .local v0, "str":Ljava/lang/String;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    .local v3, "value":Ljava/lang/StringBuilder;
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "readSysfs path:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->d2(Ljava/lang/String;Ljava/lang/String;)V

    .line 46
    :try_start_0
    new-instance v4, Ljava/io/FileReader;

    invoke-direct {v4, p0}, Ljava/io/FileReader;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 47
    .local v4, "fr":Ljava/io/FileReader;
    :try_start_1
    new-instance v5, Ljava/io/BufferedReader;

    invoke-direct {v5, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 48
    .local v5, "br":Ljava/io/BufferedReader;
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    move-object v0, v6

    if-eqz v6, :cond_2

    .line 49
    if-eqz v0, :cond_1

    .line 50
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 52
    :cond_2
    nop

    .line 53
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 57
    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 53
    return-object v6

    .line 46
    :catchall_0
    move-exception v6

    :try_start_5
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v7

    :try_start_6
    invoke-virtual {v6, v7}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "str":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/StringBuilder;
    .end local v4    # "fr":Ljava/io/FileReader;
    .end local p0    # "path":Ljava/lang/String;
    :goto_1
    throw v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .end local v5    # "br":Ljava/io/BufferedReader;
    .restart local v0    # "str":Ljava/lang/String;
    .restart local v3    # "value":Ljava/lang/StringBuilder;
    .restart local v4    # "fr":Ljava/io/FileReader;
    .restart local p0    # "path":Ljava/lang/String;
    :catchall_2
    move-exception v5

    :try_start_7
    invoke-virtual {v4}, Ljava/io/FileReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v6

    :try_start_8
    invoke-virtual {v5, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local v0    # "str":Ljava/lang/String;
    .end local v3    # "value":Ljava/lang/StringBuilder;
    .end local p0    # "path":Ljava/lang/String;
    :goto_2
    throw v5
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 57
    .end local v4    # "fr":Ljava/io/FileReader;
    .restart local v0    # "str":Ljava/lang/String;
    .restart local v3    # "value":Ljava/lang/StringBuilder;
    .restart local p0    # "path":Ljava/lang/String;
    :catch_0
    move-exception v4

    .line 58
    .local v4, "e":Ljava/lang/Exception;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "IO Exception when read: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v2, v5, v4}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 59
    return-object v1
.end method

.method private static transformHorizontalCoordinate([[DDD)[[D
    .locals 12
    .param p0, "srcCo"    # [[D
    .param p1, "angle"    # D
    .param p3, "focus"    # D

    .line 281
    const/4 v0, 0x4

    const/4 v1, 0x2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    .line 283
    .local v0, "destCo":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 285
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v4, 0x1

    aget-wide v5, v3, v4

    aget-object v3, p0, v1

    const/4 v7, 0x0

    aget-wide v8, v3, v7

    aget-object v3, p0, v1

    aget-wide v10, v3, v7

    mul-double/2addr v8, v10

    mul-double v10, p3, p3

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    div-double/2addr v5, v8

    mul-double/2addr v5, p3

    aget-object v3, p0, v1

    aget-wide v8, v3, v7

    div-double/2addr v8, p3

    .line 286
    invoke-static {v8, v9}, Ljava/lang/Math;->atan(D)D

    move-result-wide v8

    add-double/2addr v8, p1

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    div-double/2addr v5, v8

    aput-wide v5, v2, v4

    .line 287
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    aget-wide v3, v3, v7

    div-double/2addr v3, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    add-double/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->tan(D)D

    move-result-wide v3

    mul-double/2addr v3, p3

    aput-wide v3, v2, v7

    .line 283
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 291
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method private static transformVerticalCoordinate([[DDD)[[D
    .locals 12
    .param p0, "srcCo"    # [[D
    .param p1, "angle"    # D
    .param p3, "focus"    # D

    .line 269
    const/4 v0, 0x4

    const/4 v1, 0x2

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[D

    .line 271
    .local v0, "destCo":[[D
    const/4 v1, 0x0

    .local v1, "i":I
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 272
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    const/4 v4, 0x0

    aget-wide v5, v3, v4

    aget-object v3, p0, v1

    const/4 v7, 0x1

    aget-wide v8, v3, v7

    aget-object v3, p0, v1

    aget-wide v10, v3, v7

    mul-double/2addr v8, v10

    mul-double v10, p3, p3

    add-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v8

    div-double/2addr v5, v8

    mul-double/2addr v5, p3

    aget-object v3, p0, v1

    aget-wide v8, v3, v7

    div-double/2addr v8, p3

    .line 273
    invoke-static {v8, v9}, Ljava/lang/Math;->atan(D)D

    move-result-wide v8

    add-double/2addr v8, p1

    invoke-static {v8, v9}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    div-double/2addr v5, v8

    aput-wide v5, v2, v4

    .line 274
    aget-object v2, v0, v1

    aget-object v3, p0, v1

    aget-wide v3, v3, v7

    div-double/2addr v3, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->atan(D)D

    move-result-wide v3

    add-double/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->tan(D)D

    move-result-wide v3

    mul-double/2addr v3, p3

    aput-wide v3, v2, v7

    .line 271
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 277
    .end local v1    # "i":I
    :cond_0
    return-object v0
.end method

.method public static writeSysfs(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5
    .param p0, "path"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/String;

    .line 64
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "writeSysfs path:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " value:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Utility"

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->d2(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 67
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "File not found: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;)V

    .line 68
    return v2

    .line 71
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/BufferedWriter;

    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, p0}, Ljava/io/FileWriter;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x40

    invoke-direct {v0, v3, v4}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    .local v0, "writer":Ljava/io/BufferedWriter;
    :try_start_1
    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 73
    nop

    .line 74
    :try_start_2
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 73
    const/4 v1, 0x1

    return v1

    .line 71
    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .end local p0    # "path":Ljava/lang/String;
    .end local p1    # "value":Ljava/lang/String;
    :goto_0
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 74
    .end local v0    # "writer":Ljava/io/BufferedWriter;
    .restart local p0    # "path":Ljava/lang/String;
    .restart local p1    # "value":Ljava/lang/String;
    :catch_0
    move-exception v0

    .line 75
    .local v0, "e":Ljava/lang/Exception;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "IO Exception when write: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3, v0}, Lcom/jmgo/vendor/middleware/utils/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Exception;)V

    .line 76
    return v2
.end method


# virtual methods
.method public Utility()V
    .locals 0

    .line 19
    return-void
.end method
