.class public Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;
.super Landroid/app/Service;


# static fields
.field public static a:Z

.field public static b:Z


# instance fields
.field private c:Landroid/content/Context;

.field private d:Landroid/graphics/Typeface;

.field private e:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x1

    sput-boolean v0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a:Z

    sput-boolean v0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->b:Z

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Ljp/co/evangelion/batteryreceiver/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/batteryreceiver/b;-><init>(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V

    iput-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private a()I
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const-string v1, "Battery"

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "level"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method static synthetic a(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->b()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;I)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const-string v1, "Battery"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "level"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e()V

    return-void
.end method

.method private b()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_17

    :goto_7
    :try_start_7
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_11} :catch_12

    :goto_11
    return-void

    :catch_12
    move-exception v0

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    goto :goto_11

    :catch_17
    move-exception v0

    goto :goto_7
.end method

.method static synthetic b(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c()V

    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)I
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a()I

    move-result v0

    return v0
.end method

.method private c()V
    .registers 4

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_CLICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_COUNTUP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private d()V
    .registers 4

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_CLICK"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_COUNTUP"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private e()V
    .registers 12

    const/4 v3, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->f()V

    :try_start_5
    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a()I

    move-result v0

    if-ltz v0, :cond_8b

    const/16 v2, 0x64

    if-gt v0, v2, :cond_8b

    new-instance v4, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v5, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v6, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    invoke-direct {v4, v2, v5, v6}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;->b(I)V

    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v5, 0x0

    const/4 v6, 0x0

    aput v6, v2, v5

    const-string v2, "status"

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    new-array v5, v2, [I

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v2, v1

    :goto_44
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aput v0, v5, v2

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_44

    :cond_5a
    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v6

    array-length v7, v5

    move v0, v1

    :goto_62
    if-ge v0, v7, :cond_88

    aget v8, v5, v0

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const-string v9, "status"

    const/4 v10, 0x0

    invoke-virtual {v2, v9, v10}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    invoke-interface {v2, v9, v10}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v3, :cond_8e

    move v2, v3

    :goto_7b
    if-eqz v2, :cond_85

    const-string v2, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_CLICK"

    invoke-virtual {v4, v2, v8}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;->a(Ljava/lang/String;I)V

    invoke-virtual {v6, v8, v4}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    :cond_85
    add-int/lit8 v0, v0, 0x1

    goto :goto_62

    :cond_88
    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d()V
    :try_end_8b
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_8b} :catch_8c

    :cond_8b
    :goto_8b
    return-void

    :catch_8c
    move-exception v0

    goto :goto_8b

    :cond_8e
    move v2, v1

    goto :goto_7b
.end method

.method private f()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    if-nez v0, :cond_1a

    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Roman.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;
    :try_end_1a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_1a} :catch_1b

    :cond_1a
    :goto_1a
    return-void

    :catch_1b
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1a
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->b()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 12

    const/4 v7, 0x1

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-string v4, "StatusManager"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ":"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_19

    :catch_46
    move-exception v0

    :cond_47
    :goto_47
    return v1

    :cond_48
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    if-eqz p1, :cond_100

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_100

    const-string v2, "appWidgetId"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_5d
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_67

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c()V

    goto :goto_47

    :cond_67
    const-string v3, "jp.co.evangelion.batteryreceiver.MY_UPDATE_ACTION"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_73

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->e()V

    goto :goto_47

    :cond_73
    const-string v3, "jp.co.evangelion.batteryreceiver.EVA_BATTERY_CLICK"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const-string v3, "status"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_d8

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d()V

    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->f()V
    :try_end_95
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_95} :catch_46

    :try_start_95
    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a()I

    move-result v2

    if-ltz v2, :cond_47

    const/16 v3, 0x64

    if-gt v2, v3, :cond_47

    new-instance v3, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;

    iget-object v4, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v6, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    invoke-direct {v3, v4, v5, v6}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v2}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;->a(I)V

    iget-object v4, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-static {v4}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v4

    invoke-virtual {v4, v0, v3}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    new-instance v3, Ljp/co/evangelion/batteryreceiver/c;

    iget-object v4, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    invoke-direct {v3, v4, v5, v0, v2}, Ljp/co/evangelion/batteryreceiver/c;-><init>(Landroid/content/Context;Landroid/graphics/Typeface;II)V

    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    const-wide/16 v4, 0x1

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const/4 v3, 0x1

    invoke-static {v2, v0, v3}, Ljp/co/evangelion/batteryreceiver/d;->a(Landroid/content/Context;II)V
    :try_end_d3
    .catch Ljava/lang/Exception; {:try_start_95 .. :try_end_d3} :catch_d5

    goto/16 :goto_47

    :catch_d5
    move-exception v0

    goto/16 :goto_47

    :cond_d8
    if-ne v2, v7, :cond_47

    :try_start_da
    invoke-direct {p0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->f()V

    new-instance v2, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->d:Landroid/graphics/Typeface;

    invoke-direct {v2, v3, v4, v5}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v2}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;->a()V

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v3, v0, v2}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v2, v0, v3}, Ljp/co/evangelion/batteryreceiver/d;->a(Landroid/content/Context;II)V
    :try_end_fe
    .catch Ljava/lang/Exception; {:try_start_da .. :try_end_fe} :catch_46

    goto/16 :goto_47

    :cond_100
    move v0, v1

    goto/16 :goto_5d
.end method
