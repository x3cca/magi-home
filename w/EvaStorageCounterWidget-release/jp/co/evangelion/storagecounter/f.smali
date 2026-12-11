.class public final Ljp/co/evangelion/storagecounter/f;
.super Ljava/lang/Object;


# static fields
.field private static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "B"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "KB"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "MB"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "GB"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "TB"

    aput-object v2, v0, v1

    sput-object v0, Ljp/co/evangelion/storagecounter/f;->a:[Ljava/lang/String;

    return-void
.end method

.method private static a(Ljava/io/File;)J
    .registers 6

    const-wide/16 v0, 0x0

    :try_start_2
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getAvailableBlocks()I
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_13} :catch_17

    move-result v0

    int-to-long v0, v0

    mul-long/2addr v0, v3

    :goto_16
    return-wide v0

    :catch_17
    move-exception v2

    const-string v3, "StorageManager"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_16
.end method

.method public static a()Ljp/co/evangelion/storagecounter/e;
    .registers 6

    new-instance v0, Ljp/co/evangelion/storagecounter/e;

    invoke-direct {v0}, Ljp/co/evangelion/storagecounter/e;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getDataDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/storagecounter/f;->a(Ljava/io/File;)J

    move-result-wide v2

    invoke-static {v1}, Ljp/co/evangelion/storagecounter/f;->b(Ljava/io/File;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5, v0}, Ljp/co/evangelion/storagecounter/f;->a(JJLjp/co/evangelion/storagecounter/e;)Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    return-object v0
.end method

.method private static a(JJLjp/co/evangelion/storagecounter/e;)Ljp/co/evangelion/storagecounter/e;
    .registers 13

    const-wide/high16 v6, 0x4090000000000000L    # 1024.0

    long-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    invoke-static {v6, v7}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-int v2, v0

    long-to-double v0, p0

    int-to-double v3, v2

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    div-double/2addr v0, v3

    const-wide v3, 0x408f400000000000L    # 1000.0

    cmpl-double v3, v0, v3

    if-lez v3, :cond_26

    add-int/lit8 v2, v2, 0x1

    long-to-double v0, p0

    int-to-double v3, v2

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    div-double/2addr v0, v3

    :cond_26
    new-instance v3, Ljava/text/DecimalFormat;

    const-string v4, "##0.00"

    invoke-direct {v3, v4}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0, v1}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p4, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    sget-object v0, Ljp/co/evangelion/storagecounter/f;->a:[Ljava/lang/String;

    aget-object v0, v0, v2

    iput-object v0, p4, Ljp/co/evangelion/storagecounter/e;->b:Ljava/lang/String;

    long-to-double v0, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->log10(D)D

    move-result-wide v0

    invoke-static {v6, v7}, Ljava/lang/Math;->log10(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    double-to-int v0, v0

    new-instance v1, Ljava/text/DecimalFormat;

    const-string v2, "##0"

    invoke-direct {v1, v2}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    long-to-double v2, p2

    int-to-double v4, v0

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    div-double/2addr v2, v4

    invoke-virtual {v1, v2, v3}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p4, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    sget-object v1, Ljp/co/evangelion/storagecounter/f;->a:[Ljava/lang/String;

    aget-object v0, v1, v0

    iput-object v0, p4, Ljp/co/evangelion/storagecounter/e;->d:Ljava/lang/String;

    return-object p4
.end method

.method private static b(Ljava/io/File;)J
    .registers 6

    const-wide/16 v0, 0x0

    :try_start_2
    new-instance v2, Landroid/os/StatFs;

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockSize()I

    move-result v3

    int-to-long v3, v3

    invoke-virtual {v2}, Landroid/os/StatFs;->getBlockCount()I
    :try_end_13
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_13} :catch_17

    move-result v0

    int-to-long v0, v0

    mul-long/2addr v0, v3

    :goto_16
    return-wide v0

    :catch_17
    move-exception v2

    const-string v3, "StorageManager"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_16
.end method

.method public static b()Ljp/co/evangelion/storagecounter/e;
    .registers 6

    new-instance v0, Ljp/co/evangelion/storagecounter/e;

    invoke-direct {v0}, Ljp/co/evangelion/storagecounter/e;-><init>()V

    invoke-static {}, Ljp/co/evangelion/storagecounter/f;->c()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/storagecounter/f;->a(Ljava/io/File;)J

    move-result-wide v2

    invoke-static {v1}, Ljp/co/evangelion/storagecounter/f;->b(Ljava/io/File;)J

    move-result-wide v4

    invoke-static {v2, v3, v4, v5, v0}, Ljp/co/evangelion/storagecounter/f;->a(JJLjp/co/evangelion/storagecounter/e;)Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    :cond_1b
    return-object v0
.end method

.method private static c()Z
    .registers 3

    const/4 v0, 0x0

    :try_start_1
    invoke-static {}, Landroid/os/Environment;->getExternalStorageState()Ljava/lang/String;

    move-result-object v1

    const-string v2, "mounted"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_a} :catch_f

    move-result v1

    if-eqz v1, :cond_e

    const/4 v0, 0x1

    :cond_e
    :goto_e
    return v0

    :catch_f
    move-exception v1

    const-string v2, "StorageManager"

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e
.end method
