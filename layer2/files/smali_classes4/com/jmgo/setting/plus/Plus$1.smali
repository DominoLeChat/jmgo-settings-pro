.class Lcom/jmgo/setting/plus/Plus$1;
.super Ljava/lang/Object;
.source "Plus.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/jmgo/setting/plus/Plus;->attachSystemPage(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$row:Landroid/view/View;

.field final synthetic val$setChecked:Ljava/lang/reflect/Method;

.field final synthetic val$unit:Ljava/lang/Object;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/reflect/Method;Landroid/view/View;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 370
    iput-object p1, p0, Lcom/jmgo/setting/plus/Plus$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/jmgo/setting/plus/Plus$1;->val$setChecked:Ljava/lang/reflect/Method;

    iput-object p3, p0, Lcom/jmgo/setting/plus/Plus$1;->val$row:Landroid/view/View;

    iput-object p4, p0, Lcom/jmgo/setting/plus/Plus$1;->val$unit:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 373
    const-string v0, "invoke"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    if-eqz p3, :cond_0

    .line 374
    array-length p1, p3

    if-le p1, v2, :cond_0

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object p2, p3, v2

    invoke-virtual {p1, p2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 375
    :goto_0
    iget-object p2, p0, Lcom/jmgo/setting/plus/Plus$1;->val$context:Landroid/content/Context;

    invoke-static {p2, p1}, Lcom/jmgo/setting/plus/Plus;->access$000(Landroid/content/Context;Z)V

    .line 376
    iget-object p2, p0, Lcom/jmgo/setting/plus/Plus$1;->val$setChecked:Ljava/lang/reflect/Method;

    iget-object p3, p0, Lcom/jmgo/setting/plus/Plus$1;->val$row:Landroid/view/View;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    new-array v0, v2, [Ljava/lang/Object;

    aput-object p1, v0, v1

    invoke-virtual {p2, p3, v0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 377
    iget-object p1, p0, Lcom/jmgo/setting/plus/Plus$1;->val$unit:Ljava/lang/Object;

    return-object p1

    .line 379
    :cond_1
    const-string v0, "hashCode"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 380
    invoke-static {p1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    .line 382
    :cond_2
    const-string v0, "equals"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    if-eqz p3, :cond_3

    .line 383
    array-length p2, p3

    if-lez p2, :cond_3

    aget-object p2, p3, v1

    if-ne p1, p2, :cond_3

    const/4 v1, 0x1

    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    .line 385
    :cond_4
    const-string p1, "Stock layout toggle"

    return-object p1
.end method
