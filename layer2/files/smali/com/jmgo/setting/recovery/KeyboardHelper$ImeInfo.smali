.class public final Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;
.super Ljava/lang/Object;
.source "KeyboardHelper.java"


# instance fields
.field public final id:Ljava/lang/String;

.field public final label:Ljava/lang/String;

.field public final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;->label:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;->id:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/KeyboardHelper$ImeInfo;->packageName:Ljava/lang/String;

    return-void
.end method
