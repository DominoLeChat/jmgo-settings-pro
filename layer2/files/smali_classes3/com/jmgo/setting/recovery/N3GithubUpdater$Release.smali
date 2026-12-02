.class final Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;
.super Ljava/lang/Object;
.source "N3GithubUpdater.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/N3GithubUpdater;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Release"
.end annotation


# instance fields
.field final assetUrl:Ljava/lang/String;

.field final code:I

.field final digest:Ljava/lang/String;

.field final displayVersion:Ljava/lang/String;

.field final size:J

.field final tag:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    iput p1, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->code:I

    iput-object p2, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->tag:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->assetUrl:Ljava/lang/String;

    .line 208
    iput-object p4, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->digest:Ljava/lang/String;

    iput-wide p5, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->size:J

    iput-object p7, p0, Lcom/jmgo/setting/recovery/N3GithubUpdater$Release;->displayVersion:Ljava/lang/String;

    .line 209
    return-void
.end method
