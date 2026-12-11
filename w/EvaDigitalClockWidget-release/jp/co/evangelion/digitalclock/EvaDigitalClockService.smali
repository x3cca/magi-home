.class public Ljp/co/evangelion/digitalclock/EvaDigitalClockService;
.super Landroid/app/Service;


# static fields
.field private static final e:Landroid/content/IntentFilter;

.field private static final f:Landroid/content/BroadcastReceiver;


# instance fields
.field private a:Z

.field private b:I

.field private c:Ljava/util/Map;

.field private d:Ljava/util/Map;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    sput-object v0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.DATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    sget-object v0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    new-instance v0, Ljp/co/evangelion/digitalclock/a;

    invoke-direct {v0}, Ljp/co/evangelion/digitalclock/a;-><init>()V

    sput-object v0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->f:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a:Z

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->b:I

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->c:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->d:Ljava/util/Map;

    return-void
.end method

.method private a(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 12

    const/16 v6, 0xff

    const/4 v5, 0x1

    const/4 v2, 0x0

    const/16 v8, 0x33

    const/4 v1, 0x0

    if-ne p2, v8, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->c:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1e

    :cond_13
    :goto_13
    return-object v0

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->d:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_13

    :cond_1e
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    :try_start_23
    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v4, 0x0

    invoke-virtual {p0, v0, v4}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    if-ne p2, v8, :cond_6e

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v4, "HelveticaNeueLTPro-BdCn.otf"

    invoke-static {v0, v4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    :goto_36
    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;
    :try_end_39
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_23 .. :try_end_39} :catch_79

    :goto_39
    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v0, 0x78

    invoke-virtual {v3, v6, v6, v0, v1}, Landroid/graphics/Paint;->setARGB(IIII)V

    int-to-float v0, p2

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float v0, v0

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v5, v0, [F

    invoke-virtual {v3, p1, v5}, Landroid/graphics/Paint;->getTextWidths(Ljava/lang/String;[F)I

    move-result v6

    move v0, v1

    move v1, v2

    :goto_66
    if-ge v0, v6, :cond_84

    aget v7, v5, v0

    add-float/2addr v1, v7

    add-int/lit8 v0, v0, 0x1

    goto :goto_66

    :cond_6e
    :try_start_6e
    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v4, "HelveticaNeueLTPro-Cn.otf"

    invoke-static {v0, v4}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;
    :try_end_77
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_6e .. :try_end_77} :catch_79

    move-result-object v0

    goto :goto_36

    :catch_79
    move-exception v0

    const-string v4, "EvaDClock"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_39

    :cond_84
    float-to-double v0, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    add-int/lit8 v1, v4, 0x1

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float v4, v4

    invoke-virtual {v1, p1, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-ne p2, v8, :cond_a4

    iget-object v1, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->c:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_13

    :cond_a4
    iget-object v1, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->d:Ljava/util/Map;

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_13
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

    sget-object v1, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->f:Landroid/content/BroadcastReceiver;

    sget-object v2, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .registers 6

    const/4 v4, 0x0

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "jp.co.evangelion.digitalclock.EvaDigitalClockService.ACTION_START_MY_ALARM"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {v0, v3, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->c:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->d:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iput-object v4, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->c:Ljava/util/Map;

    iput-object v4, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->d:Ljava/util/Map;

    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 17

    :try_start_0
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->f:Landroid/content/BroadcastReceiver;

    sget-object v2, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->e:Landroid/content/IntentFilter;

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v7

    new-instance v8, Landroid/widget/RemoteViews;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    const v1, 0x7f030002

    invoke-direct {v8, v0, v1}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "pref"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/ContextWrapper;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    const-string v1, "jp.co.evangelion.digitalclock.EvaDigitalClockService.ACTION_TOUCH"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "jp.co.evangelion.nervagentapps.intent.change_screen"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "FUNCTION"

    const-string v2, "CAHNGE_SCREEN"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "screen"

    const-string v2, "alarm"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_45} :catch_2ae

    const/4 v1, 0x0

    const/4 v2, 0x0

    :try_start_47
    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_4e
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_47 .. :try_end_4e} :catch_348
    .catch Ljava/lang/Exception; {:try_start_47 .. :try_end_4e} :catch_2ae

    :cond_4e
    :goto_4e
    :try_start_4e
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v9

    iget-boolean v0, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a:Z

    if-eqz v0, :cond_294

    invoke-virtual {v9}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "Z"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "yyyy"

    invoke-direct {v2, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/text/SimpleDateFormat;

    const-string v4, "M"

    invoke-direct {v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v10, Ljava/text/SimpleDateFormat;

    const-string v4, "d"

    invoke-direct {v10, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v11, Ljava/text/SimpleDateFormat;

    const-string v4, "HH"

    invoke-direct {v11, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v12, Ljava/text/SimpleDateFormat;

    const-string v4, "mm"

    invoke-direct {v12, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "GMT"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v5, 0x0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x2

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v10, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v12, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    const v10, 0x7f070003

    const-string v11, "setAlpha"

    const/16 v12, 0xff

    invoke-virtual {v8, v10, v11, v12}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    :goto_d0
    const v10, 0x7f070004

    const/16 v11, 0x14

    invoke-direct {p0, v6, v11}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v8, v10, v6}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v6, 0x7f070005

    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-virtual {v5, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x14

    invoke-direct {p0, v10, v11}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v8, v6, v10}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v6, 0x7f070006

    const/4 v10, 0x1

    const/4 v11, 0x2

    invoke-virtual {v5, v10, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v10, 0x14

    invoke-direct {p0, v5, v10}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v8, v6, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v5, 0x7f070007

    const/4 v6, 0x0

    const/4 v10, 0x1

    invoke-virtual {v4, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v10, 0x14

    invoke-direct {p0, v6, v10}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v8, v5, v6}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v5, 0x7f070008

    const/4 v6, 0x1

    const/4 v10, 0x2

    invoke-virtual {v4, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v10, 0x14

    invoke-direct {p0, v6, v10}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v8, v5, v6}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v5, 0x7f070009

    const/4 v6, 0x2

    const/4 v10, 0x3

    invoke-virtual {v4, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    const/16 v10, 0x14

    invoke-direct {p0, v6, v10}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {v8, v5, v6}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v5, 0x7f07000a

    const/4 v6, 0x3

    const/4 v10, 0x4

    invoke-virtual {v4, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x14

    invoke-direct {p0, v4, v6}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v8, v5, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v4, 0x7f07000b

    const-string v5, "."

    const/16 v6, 0x14

    invoke-direct {p0, v5, v6}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v4, 0x2

    invoke-virtual {v9, v4}, Ljava/util/Calendar;->get(I)I

    move-result v4

    const/16 v5, 0x9

    if-ge v4, v5, :cond_2b0

    const v4, 0x7f07000c

    invoke-virtual {v8, v4}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v4, 0x7f07000c

    new-instance v5, Landroid/widget/RemoteViews;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const v10, 0x7f030003

    invoke-direct {v5, v6, v10}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    const v4, 0x7f07000d

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x14

    invoke-direct {p0, v3, v5}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v8, v4, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_189
    const v3, 0x7f07000f

    const-string v4, "."

    const/16 v5, 0x14

    invoke-direct {p0, v4, v5}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v8, v3, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v3, 0x5

    invoke-virtual {v9, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/16 v4, 0xa

    if-ge v3, v4, :cond_2ee

    const v3, 0x7f070010

    invoke-virtual {v8, v3}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v3, 0x7f070010

    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x7f030000

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    const/high16 v3, 0x7f070000

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x14

    invoke-direct {p0, v2, v4}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v8, v3, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    :goto_1c8
    const v2, 0x7f070011

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x33

    invoke-direct {p0, v3, v4}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v8, v2, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v2, 0x7f070012

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x33

    invoke-direct {p0, v1, v3}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v8, v2, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070013

    const-string v2, ":"

    const/16 v3, 0x33

    invoke-direct {p0, v2, v3}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070014

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x33

    invoke-direct {p0, v2, v3}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v8, v1, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070015

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x33

    invoke-direct {p0, v0, v2}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v8, v1, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.digitalclock.EvaDigitalClockService.ACTION_TOUCH"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-static {v7, v1, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v1, 0x7f070002

    invoke-virtual {v8, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Ljp/co/evangelion/digitalclock/EvaDigitalClockWidgetProvider;

    invoke-direct {v0, v7, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {v7}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v0, v8}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "jp.co.evangelion.digitalclock.EvaDigitalClockService.ACTION_START_MY_ALARM"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    iget-boolean v2, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a:Z

    if-eqz v2, :cond_292

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    iget v3, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->b:I

    const/16 v4, 0x78

    if-gt v3, v4, :cond_334

    iget v3, p0, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->b:I

    rem-int/lit8 v3, v3, 0x2

    if-nez v3, :cond_32b

    const/16 v3, 0xd

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->add(II)V

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    :goto_28a
    const/4 v3, 0x1

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v4

    invoke-virtual {v0, v3, v4, v5, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :cond_292
    :goto_292
    const/4 v0, 0x0

    return v0

    :cond_294
    const-string v6, " "

    const-string v5, "--"

    const-string v4, "----"

    const-string v3, "--"

    const-string v2, "--"

    const-string v1, "--"

    const-string v0, "--"

    const v10, 0x7f070003

    const-string v11, "setAlpha"

    const/16 v12, 0x7f

    invoke-virtual {v8, v10, v11, v12}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    goto/16 :goto_d0

    :catch_2ae
    move-exception v0

    goto :goto_292

    :cond_2b0
    const v4, 0x7f07000c

    invoke-virtual {v8, v4}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v4, 0x7f07000c

    new-instance v5, Landroid/widget/RemoteViews;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const v10, 0x7f030004

    invoke-direct {v5, v6, v10}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v4, v5}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    const v4, 0x7f07000d

    const/4 v5, 0x0

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x14

    invoke-direct {p0, v5, v6}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v4, 0x7f07000e

    const/4 v5, 0x1

    const/4 v6, 0x2

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x14

    invoke-direct {p0, v3, v5}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v8, v4, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto/16 :goto_189

    :cond_2ee
    const v3, 0x7f070010

    invoke-virtual {v8, v3}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v3, 0x7f070010

    new-instance v4, Landroid/widget/RemoteViews;

    invoke-virtual {v7}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f030001

    invoke-direct {v4, v5, v6}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    const/high16 v3, 0x7f070000

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x14

    invoke-direct {p0, v4, v5}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v8, v3, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v3, 0x7f070001

    const/4 v4, 0x1

    const/4 v5, 0x2

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x14

    invoke-direct {p0, v2, v4}, Ljp/co/evangelion/digitalclock/EvaDigitalClockService;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v8, v3, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    goto/16 :goto_1c8

    :cond_32b
    const/16 v3, 0xe

    const/16 v4, 0x1f4

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    goto/16 :goto_28a

    :cond_334
    const/16 v3, 0xc

    const/4 v4, 0x1

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->add(II)V

    const/16 v3, 0xd

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xe

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V
    :try_end_346
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_346} :catch_2ae

    goto/16 :goto_28a

    :catch_348
    move-exception v0

    goto/16 :goto_4e
.end method
