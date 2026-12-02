.class public final synthetic Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda0;->f$0:Z

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-boolean v0, p0, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$$ExternalSyntheticLambda0;->f$0:Z

    check-cast p1, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;

    invoke-static {v0, p1}, Lcom/jmgo/setting/recovery/AirMouseNodeInteractor;->lambda$best$0(ZLcom/jmgo/setting/recovery/AirMouseNodeInteractor$Candidate;)I

    move-result p1

    return p1
.end method
