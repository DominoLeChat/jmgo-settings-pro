.class final Lio/github/jmgotemp/HippoConfig$Result;
.super Ljava/lang/Object;
.source "HippoConfig.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lio/github/jmgotemp/HippoConfig;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field dir:Ljava/lang/String;

.field final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field xml:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lio/github/jmgotemp/HippoConfig$Result;->files:Ljava/util/List;

    return-void
.end method
