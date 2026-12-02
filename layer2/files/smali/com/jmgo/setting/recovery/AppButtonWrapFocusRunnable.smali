.class public final Lcom/jmgo/setting/recovery/AppButtonWrapFocusRunnable;
.super Ljava/lang/Object;
.source "AppButtonWrapFocusRunnable.java"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final position:I

.field private final recycler:Landroidx/recyclerview/widget/RecyclerView;


# direct methods
.method public constructor <init>(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/AppButtonWrapFocusRunnable;->recycler:Landroidx/recyclerview/widget/RecyclerView;

    iput p2, p0, Lcom/jmgo/setting/recovery/AppButtonWrapFocusRunnable;->position:I

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/jmgo/setting/recovery/AppButtonWrapFocusRunnable;->recycler:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Lcom/jmgo/setting/recovery/AppButtonWrapFocusRunnable;->position:I

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForAdapterPosition(I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    move-result-object v2

    if-eqz v2, :cond_0

    iget-object v2, v2, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;->itemView:Landroid/view/View;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Landroid/view/View;->requestFocus()Z

    :cond_1
    return-void
.end method
