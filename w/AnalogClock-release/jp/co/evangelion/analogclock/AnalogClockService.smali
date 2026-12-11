.class public Ljp/co/evangelion/analogclock/AnalogClockService;
.super Landroid/app/Service;


# static fields
.field public static a:Z

.field public static b:Z

.field private static f:Landroid/os/Handler;

.field private static g:I

.field private static h:Landroid/graphics/Typeface;


# instance fields
.field private c:I

.field private d:I

.field private e:Z

.field private i:Ljava/lang/Runnable;

.field private j:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->f:Landroid/os/Handler;

    const/16 v0, 0x1f4

    sput v0, Ljp/co/evangelion/analogclock/AnalogClockService;->g:I

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    iput v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    iput v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    iput-boolean v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    new-instance v0, Ljp/co/evangelion/analogclock/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/analogclock/d;-><init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->i:Ljava/lang/Runnable;

    new-instance v0, Ljp/co/evangelion/analogclock/e;

    invoke-direct {v0, p0}, Ljp/co/evangelion/analogclock/e;-><init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->j:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private static a(Landroid/content/Context;)Landroid/app/PendingIntent;
    .registers 4

    const/4 v2, 0x0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "jp.co.evangelion.analogclock.EVA_CLOCK_TICK"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, v2, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a()Landroid/graphics/Typeface;
    .registers 1

    sget-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->h:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->b()V

    return-void
.end method

.method private b()V
    .registers 4

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "jp.co.evangelion.analogclock.EVA_CLOCK_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_SET"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.TIME_TICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->e()V

    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/analogclock/AnalogClockService;)I
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    return v0
.end method

