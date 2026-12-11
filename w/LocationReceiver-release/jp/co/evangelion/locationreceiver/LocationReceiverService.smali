.class public Ljp/co/evangelion/locationreceiver/LocationReceiverService;
.super Landroid/app/Service;

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Typeface;

.field private c:Landroid/location/LocationManager;

.field private d:Landroid/location/LocationListener;

.field private e:Ljava/lang/String;

.field private f:Z

.field private g:I

.field private h:I

.field private i:Z

.field private j:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    iput-boolean v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->f:Z

    const v0, 0xea60

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->g:I

    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    iput-boolean v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->i:Z

    new-instance v0, Ljp/co/evangelion/locationreceiver/d;

    invoke-direct {v0, p0}, Ljp/co/evangelion/locationreceiver/d;-><init>(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->j:Landroid/content/BroadcastReceiver;

    return-void
.end method

.method private a()V
    .registers 3

    :try_start_0
    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_15} :catch_16

    :goto_15
    return-void

    :catch_16
    move-exception v0

    const-string v1, "LocationReceiverService"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h()V

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    goto :goto_15
.end method

.method private a(J)V
    .registers 8

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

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

.method static synthetic a(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->i:Z

    return p1
.end method

.method private b()V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c()Landroid/app/PendingIntent;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->d()V

    return-void
.end method

.method static synthetic b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->f:Z

    return p1
.end method

.method private c()Landroid/app/PendingIntent;
    .registers 5

    const/4 v3, 0x0

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const-class v2, Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v1, v3, v0, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    return-object v0
.end method

.method private d()V
    .registers 11

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/e;->b(Landroid/content/Context;)V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->g()Z

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->i()Ljp/co/evangelion/locationreceiver/c;

    move-result-object v9

    iget-boolean v0, v9, Ljp/co/evangelion/locationreceiver/c;->e:Z

    if-eqz v0, :cond_7b

    const-string v0, "LocationReceiverService"

    const-string v1, "updateAllViews()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d()V

    iget-wide v1, v9, Ljp/co/evangelion/locationreceiver/c;->a:D

    iget-wide v3, v9, Ljp/co/evangelion/locationreceiver/c;->b:D

    iget-wide v5, v9, Ljp/co/evangelion/locationreceiver/c;->c:D

    iget-wide v7, v9, Ljp/co/evangelion/locationreceiver/c;->d:D

    invoke-virtual/range {v0 .. v8}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(DDDD)V

    iget-wide v1, v9, Ljp/co/evangelion/locationreceiver/c;->d:D

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(D)V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v1}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;)[I

    move-result-object v2

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    array-length v4, v2

    const/4 v1, 0x0

    :goto_4a
    if-ge v1, v4, :cond_67

    aget v5, v2, v1

    iget-object v6, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v6, v5}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;I)Z

    move-result v6

    if-eqz v6, :cond_64

    const-string v6, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v6, v5}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(Ljava/lang/String;I)V

    invoke-virtual {v3, v5, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    iget-object v6, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const/4 v7, 0x1

    invoke-static {v6, v5, v7}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;II)V

    :cond_64
    add-int/lit8 v1, v1, 0x1

    goto :goto_4a

    :cond_67
    invoke-static {}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a()V

    :cond_6a
    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    const-wide/32 v0, 0xea60

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(J)V

    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h()V

    :goto_7a
    return-void

    :cond_7b
    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e()V

    iget v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    if-lez v0, :cond_6a

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    const-wide/16 v0, 0x3e8

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(J)V

    iget v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    goto :goto_7a
.end method

.method private e()V
    .registers 8

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v1, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    invoke-direct {v1, v0, v2, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v1}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c()V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;)[I

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    array-length v4, v2

    const/4 v0, 0x0

    :goto_23
    if-ge v0, v4, :cond_3a

    aget v5, v2, v0

    iget-object v6, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v6, v5}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;I)Z

    move-result v6

    if-eqz v6, :cond_37

    const-string v6, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v1, v6, v5}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(Ljava/lang/String;I)V

    invoke-virtual {v3, v5, v1}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    :cond_37
    add-int/lit8 v0, v0, 0x1

    goto :goto_23

    :cond_3a
    invoke-static {}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a()V

    return-void
.end method

.method private f()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    if-nez v0, :cond_17

    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/ContextWrapper;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Cn.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;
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

.method private g()Z
    .registers 8

    const/4 v6, 0x1

    const/4 v1, 0x0

    const-string v0, "LocationReceiverService"

    const-string v2, "startGps()"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const-string v2, "location"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iput-object p0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->d:Landroid/location/LocationListener;

    iget-boolean v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->f:Z

    if-eqz v0, :cond_3b

    const-string v0, "gps"

    :goto_1d
    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    if-eqz v0, :cond_50

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_50

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    iget-object v5, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->d:Landroid/location/LocationListener;

    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    move v0, v6

    :goto_3a
    return v0

    :cond_3b
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setBearingRequired(Z)V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    invoke-virtual {v2, v0, v6}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_1d

    :cond_50
    move v0, v1

    goto :goto_3a
.end method

.method private h()V
    .registers 3

    const-string v0, "LocationReceiverService"

    const-string v1, "stopGps()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->d:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_12
    return-void
