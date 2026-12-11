.class public Ljp/co/evangelion/storagecounter/EvaStorageCounterService;
.super Landroid/app/Service;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Typeface;

.field private c:Ljp/co/evangelion/storagecounter/e;

.field private d:Ljp/co/evangelion/storagecounter/e;

.field private e:I

.field private f:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/16 v0, 0x3c

    iput v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->e:I

    new-instance v0, Ljp/co/evangelion/storagecounter/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/storagecounter/c;-><init>(Ljp/co/evangelion/storagecounter/EvaStorageCounterService;)V

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->f:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private a()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_12} :catch_13

    :goto_12
    return-void

    :catch_13
    move-exception v0

    const-string v1, "EvaStorageCounterService"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    goto :goto_12
.end method

.method static synthetic a(Ljp/co/evangelion/storagecounter/EvaStorageCounterService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a()V

    return-void
.end method

.method private a(Ljp/co/evangelion/storagecounter/e;Ljp/co/evangelion/storagecounter/e;)V
    .registers 14

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v5, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    iget-object v4, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b:Landroid/graphics/Typeface;

    invoke-direct {v5, v0, v1, v4}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-object v0, p1, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    iget-object v1, p1, Ljp/co/evangelion/storagecounter/e;->b:Ljava/lang/String;

    iget-object v4, p1, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    iget-object v6, p1, Ljp/co/evangelion/storagecounter/e;->d:Ljava/lang/String;

    invoke-virtual {v5, v0, v1, v4, v6}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p2, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    iget-object v1, p2, Ljp/co/evangelion/storagecounter/e;->b:Ljava/lang/String;

    iget-object v4, p2, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    iget-object v6, p2, Ljp/co/evangelion/storagecounter/e;->d:Ljava/lang/String;

    invoke-virtual {v5, v0, v1, v4, v6}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b()V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    new-array v1, v3, [I

    aput v2, v1, v2

    const-string v1, "status"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    new-array v6, v1, [I

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v1, v2

    :goto_4c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_62

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aput v0, v6, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4c

    :cond_62
    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v7

    array-length v8, v6

    move v1, v2

    move v0, v2

    :goto_6b
    if-ge v1, v8, :cond_90

    aget v9, v6, v1

    iget-object v4, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-string v10, "status"

    invoke-virtual {v4, v10, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    if-ne v4, v3, :cond_99

    move v4, v3

    :goto_82
    if-eqz v4, :cond_8d

    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    invoke-virtual {v5, v0, v9}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;I)V

    invoke-virtual {v7, v9, v5}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    move v0, v3

    :cond_8d
    add-int/lit8 v1, v1, 0x1

    goto :goto_6b

    :cond_90
    if-nez v0, :cond_95

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    :cond_95
    invoke-virtual {v5}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a()V

    return-void

    :cond_99
    move v4, v2

    goto :goto_82
.end method

.method private b()V
    .registers 8

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const/4 v2, 0x3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const-wide/32 v5, 0x493e0

    add-long/2addr v3, v5

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method private c()V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method private d()Landroid/app/PendingIntent;
    .registers 5

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-class v2, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {v1, v3, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 12

    const/4 v6, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_3
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_ALARM_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_UPDATE_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    if-eqz p1, :cond_1a1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_1a1

    const-string v3, "appWidgetId"

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    move v3, v0

    :goto_45
    if-nez v4, :cond_6f

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b()V
    :try_end_4d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_4d} :catch_6a

    :try_start_4d
    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b:Landroid/graphics/Typeface;

    if-nez v0, :cond_64

    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Cn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b:Landroid/graphics/Typeface;
    :try_end_64
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_4d .. :try_end_64} :catch_65
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_64} :catch_6a

    :cond_64
    :goto_64
    return v2

    :catch_65
    move-exception v0

    :try_start_66
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_69
    .catch Ljava/lang/Exception; {:try_start_66 .. :try_end_69} :catch_6a

    goto :goto_64

    :catch_6a
    move-exception v0

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b()V

    goto :goto_64

    :cond_6f
    :try_start_6f
    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_ALARM_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f

    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_UPDATE_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    :cond_7f
    iget v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->e:I

    if-lez v0, :cond_af

    iget v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->e:I

    const v1, 0x493e0

    sub-int/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->e:I

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {}, Ljp/co/evangelion/storagecounter/f;->a()Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {}, Ljp/co/evangelion/storagecounter/f;->b()Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a(Ljp/co/evangelion/storagecounter/e;Ljp/co/evangelion/storagecounter/e;)V

    goto :goto_64

    :cond_af
    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    goto :goto_64

    :cond_b3
    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    const/16 v0, 0x3c

    iput v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->e:I

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c()V

    invoke-direct {p0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b()V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-string v4, "status"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v6, :cond_19e

    move v0, v1

    :goto_da
    if-nez v0, :cond_64

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {}, Ljp/co/evangelion/storagecounter/f;->a()Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {}, Ljp/co/evangelion/storagecounter/f;->b()Ljp/co/evangelion/storagecounter/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const-string v4, "status"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_15d

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    invoke-virtual {v0}, Ljp/co/evangelion/storagecounter/e;->a()V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    invoke-virtual {v0}, Ljp/co/evangelion/storagecounter/e;->a()V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v4, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    iget-object v7, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b:Landroid/graphics/Typeface;

    invoke-direct {v4, v5, v6, v7}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-object v5, v0, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    iget-object v6, v0, Ljp/co/evangelion/storagecounter/e;->b:Ljava/lang/String;

    iget-object v7, v0, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    iget-object v0, v0, Ljp/co/evangelion/storagecounter/e;->d:Ljava/lang/String;

    invoke-virtual {v4, v5, v6, v7, v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, v1, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    iget-object v5, v1, Ljp/co/evangelion/storagecounter/e;->b:Ljava/lang/String;

    iget-object v6, v1, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    iget-object v1, v1, Ljp/co/evangelion/storagecounter/e;->d:Ljava/lang/String;

    invoke-virtual {v4, v0, v5, v6, v1}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->c()V

    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    invoke-virtual {v4, v0, v3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;I)V

    const-string v0, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    invoke-virtual {v4, v0, v3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;I)V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    invoke-virtual {v4}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v3, v1}, Ljp/co/evangelion/storagecounter/d;->a(Landroid/content/Context;II)V

    goto/16 :goto_64

    :cond_15d
    if-nez v0, :cond_64

    new-instance v0, Ljp/co/evangelion/storagecounter/b;

    const/4 v1, 0x4

    new-array v1, v1, [Ljava/lang/String;

    const/4 v4, 0x0

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v5, v5, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    aput-object v5, v1, v4

    const/4 v4, 0x1

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->c:Ljp/co/evangelion/storagecounter/e;

    iget-object v5, v5, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    aput-object v5, v1, v4

    const/4 v4, 0x2

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v5, v5, Ljp/co/evangelion/storagecounter/e;->a:Ljava/lang/String;

    aput-object v5, v1, v4

    const/4 v4, 0x3

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->d:Ljp/co/evangelion/storagecounter/e;

    iget-object v5, v5, Ljp/co/evangelion/storagecounter/e;->c:Ljava/lang/String;

    aput-object v5, v1, v4

    invoke-direct {v0, v1}, Ljp/co/evangelion/storagecounter/b;-><init>([Ljava/lang/String;)V

    new-instance v1, Ljp/co/evangelion/storagecounter/a;

    iget-object v4, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->b:Landroid/graphics/Typeface;

    invoke-direct {v1, v4, v0, v5, v3}, Ljp/co/evangelion/storagecounter/a;-><init>(Landroid/content/Context;Ljp/co/evangelion/storagecounter/b;Landroid/graphics/Typeface;I)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    const-wide/16 v4, 0x1

    invoke-virtual {v0, v1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v3, v1}, Ljp/co/evangelion/storagecounter/d;->a(Landroid/content/Context;II)V
    :try_end_19c
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_19c} :catch_6a

    goto/16 :goto_64

    :cond_19e
    move v0, v2

    goto/16 :goto_da

    :cond_1a1
    move v3, v2

    goto/16 :goto_45
.end method