.method private c()V
    .registers 9

    const/16 v6, 0xff

    const/4 v7, 0x0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/analogclock/AnalogClockViews;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/analogclock/AnalogClockService;->h:Landroid/graphics/Typeface;

    invoke-direct {v1, v2, v0, v3}, Ljp/co/evangelion/analogclock/AnalogClockViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    sget-boolean v2, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    if-eqz v2, :cond_d2

    invoke-virtual {v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->b()V

    const-string v2, "jp.co.evangelion.analogclock.EVA_CLOCK_CLICK"

    invoke-virtual {v1, v2}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;)V

    sget-boolean v2, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    if-eqz v2, :cond_c6

    iget-boolean v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    if-eqz v2, :cond_b0

    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    const/4 v3, 0x2

    if-ge v2, v3, :cond_a8

    iput-boolean v7, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    :goto_2d
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    invoke-virtual {v1, v2}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(I)V

    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    const/16 v3, 0x16

    if-ne v2, v3, :cond_90

    iput v7, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    iput v7, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljp/co/evangelion/analogclock/AnalogClockViews;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljp/co/evangelion/analogclock/AnalogClockService;->h:Landroid/graphics/Typeface;

    invoke-direct {v3, v4, v2, v5}, Ljp/co/evangelion/analogclock/AnalogClockViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    const v4, 0x7f070003

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v4, 0x7f070002

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v4, 0x7f070001

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v4, 0x7f070006

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v4, 0x7f070005

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v4, 0x7f070004

    const-string v5, "setAlpha"

    invoke-virtual {v3, v4, v5, v6}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v4

    new-instance v5, Landroid/content/ComponentName;

    const-class v6, Ljp/co/evangelion/analogclock/AnalogClockProvider;

    invoke-direct {v5, v2, v6}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v4, v5, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v3}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a()V

    iput-boolean v7, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    sput-boolean v7, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    :cond_90
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    :cond_96
    :goto_96
    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    new-instance v3, Landroid/content/ComponentName;

    const-class v4, Ljp/co/evangelion/analogclock/AnalogClockProvider;

    invoke-direct {v3, v0, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v2, v3, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a()V

    return-void

    :cond_a8
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    add-int/lit8 v2, v2, -0x1

    iput v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    goto/16 :goto_2d

    :cond_b0
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    int-to-float v2, v2

    const/high16 v3, 0x41300000    # 11.0f

    cmpl-float v2, v2, v3

    if-nez v2, :cond_be

    const/4 v2, 0x1

    iput-boolean v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    goto/16 :goto_2d

    :cond_be
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    goto/16 :goto_2d

    :cond_c6
    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    if-eqz v2, :cond_96

    iput v7, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    iget v2, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    invoke-virtual {v1, v2}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(I)V

    goto :goto_96

    :cond_d2
    invoke-virtual {v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->c()V

    const-string v2, "jp.co.evangelion.analogclock.EVA_CLOCK_CLICK"

    invoke-virtual {v1, v2}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;)V

    goto :goto_96
.end method

.method static synthetic d(Ljp/co/evangelion/analogclock/AnalogClockService;)I
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    return v0
.end method

.method private d()V
    .registers 4

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->a(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v1

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    :try_start_13
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_1c
    .catch Ljava/lang/IllegalArgumentException; {:try_start_13 .. :try_end_1c} :catch_1d

    :goto_1c
    return-void

    :catch_1d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1c
.end method

.method private e()V
    .registers 9

    const-wide/16 v6, 0x53

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockService;->a(Landroid/content/Context;)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    rem-long v4, v2, v6

    sub-long v4, v6, v4

    const-string v6, "alarm"

    invoke-virtual {v0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v6, 0x1

    add-long/2addr v2, v4

    invoke-virtual {v0, v6, v2, v3, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic e(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->c()V

    return-void
.end method

.method private f()V
    .registers 8

    const/4 v6, 0x1

    const/4 v1, 0x0

    sget-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    if-eqz v0, :cond_15

    sput-boolean v1, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->d()V

    iput v1, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    iput v1, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->d:I

    iput-boolean v1, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->c()V

    :goto_14
    return-void

    :cond_15
    new-instance v0, Ljp/co/evangelion/analogclock/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/analogclock/a;-><init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    new-instance v1, Ljp/co/evangelion/analogclock/b;

    invoke-direct {v1, p0}, Ljp/co/evangelion/analogclock/b;-><init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    new-instance v2, Ljp/co/evangelion/analogclock/c;

    invoke-direct {v2, p0}, Ljp/co/evangelion/analogclock/c;-><init>(Ljp/co/evangelion/analogclock/AnalogClockService;)V

    sget-object v3, Ljp/co/evangelion/analogclock/AnalogClockService;->f:Landroid/os/Handler;

    const-wide/16 v4, 0xa

    invoke-virtual {v3, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->f:Landroid/os/Handler;

    sget v3, Ljp/co/evangelion/analogclock/AnalogClockService;->g:I

    int-to-long v3, v3

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sget-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->f:Landroid/os/Handler;

    sget v1, Ljp/co/evangelion/analogclock/AnalogClockService;->g:I

    mul-int/lit8 v1, v1, 0x2

    int-to-long v3, v1

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    sput-boolean v6, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    sput-boolean v6, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    goto :goto_14
.end method

.method static synthetic f(Ljp/co/evangelion/analogclock/AnalogClockService;)Z
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->e:Z

    return v0
.end method

.method static synthetic g(Ljp/co/evangelion/analogclock/AnalogClockService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->d()V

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

    sget-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->h:Landroid/graphics/Typeface;

    if-nez v0, :cond_1e

    const/4 v0, 0x1

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    :try_start_7
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "jp.co.evangelion.nervhome"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-LtCn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/analogclock/AnalogClockService;->h:Landroid/graphics/Typeface;
    :try_end_1e
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_7 .. :try_end_1e} :catch_1f

    :cond_1e
    :goto_1e
    return-void

    :catch_1f
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1e
.end method

.method public onDestroy()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->d()V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_17

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "jp.co.evangelion.analogclock.EVA_CLOCK_CLICK"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->f()V

    :goto_16
    return v3

    :cond_17
    if-nez v0, :cond_22

    const/4 v0, 0x0

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->a:Z

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->f()V

    goto :goto_16

    :catch_20
    move-exception v0

    goto :goto_16

    :cond_22
    const/4 v0, 0x1

    sput-boolean v0, Ljp/co/evangelion/analogclock/AnalogClockService;->b:Z

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/analogclock/AnalogClockService;->c:I

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->b()V

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->e()V

    invoke-direct {p0}, Ljp/co/evangelion/analogclock/AnalogClockService;->c()V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_31} :catch_20

    goto :goto_16
.end method
