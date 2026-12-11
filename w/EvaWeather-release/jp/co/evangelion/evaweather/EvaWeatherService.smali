.class public Ljp/co/evangelion/evaweather/EvaWeatherService;
.super Landroid/app/Service;


# instance fields
.field private a:I

.field private b:I

.field private c:Landroid/content/Context;

.field private d:Z

.field private e:Landroid/graphics/Typeface;

.field private f:Landroid/graphics/Typeface;

.field private g:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const v0, 0x1b7740

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    iput v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    iput-boolean v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->d:Z

    new-instance v0, Ljp/co/evangelion/evaweather/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/evaweather/a;-><init>(Ljp/co/evangelion/evaweather/EvaWeatherService;)V

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->g:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private a()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_b} :catch_c

    :goto_b
    return-void

    :catch_c
    move-exception v0

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    const-string v1, "EvaWeatherService"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b
.end method

.method private a(J)V
    .registers 8

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->d()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    add-long/2addr v3, p1

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/evaweather/EvaWeatherService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a()V

    return-void
.end method

.method private b()V
    .registers 7

    const-wide/16 v3, 0x0

    :try_start_2
    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->f:Landroid/graphics/Typeface;

    if-eqz v0, :cond_a

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->e:Landroid/graphics/Typeface;

    if-nez v0, :cond_29

    :cond_a
    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "HelveticaNeueLTPro-BdCn.otf"

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->e:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Cn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->f:Landroid/graphics/Typeface;
    :try_end_29
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_2 .. :try_end_29} :catch_f0

    :cond_29
    :goto_29
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "created"

    invoke-interface {v0, v1, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long v0, v0, v3

    if-nez v0, :cond_f6

    iget v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    const/16 v1, 0xa

    if-ge v0, v1, :cond_f6

    const/16 v0, 0x3a98

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c()V

    iget v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a(J)V

    iget v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    :goto_50
    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c()V

    iget v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a(J)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/f;->a(Landroid/content/Context;)Ljp/co/evangelion/evaweather/e;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v1, Ljp/co/evangelion/evaweather/EvaWeatherViews;

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    iget-object v4, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->e:Landroid/graphics/Typeface;

    iget-object v5, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->f:Landroid/graphics/Typeface;

    invoke-direct {v1, v2, v3, v4, v5}, Ljp/co/evangelion/evaweather/EvaWeatherViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->d()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->c(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->f()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->d(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->g()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->e(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->h()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->f(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->h(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->j()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->j(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->k()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->m(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->n(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->o(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->q()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->g(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->r()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->i(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->s()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l(Ljava/lang/String;)V

    const-string v0, "jp.co.evangelion.evaweather.EvaWeatherService.MY_TOUCH_ACTION"

    invoke-virtual {v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    const-class v3, Ljp/co/evangelion/evaweather/EvaWeatherWidgetProvider;

    invoke-direct {v0, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v1}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a()V

    return-void

    :catch_f0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_29

    :cond_f6
    const v0, 0x1b7740

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->c()V

    iget v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->a:I

    int-to-long v0, v0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a(J)V

    goto/16 :goto_50
.end method

.method static synthetic b(Ljp/co/evangelion/evaweather/EvaWeatherService;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->d:Z

    return v0
.end method

.method private c()V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->d()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/evaweather/EvaWeatherService;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->d:Z

    return v0
.end method

.method static synthetic d(Ljp/co/evangelion/evaweather/EvaWeatherService;)I
    .registers 2

    const/16 v0, 0x9

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    return v0
.end method

.method private d()Landroid/app/PendingIntent;
    .registers 5

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    const-class v2, Ljp/co/evangelion/evaweather/EvaWeatherService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    invoke-static {v1, v3, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method static synthetic e(Ljp/co/evangelion/evaweather/EvaWeatherService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->b()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate()V
    .registers 2

    new-instance v0, Landroid/os/StrictMode$ThreadPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;-><init>()V

    invoke-virtual {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;->permitNetwork()Landroid/os/StrictMode$ThreadPolicy$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/StrictMode$ThreadPolicy$Builder;->build()Landroid/os/StrictMode$ThreadPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setThreadPolicy(Landroid/os/StrictMode$ThreadPolicy;)V

    return-void
.end method

.method public onDestroy()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->a()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 9

    const/4 v4, 0x0

    :try_start_1
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-boolean v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->d:Z

    if-nez v1, :cond_28

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    :cond_28
    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->c:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3d

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherService;->b:I

    :cond_3c
    :goto_3c
    return v4

    :cond_3d
    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d

    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_UPDATE_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_53

    :cond_4d
    invoke-direct {p0}, Ljp/co/evangelion/evaweather/EvaWeatherService;->b()V

    goto :goto_3c

    :catch_51
    move-exception v0

    goto :goto_3c

    :cond_53
    const-string v1, "jp.co.evangelion.evaweather.EvaWeatherService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3c

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_5e} :catch_51

    move-result-object v0

    :try_start_5f
    const-string v1, "weather.Service"

    const-string v2, "weather.Service.act.tenki.TenkiviewActivity"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->startActivity(Landroid/content/Intent;)V
    :try_end_79
    .catch Ljava/lang/Exception; {:try_start_5f .. :try_end_79} :catch_7a

    goto :goto_3c

    :catch_7a
    move-exception v0

    :try_start_7b
    const-string v0, "market://details?id=weather.Service"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 v0, 0x10000000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p0, v1}, Landroid/content/ContextWrapper;->startActivity(Landroid/content/Intent;)V
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_90} :catch_51

    goto :goto_3c
.end method
