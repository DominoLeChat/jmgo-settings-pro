.class public Lcom/jmgo/vendor/middleware/utils/JmGOSystemProperties;
.super Ljava/lang/Object;
.source "JmGOSystemProperties.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "def"    # Ljava/lang/String;

    .line 8
    invoke-static {p0, p1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getBoolean(Ljava/lang/String;Z)Z
    .locals 1
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "def"    # Z

    .line 12
    invoke-static {p0, p1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getInt(Ljava/lang/String;I)I
    .locals 1
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "def"    # I

    .line 16
    invoke-static {p0, p1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getLong(Ljava/lang/String;J)J
    .locals 2
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "def"    # J

    .line 20
    invoke-static {p0, p1, p2}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static set(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .param p0, "key"    # Ljava/lang/String;
    .param p1, "val"    # Ljava/lang/String;

    .line 24
    invoke-static {p0, p1}, Lcom/jmgo/vendor/middleware/utils/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    return-void
.end method