.end method

.method private i()Ljp/co/evangelion/locationreceiver/c;
    .registers 5

    new-instance v0, Ljp/co/evangelion/locationreceiver/c;

    invoke-direct {v0}, Ljp/co/evangelion/locationreceiver/c;-><init>()V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    if-eqz v1, :cond_39

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->c:Landroid/location/LocationManager;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    if-eqz v1, :cond_39

    invoke-virtual {v1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v2

    iput-wide v2, v0, Ljp/co/evangelion/locationreceiver/c;->a:D

    invoke-virtual {v1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v2

    iput-wide v2, v0, Ljp/co/evangelion/locationreceiver/c;->b:D

    invoke-virtual {v1}, Landroid/location/Location;->getAltitude()D

    move-result-wide v2

    iput-wide v2, v0, Ljp/co/evangelion/locationreceiver/c;->c:D

    invoke-virtual {v1}, Landroid/location/Location;->getAccuracy()F

    move-result v1

    float-to-double v1, v1

    iput-wide v1, v0, Ljp/co/evangelion/locationreceiver/c;->d:D

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/locationreceiver/c;->e:Z

    :cond_39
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

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a()V

    return-void
.end method

.method public onLocationChanged(Landroid/location/Location;)V
    .registers 4

    const-string v0, "LocationReceiverService"

    const-string v1, "onLocationChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onProviderDisabled(Ljava/lang/String;)V
    .registers 4

    const-string v0, "LocationReceiverService"

    const-string v1, "onProviderDisabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->e()V

    return-void
.end method

.method public onProviderEnabled(Ljava/lang/String;)V
    .registers 4

    const-string v0, "LocationReceiverService"

    const-string v1, "onProviderEnabled"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 16

    const/4 v5, 0x2

    const/4 v1, 0x1

    const/4 v9, 0x0

    :try_start_3
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->f()V

    if-eqz p1, :cond_162

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_162

    const-string v3, "appWidgetId"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    move v10, v0

    :goto_20
    if-nez v2, :cond_5e

    const-string v0, "LocationReceiverService"

    const-string v1, "setIntentFilters"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.USER_PRESENT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_UPDATE_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_ALARM_ACTION"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->f()V

    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    :cond_5d
    :goto_5d
    return v9

    :cond_5e
    const-string v0, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_UPDATE_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e

    const-string v0, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_ALARM_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_74

    :cond_6e
    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->d()V

    goto :goto_5d

    :catch_72
    move-exception v0

    goto :goto_5d

    :cond_74
    const-string v0, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5d

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/e;->b(Landroid/content/Context;)V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v5, :cond_15f

    move v0, v1

    :goto_96
    if-nez v0, :cond_5d

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const-string v2, "status"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v1, :cond_e0

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c()V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v1, v10}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(Ljava/lang/String;I)V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v10, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    invoke-static {}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const/4 v1, 0x0

    invoke-static {v0, v10, v1}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;II)V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h()V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    goto/16 :goto_5d

    :cond_e0
    if-nez v0, :cond_5d

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->g()Z

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->i()Ljp/co/evangelion/locationreceiver/c;

    move-result-object v11

    const-string v0, "LocationReceiverService"

    invoke-virtual {v11}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, v11, Ljp/co/evangelion/locationreceiver/c;->e:Z

    if-eqz v0, :cond_154

    invoke-static {}, Ljava/lang/System;->gc()V

    new-instance v0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    invoke-virtual {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d()V

    iget-wide v1, v11, Ljp/co/evangelion/locationreceiver/c;->a:D

    iget-wide v3, v11, Ljp/co/evangelion/locationreceiver/c;->b:D

    iget-wide v5, v11, Ljp/co/evangelion/locationreceiver/c;->c:D

    iget-wide v7, v11, Ljp/co/evangelion/locationreceiver/c;->d:D

    invoke-virtual/range {v0 .. v8}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(DDDD)V

    invoke-virtual {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->b()V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    invoke-virtual {v0, v1, v10}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(Ljava/lang/String;I)V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    invoke-virtual {v1, v10, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    invoke-static {}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    const/4 v1, 0x2

    invoke-static {v0, v10, v1}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;II)V

    new-instance v0, Ljp/co/evangelion/locationreceiver/b;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a:Landroid/content/Context;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b:Landroid/graphics/Typeface;

    iget-wide v4, v11, Ljp/co/evangelion/locationreceiver/c;->d:D

    move v3, v10

    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/locationreceiver/b;-><init>(Landroid/content/Context;Landroid/graphics/Typeface;ID)V

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    const-wide/16 v2, 0x640

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h()V

    invoke-direct {p0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b()V

    const-wide/32 v0, 0xea60

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(J)V

    goto/16 :goto_5d

    :cond_154
    const/16 v0, 0xa

    iput v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->h:I

    const-wide/16 v0, 0x3e8

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(J)V
    :try_end_15d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_15d} :catch_72

    goto/16 :goto_5d

    :cond_15f
    move v0, v9

    goto/16 :goto_96

    :cond_162
    move v10, v9

    goto/16 :goto_20
.end method

.method public onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 6

    const-string v0, "LocationReceiverService"

    const-string v1, "onStatusChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
