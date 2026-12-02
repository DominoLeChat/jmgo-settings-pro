.class public final Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;
.super Ljava/lang/Object;
.source "ProjectorHealthState.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/ProjectorHealthState;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Result"
.end annotation


# instance fields
.field public final level:I

.field public final reason:Ljava/lang/String;


# direct methods
.method private constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->level:I

    iput-object p2, p0, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;->reason:Ljava/lang/String;

    return-void
.end method

.method synthetic constructor <init>(ILjava/lang/String;Lcom/jmgo/setting/recovery/ProjectorHealthState$1;)V
    .locals 0

    .line 11
    invoke-direct {p0, p1, p2}, Lcom/jmgo/setting/recovery/ProjectorHealthState$Result;-><init>(ILjava/lang/String;)V

    return-void
.end method
