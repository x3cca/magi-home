.class public Ljp/co/evangelion/cpucounter/EvaCPUService;
.super Landroid/app/Service;


# instance fields
.field private a:I

.field private b:[I

.field private c:[I

.field private d:[I

.field private e:Landroid/content/Context;

.field private f:Landroid/graphics/Typeface;

.field private g:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/16 v1, 0x1b

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    new-array v0, v1, [I

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->b:[I

    new-array v0, v1, [I

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->c:[I

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_20

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    new-instance v0, Ljp/co/evangelion/cpucounter/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/cpucounter/c;-><init>(Ljp/co/evangelion/cpucounter/EvaCPUService;)V

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->g:Landroid/content/BroadcastReceiver;

    return-void

    :array_20
    .array-data 4
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private a()V
    .registers 2

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->b()V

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

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->b()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    goto :goto_12
.end method

.method private a(J)V
    .registers 8

    iget v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    const/16 v1, 0x1b

    if-ge v0, v1, :cond_21

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->c()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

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

    :goto_20
    return-void

    :cond_21
    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->b()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    goto :goto_20
.end method

.method static synthetic a(Ljp/co/evangelion/cpucounter/EvaCPUService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a()V

    return-void
.end method

.method private static a(I[I)[I
    .registers 7

    array-length v0, p1

    add-int/lit8 v0, v0, -0x1

    :goto_3
    if-lez v0, :cond_1f

    add-int/lit8 v1, v0, -0x1

    aget v1, p1, v1

    aput v1, p1, v0

    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_1c

    aget v1, p1, v0

    int-to-double v1, v1

    const-wide v3, 0x3fd3333333333333L    # 0.3

    mul-double/2addr v1, v3

    double-to-int v1, v1

    aput v1, p1, v0

    :cond_1c
    add-int/lit8 v0, v0, -0x1

    goto :goto_3

    :cond_1f
    const/4 v0, 0x0

    aput p0, p1, v0

    return-object p1
.end method

.method private b()V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->c()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method private c()Landroid/app/PendingIntent;
    .registers 5

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-class v2, Ljp/co/evangelion/cpucounter/EvaCPUService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.cpucounter.EvaCPUService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-static {v1, v3, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private d()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;

    if-nez v0, :cond_17

    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Roman.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;
    :try_end_17
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_17} :catch_18

    :cond_17
    :goto_17
    return-void

    :catch_18
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_17
.end method

.method private e()Ljp/co/evangelion/cpucounter/b;
    .registers 15

    const/4 v1, 0x2

    const-wide/high16 v12, 0x4059000000000000L    # 100.0

    const-wide/high16 v10, 0x3ff0000000000000L    # 1.0

    const/4 v3, 0x0

    invoke-static {}, Ljp/co/evangelion/cpucounter/EvaCPUService;->f()Ljava/lang/String;

    move-result-object v0

    const-string v2, "\n"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v3

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    array-length v0, v0

    new-array v5, v0, [I

    move v0, v1

    move v2, v3

    :goto_1f
    array-length v6, v5

    if-ge v2, v6, :cond_2f

    aget-object v6, v4, v0

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aput v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v0, v0, 0x1

    goto :goto_1f

    :cond_2f
    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    array-length v0, v0

    new-array v4, v0, [I

    move v0, v3

    :goto_35
    iget-object v2, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    array-length v2, v2

    if-ge v0, v2, :cond_46

    aget v2, v5, v0

    iget-object v6, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    aget v6, v6, v0

    sub-int/2addr v2, v6

    aput v2, v4, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_35

    :cond_46
    move v0, v3

    move v2, v3

    :goto_48
    array-length v6, v4

    if-ge v2, v6, :cond_51

    aget v6, v4, v2

    add-int/2addr v0, v6

    add-int/lit8 v2, v2, 0x1

    goto :goto_48

    :cond_51
    aget v2, v4, v3

    int-to-double v6, v2

    mul-double/2addr v6, v10

    int-to-double v8, v0

    div-double/2addr v6, v8

    mul-double/2addr v6, v12

    double-to-int v2, v6

    aget v1, v4, v1

    int-to-double v6, v1

    mul-double/2addr v6, v10

    int-to-double v8, v0

    div-double/2addr v6, v8

    mul-double/2addr v6, v12

    double-to-int v1, v6

    const/4 v6, 0x3

    aget v4, v4, v6

    int-to-double v6, v4

    mul-double/2addr v6, v10

    int-to-double v8, v0

    div-double/2addr v6, v8

    mul-double/2addr v6, v12

    double-to-int v0, v6

    :goto_6a
    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    array-length v4, v4

    if-ge v3, v4, :cond_78

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->d:[I

    aget v6, v5, v3

    aput v6, v4, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_6a

    :cond_78
    new-instance v3, Ljp/co/evangelion/cpucounter/b;

    iget v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    invoke-direct {v3, v2, v1, v0}, Ljp/co/evangelion/cpucounter/b;-><init>(III)V

    return-object v3
.end method

.method private static f()Ljava/lang/String;
    .registers 6

    const-string v1, ""

    const/4 v0, 0x2

    :try_start_3
    new-array v0, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "/system/bin/cat"

    aput-object v3, v0, v2

    const/4 v2, 0x1

    const-string v3, "/proc/stat"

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


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 3

    const/4 v0, 0x0

    return-object v0
.end method

.method public onDestroy()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_2
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v3, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.cpucounter.EvaCPUService.MY_ALARM_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v3, "jp.co.evangelion.cpucounter.EvaCPUService.MY_UPDATE_ACTION"

    invoke-virtual {v0, v3}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->g:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v3, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    if-eqz p1, :cond_19c

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_19c

    const-string v3, "appWidgetId"

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    move v3, v0

    :goto_44
    if-nez v4, :cond_4a

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->d()V

    :cond_49
    :goto_49
    return v2

    :cond_4a
    const-string v0, "jp.co.evangelion.cpucounter.EvaCPUService.MY_ALARM_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b7

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->e()Ljp/co/evangelion/cpucounter/b;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v1, Ljp/co/evangelion/cpucounter/EvaCPUViews;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;

    invoke-direct {v1, v3, v4, v5}, Ljp/co/evangelion/cpucounter/EvaCPUViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget v3, v0, Ljp/co/evangelion/cpucounter/b;->g:I

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->b:[I

    invoke-static {v3, v4}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(I[I)[I

    move-result-object v3

    iput-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->b:[I

    iget v3, v0, Ljp/co/evangelion/cpucounter/b;->h:I

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->c:[I

    invoke-static {v3, v4}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(I[I)[I

    move-result-object v3

    iput-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->c:[I

    iget-object v3, v0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    iget-object v4, v0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    iget-object v0, v0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->b:[I

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->c:[I

    invoke-virtual {v1, v0, v3}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a([I[I)V

    const-string v0, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;I)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-class v4, Ljp/co/evangelion/cpucounter/EvaCPUWidgetProvider;

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->b()V

    iget v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->a:I

    const-wide/16 v0, 0x1388

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(J)V

    goto :goto_49

    :catch_b5
    move-exception v0

    goto :goto_49

    :cond_b7
    const-string v0, "jp.co.evangelion.cpucounter.EvaCPUService.MY_UPDATE_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_100

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->d()V

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->e()Ljp/co/evangelion/cpucounter/b;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v1, Ljp/co/evangelion/cpucounter/EvaCPUViews;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;

    invoke-direct {v1, v3, v4, v5}, Ljp/co/evangelion/cpucounter/EvaCPUViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-object v3, v0, Ljp/co/evangelion/cpucounter/b;->a:Ljava/lang/String;

    iget-object v4, v0, Ljp/co/evangelion/cpucounter/b;->b:Ljava/lang/String;

    iget-object v0, v0, Ljp/co/evangelion/cpucounter/b;->c:Ljava/lang/String;

    invoke-virtual {v1, v3, v4, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;I)V

    new-instance v0, Landroid/content/ComponentName;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-class v4, Ljp/co/evangelion/cpucounter/EvaCPUWidgetProvider;

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-static {v3}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-virtual {v3, v0, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    const-wide/16 v0, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(J)V

    goto/16 :goto_49

    :cond_100
    const-string v0, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_49

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-string v4, "status"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_19a

    move v0, v1

    :goto_11f
    if-nez v0, :cond_49

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->d()V

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-string v4, "status"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_174

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v4, v5}, Ljp/co/evangelion/cpucounter/EvaCPUViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b()V

    const-string v1, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;I)V

    new-instance v1, Landroid/content/ComponentName;

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const-class v5, Ljp/co/evangelion/cpucounter/EvaCPUWidgetProvider;

    invoke-direct {v1, v4, v5}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    invoke-static {v4}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v4

    invoke-virtual {v4, v1, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v3, v1}, Ljp/co/evangelion/cpucounter/e;->a(Landroid/content/Context;II)V

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->b()V

    goto/16 :goto_49

    :cond_174
    if-nez v0, :cond_49

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    const/4 v1, 0x1

    invoke-static {v0, v3, v1}, Ljp/co/evangelion/cpucounter/e;->a(Landroid/content/Context;II)V

    invoke-direct {p0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->e()Ljp/co/evangelion/cpucounter/b;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/cpucounter/a;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->e:Landroid/content/Context;

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/EvaCPUService;->f:Landroid/graphics/Typeface;

    invoke-direct {v1, v3, v4, v0}, Ljp/co/evangelion/cpucounter/a;-><init>(Landroid/content/Context;Landroid/graphics/Typeface;Ljp/co/evangelion/cpucounter/b;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    const-wide/16 v3, 0x1

    invoke-virtual {v0, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const-wide/16 v0, 0x3e8

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(J)V
    :try_end_198
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_198} :catch_b5

    goto/16 :goto_49

    :cond_19a
    move v0, v2

    goto :goto_11f

    :cond_19c
    move v3, v2

    goto/16 :goto_44
.end method
