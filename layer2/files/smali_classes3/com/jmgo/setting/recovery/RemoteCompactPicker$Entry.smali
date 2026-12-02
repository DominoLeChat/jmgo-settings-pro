.class final Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;
.super Ljava/lang/Object;
.source "RemoteCompactPicker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/jmgo/setting/recovery/RemoteCompactPicker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final icon:Landroid/graphics/drawable/Drawable;

.field final id:Ljava/lang/String;

.field final installedAt:J

.field final name:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;J)V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->id:Ljava/lang/String;

    iput-object p2, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->name:Ljava/lang/String;

    iput-object p3, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->icon:Landroid/graphics/drawable/Drawable;

    iput-wide p4, p0, Lcom/jmgo/setting/recovery/RemoteCompactPicker$Entry;->installedAt:J

    return-void
.end method
