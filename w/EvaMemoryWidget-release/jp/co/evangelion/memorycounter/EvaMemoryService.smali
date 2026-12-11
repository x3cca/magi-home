.class public Ljp/co/evangelion/memorycounter/EvaMemoryService;
.super Landroid/app/Service;


# static fields
.field private static final i:[I

.field private static final m:Landroid/content/IntentFilter;

.field private static final n:Landroid/content/BroadcastReceiver;


# instance fields
.field private a:Z

.field private b:Ljava/util/Map;

.field private c:Ljp/co/evangelion/memorycounter/b;

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:F

.field private j:[I

.field private k:I

.field private l:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0xd

    new-array v0, v0, [I

    fill-array-data v0, :array_1e

    sput-object v0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->i:[I

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->m:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v0, Ljp/co/evangelion/memorycounter/a;

    invoke-direct {v0}, Ljp/co/evangelion/memorycounter/a;-><init>()V

    sput-object v0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->n:Landroid/content/BroadcastReceiver;

    return-void

    nop

    :array_1e
    .array-data 4
        0x7f020001
        0x7f020006
        0x7f020007
        0x7f020008
        0x7f020009
        0x7f02000a
        0x7f02000b
        0x7f02000c
        0x7f02000d
        0x7f020002
        0x7f020003
        0x7f020004
        0x7f020005
    .end array-data
.end method

.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->b:Ljava/util/Map;

    new-instance v0, Ljp/co/evangelion/memorycounter/b;

    invoke-direct {v0}, Ljp/co/evangelion/memorycounter/b;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->c:Ljp/co/evangelion/memorycounter/b;

    iput v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    iput v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->e:I

    iput v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->f:I

    iput v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->g:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->h:F

    const/16 v0, 0x13

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    iput v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    const/16 v0, 0x74

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    return-void
.end method

.method private a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;
    .registers 11

    const/16 v6, 0xff

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->b:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    :goto_f
    return-object v0

    :cond_10
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    :try_start_15
    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    if-eqz p2, :cond_62

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "HelveticaNeueLTPro-BdCn.otf"

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v3

    const/16 v0, 0x2a

    :goto_2a
    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v0, v0

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setTextSize(F)V
    :try_end_31
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_15 .. :try_end_31} :catch_6f

    :goto_31
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v0, 0x78

    invoke-virtual {v4, v6, v6, v0, v1}, Landroid/graphics/Paint;->setARGB(IIII)V

    invoke-virtual {v4}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v0, v0

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v3, v5

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v5, v0, [F

    invoke-virtual {v4, p1, v5}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    move-result v6

    move v0, v1

    move v1, v2

    :goto_5a
    if-ge v0, v6, :cond_7a

    aget v7, v5, v0

    add-float/2addr v1, v7

    add-int/lit8 v0, v0, 0x1

    goto :goto_5a

    :cond_62
    :try_start_62
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v3, "HelveticaNeueLTPro-Md.otf"

    invoke-static {v0, v3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    :try_end_6b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_62 .. :try_end_6b} :catch_6f

    move-result-object v3

    const/16 v0, 0x15

    goto :goto_2a

    :catch_6f
    move-exception v0

    const-string v3, "EvaMemory"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_31

    :cond_7a
    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v1, v3, 0x1

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v3, v3

    invoke-virtual {v1, p1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->b:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_f
.end method

.method private static a()Ljava/lang/String;
    .registers 6

    const-string v1, ""

    const/4 v0, 0x2

    :try_start_3
    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "/system/bin/cat"

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, "/proc/meminfo"

    aput-object v3, v0, v2

    new-instance v2, Ljava/lang/ProcessBuilder;

    invoke-direct {v2, v0}, Ljava/lang/ProcessBuilder;-><init>([Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/ProcessBuilder;->start()Ljava/lang/Process;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Process;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    const/16 v0, 0x400

    new-array v3, v0, [B
    :try_end_20
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_20} :catch_43

    move-object v0, v1

    :goto_21
    :try_start_21
    invoke-virtual {v2, v3}, Ljava/io/InputStream;->read([B)I

    move-result v1

    const/4 v4, -0x1

    if-eq v1, v4, :cond_3f

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    new-instance v4, Ljava/lang/String;

    invoke-direct {v4, v3}, Ljava/lang/String;-><init>([B)V

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_21

    :cond_3f
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_42
    .catch Ljava/io/IOException; {:try_start_21 .. :try_end_42} :catch_4b

    :goto_42
    return-object v0

    :catch_43
    move-exception v0

    move-object v5, v0

    move-object v0, v1

    move-object v1, v5

    :goto_47
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_42

    :catch_4b
    move-exception v1

    goto :goto_47
.end method

.method private a(I)Ljava/lang/String;
    .registers 13

    const/16 v9, 0x64

    const/16 v8, 0xa

    rem-int/lit16 v0, p1, 0x3e8

    rem-int/lit8 v0, v0, 0x64

    rem-int/lit8 v3, v0, 0xa

    rem-int/lit16 v0, p1, 0x3e8

    rem-int/lit8 v0, v0, 0x64

    div-int/lit8 v4, v0, 0xa

    rem-int/lit16 v0, p1, 0x3e8

    div-int/lit8 v5, v0, 0x64

    const-string v0, " "

    const-string v1, " "

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    const/16 v6, 0x1e

    if-ge v2, v6, :cond_7d

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    if-gt v2, v3, :cond_41

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    :goto_2b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_41
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget v6, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    add-int v7, v3, v4

    if-gt v6, v7, :cond_58

    if-lt p1, v8, :cond_96

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    sub-int/2addr v0, v3

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_2b

    :cond_58
    if-lt p1, v8, :cond_5e

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :cond_5e
    iget v6, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    add-int v7, v3, v4

    add-int/2addr v7, v5

    if-gt v6, v7, :cond_73

    if-lt p1, v9, :cond_96

    iget v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    sub-int/2addr v1, v3

    sub-int/2addr v1, v4

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_2b

    :cond_73
    if-lt p1, v9, :cond_96

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_2b

    :cond_7d
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    if-lt p1, v8, :cond_94

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_87
    if-lt p1, v9, :cond_90

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    move-object v1, v2

    move-object v2, v3

    goto :goto_2b

    :cond_90
    move-object v0, v1

    move-object v1, v2

    move-object v2, v3

    goto :goto_2b

    :cond_94
    move-object v2, v0

    goto :goto_87

    :cond_96
    move-object v10, v1

    move-object v1, v0

    move-object v0, v10

    goto :goto_2b
.end method

.method private a(Landroid/content/Context;J)V
    .registers 9

    const/4 v2, 0x0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/co/evangelion/memorycounter/EvaMemoryService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.memory.EvaMemoryService.MY_DRAW_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p1, v2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v0, "alarm"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    iget-boolean v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    if-eqz v2, :cond_29

    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v3, p2

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :cond_29
    return-void
.end method

.method private a(Landroid/widget/RemoteViews;)V
    .registers 5

    const v0, 0x7f07000f

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070010

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070011

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070012

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x3

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070013

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x4

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070014

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x5

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070015

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x6

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070016

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/4 v2, 0x7

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070017

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0x8

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070018

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0x9

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070019

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xa

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001a

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xb

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001b

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xc

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001c

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xd

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001d

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xe

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001e

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0xf

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f07001f

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0x10

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070020

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0x11

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070021

    iget-object v1, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const/16 v2, 0x12

    aget v1, v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 4

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/memorycounter/EvaMemoryService;->n:Landroid/content/BroadcastReceiver;

    sget-object v2, Ljp/co/evangelion/memorycounter/EvaMemoryService;->m:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .registers 5

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/memorycounter/EvaMemoryService;->n:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/memorycounter/EvaMemoryService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "jp.co.evangelion.memory.EvaMemoryService.MY_DRAW_ACTION"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, v3, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    iget-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->b:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->b:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 15

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/memorycounter/EvaMemoryService;->n:Landroid/content/BroadcastReceiver;

    sget-object v4, Ljp/co/evangelion/memorycounter/EvaMemoryService;->m:Landroid/content/IntentFilter;

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    if-nez v3, :cond_27

    move v2, v1

    :goto_16
    iget-object v3, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    array-length v3, v3

    if-ge v2, v3, :cond_25

    iget-object v3, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const v4, 0x7f020005

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_16

    :cond_25
    const-string v2, "jp.co.evangelion.memory.EvaMemoryService.MY_DRAW_ACTION"

    :cond_27
    iget v3, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    const/16 v4, 0x32

    if-le v3, v4, :cond_31

    const/16 v3, 0x32

    iput v3, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    :cond_31
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x7f030000

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const-string v5, "pref"

    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    const-string v6, "jp.co.evangelion.memory.EvaMemoryService.MY_TOUCH_ACTION"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    iget-boolean v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    if-nez v2, :cond_1b9

    :goto_53
    iput-boolean v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "onDisplay"

    iget-boolean v5, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    invoke-interface {v0, v2, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/16 v0, 0x74

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-wide/16 v5, 0xfa0

    invoke-direct {p0, v0, v5, v6}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/content/Context;J)V

    :cond_73
    const v0, 0x7f070006

    const-string v2, "GB"

    const/4 v5, 0x0

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f07000b

    const-string v2, "GB"

    const/4 v5, 0x0

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iget-boolean v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a:Z

    if-eqz v0, :cond_24b

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    if-eqz v0, :cond_9b

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    const/16 v2, 0x1e

    if-le v0, v2, :cond_22a

    :cond_9b
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v0, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    iget-wide v5, v2, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    const-wide/32 v7, 0x100000

    div-long/2addr v5, v7

    const-wide/16 v7, 0x400

    div-long/2addr v5, v7

    long-to-int v0, v5

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->f:I

    invoke-static {}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    const-string v2, ":"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5

    long-to-int v0, v5

    div-int/lit16 v0, v0, 0x400
    div-int/lit16 v0, v0, 0x400

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->g:I

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->g:I

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->f:I

    sub-int/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->e:I

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->e:I

    int-to-float v0, v0

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->g:I

    int-to-float v2, v2

    div-float/2addr v0, v2

    const/high16 v2, 0x43b40000    # 360.0f

    mul-float/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->h:F

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    if-nez v0, :cond_1bc

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    invoke-direct {p0, v4}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/widget/RemoteViews;)V

    const v0, 0x7f07000d

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->c:Ljp/co/evangelion/memorycounter/b;

    const/4 v2, 0x0

    invoke-static {v2}, Ljp/co/evangelion/memorycounter/b;->a(F)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_10c
    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->e:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x2

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    const/4 v7, 0x3

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const v6, 0x7f070003

    const/4 v7, 0x1

    invoke-direct {p0, v2, v7}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v2, 0x7f070004

    const/4 v6, 0x1

    invoke-direct {p0, v5, v6}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v2, 0x7f070005

    const/4 v5, 0x1

    invoke-direct {p0, v0, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->f:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v5, 0x1

    invoke-virtual {v0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x1

    const/4 v6, 0x2

    invoke-virtual {v0, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    const/4 v7, 0x3

    invoke-virtual {v0, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const v6, 0x7f070008

    const/4 v7, 0x1

    invoke-direct {p0, v2, v7}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v2, 0x7f070009

    const/4 v6, 0x1

    invoke-direct {p0, v5, v6}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v2, 0x7f07000a

    const/4 v5, 0x1

    invoke-direct {p0, v0, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_17e
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "jp.co.evangelion.memory.EvaMemoryService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/4 v5, 0x0

    invoke-static {v3, v2, v0, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v2, 0x7f070000

    invoke-virtual {v4, v2, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    new-instance v0, Landroid/content/ComponentName;

    const-class v2, Ljp/co/evangelion/memorycounter/EvaMemoryWidgetProvider;

    invoke-direct {v0, v3, v2}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    invoke-virtual {v2, v0, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    const/16 v2, 0x1e

    if-ge v0, v2, :cond_37f

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-wide/16 v2, 0x32

    invoke-direct {p0, v0, v2, v3}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/content/Context;J)V

    :cond_1b2
    :goto_1b2
    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    :goto_1b8
    return v1

    :cond_1b9
    move v0, v1

    goto/16 :goto_53

    :cond_1bc
    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    const/16 v2, 0x1e

    if-gt v0, v2, :cond_20e

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->k:I

    const/16 v2, 0x1e

    if-ne v0, v2, :cond_1de

    move v0, v1

    :goto_1cf
    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    array-length v2, v2

    if-ge v0, v2, :cond_20b

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const v5, 0x7f020005

    aput v5, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1cf

    :cond_1de
    move v0, v1

    :goto_1df
    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    if-ge v0, v2, :cond_1f3

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    iget-object v5, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    add-int/lit8 v6, v0, 0x1

    aget v5, v5, v6

    aput v5, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1df

    :cond_1f3
    iget-object v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    array-length v2, v2

    add-int/lit8 v2, v2, -0x1

    sget-object v5, Ljp/co/evangelion/memorycounter/EvaMemoryService;->i:[I

    sget-object v6, Ljp/co/evangelion/memorycounter/EvaMemoryService;->i:[I

    array-length v6, v6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v7

    int-to-double v9, v6

    mul-double v6, v7, v9

    double-to-int v6, v6

    aget v5, v5, v6

    aput v5, v0, v2

    :cond_20b
    invoke-direct {p0, v4}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/widget/RemoteViews;)V

    :cond_20e
    const v0, 0x7f07000d

    const-string v2, "setAlpha"

    const/16 v5, 0xff

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07000d

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->c:Ljp/co/evangelion/memorycounter/b;

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->h:F

    invoke-static {v2}, Ljp/co/evangelion/memorycounter/b;->a(F)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto/16 :goto_10c

    :catch_228
    move-exception v0

    goto :goto_1b8

    :cond_22a
    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->h:F

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->d:I

    int-to-float v2, v2

    const/high16 v5, 0x41f00000    # 30.0f

    div-float/2addr v2, v5

    mul-float/2addr v0, v2

    const v2, 0x7f07000d

    const-string v5, "setAlpha"

    const/16 v6, 0xff

    invoke-virtual {v4, v2, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v2, 0x7f07000d

    iget-object v5, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->c:Ljp/co/evangelion/memorycounter/b;

    invoke-static {v0}, Ljp/co/evangelion/memorycounter/b;->a(F)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v4, v2, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto/16 :goto_10c

    :cond_24b
    const v0, 0x7f070001

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    move v0, v1

    :goto_256
    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    array-length v2, v2

    if-ge v0, v2, :cond_265

    iget-object v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->j:[I

    const v5, 0x7f020005

    aput v5, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_256

    :cond_265
    invoke-direct {p0, v4}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/widget/RemoteViews;)V

    const v0, 0x7f07000f

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070010

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070011

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070012

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070013

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070014

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070015

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070016

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070017

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070018

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070019

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001a

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001b

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001c

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001d

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001e

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07001f

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070020

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070021

    const-string v2, "setAlpha"

    const/16 v5, 0x7f

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070003

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070004

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070005

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070008

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070009

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f07000a

    const-string v2, "-"

    const/4 v5, 0x1

    invoke-direct {p0, v2, v5}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Ljava/lang/String;Z)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f07000d

    const-string v2, "setAlpha"

    const/4 v5, 0x0

    invoke-virtual {v4, v0, v2, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    goto/16 :goto_17e

    :cond_37f
    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    if-lez v0, :cond_1b2

    iget v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    add-int/lit8 v0, v0, -0x4

    iput v0, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-wide/16 v2, 0xfa0

    invoke-direct {p0, v0, v2, v3}, Ljp/co/evangelion/memorycounter/EvaMemoryService;->a(Landroid/content/Context;J)V

    const-string v0, "EvaMemory"

    iget v2, p0, Ljp/co/evangelion/memorycounter/EvaMemoryService;->l:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_39d
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_39d} :catch_228

    goto/16 :goto_1b2
.end method
