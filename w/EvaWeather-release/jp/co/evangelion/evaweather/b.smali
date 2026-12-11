.class public final Ljp/co/evangelion/evaweather/b;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/location/LocationManager;

.field private b:Landroid/location/LocationListener;

.field private c:Ljava/lang/String;

.field private d:Landroid/content/Context;

.field private e:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/evaweather/b;->e:Z

    iput-object p1, p0, Ljp/co/evangelion/evaweather/b;->d:Landroid/content/Context;

    return-void
.end method

.method private a(Landroid/location/Location;)Landroid/location/Address;
    .registers 10

    const/4 v7, 0x0

    const/4 v6, 0x0

    new-instance v0, Landroid/location/Geocoder;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/b;->d:Landroid/content/Context;

    sget-object v2, Ljava/util/Locale;->JAPAN:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Landroid/location/Geocoder;-><init>(Landroid/content/Context;Ljava/util/Locale;)V

    :try_start_b
    invoke-virtual {p1}, Landroid/location/Location;->getLatitude()D

    move-result-wide v1

    invoke-virtual {p1}, Landroid/location/Location;->getLongitude()D

    move-result-wide v3

    const/4 v5, 0x5

    invoke-virtual/range {v0 .. v5}, Landroid/location/Geocoder;->getFromLocation(DDI)Ljava/util/List;
    :try_end_17
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_17} :catch_39

    move-result-object v0

    move-object v2, v0

    :goto_19
    if-eqz v2, :cond_47

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move v0, v6

    :goto_1f
    add-int/lit8 v1, v0, 0x1

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/Address;

    invoke-virtual {v0}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_45

    invoke-virtual {v0}, Landroid/location/Address;->getSubAdminArea()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_38

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/location/Address;->setSubAdminArea(Ljava/lang/String;)V

    :cond_38
    :goto_38
    return-object v0

    :catch_39
    move-exception v0

    const-string v1, "LocationParser"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v2, v7

    goto :goto_19

    :cond_45
    move v0, v1

    goto :goto_1f

    :cond_47
    move-object v0, v7

    goto :goto_38
.end method


# virtual methods
.method public final a()I
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    iget-object v3, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_14

    iget-object v1, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    iget-object v2, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/location/LocationManager;->getLastKnownLocation(Ljava/lang/String;)Landroid/location/Location;

    move-result-object v1

    :cond_14
    if-eqz v1, :cond_39

    invoke-direct {p0, v1}, Ljp/co/evangelion/evaweather/b;->a(Landroid/location/Location;)Landroid/location/Address;

    move-result-object v1

    if-eqz v1, :cond_39

    new-instance v2, Ljp/co/evangelion/evaweather/d;

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->d:Landroid/content/Context;

    invoke-direct {v2, v0}, Ljp/co/evangelion/evaweather/d;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Landroid/location/Address;->getAdminArea()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1}, Landroid/location/Address;->getSubAdminArea()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Landroid/location/Address;->getLocality()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v3, v1}, Ljp/co/evangelion/evaweather/d;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    :cond_39
    return v0
.end method

.method public final b()Z
    .registers 8

    const/4 v6, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->d:Landroid/content/Context;

    const-string v2, "location"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/location/LocationManager;

    iput-object v0, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    new-instance v0, Ljp/co/evangelion/evaweather/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/evaweather/c;-><init>(Ljp/co/evangelion/evaweather/b;)V

    iput-object v0, p0, Ljp/co/evangelion/evaweather/b;->b:Landroid/location/LocationListener;

    iget-boolean v0, p0, Ljp/co/evangelion/evaweather/b;->e:Z

    if-eqz v0, :cond_39

    const-string v0, "gps"

    :goto_1b
    iput-object v0, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    if-eqz v0, :cond_4e

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    iget-object v2, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/location/LocationManager;->isProviderEnabled(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4e

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/b;->c:Ljava/lang/String;

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    iget-object v5, p0, Ljp/co/evangelion/evaweather/b;->b:Landroid/location/LocationListener;

    invoke-virtual/range {v0 .. v5}, Landroid/location/LocationManager;->requestLocationUpdates(Ljava/lang/String;JFLandroid/location/LocationListener;)V

    move v0, v6

    :goto_38
    return v0

    :cond_39
    new-instance v0, Landroid/location/Criteria;

    invoke-direct {v0}, Landroid/location/Criteria;-><init>()V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setBearingRequired(Z)V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setSpeedRequired(Z)V

    invoke-virtual {v0, v1}, Landroid/location/Criteria;->setAltitudeRequired(Z)V

    iget-object v2, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    invoke-virtual {v2, v0, v6}, Landroid/location/LocationManager;->getBestProvider(Landroid/location/Criteria;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_1b

    :cond_4e
    move v0, v1

    goto :goto_38
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    if-eqz v0, :cond_b

    iget-object v0, p0, Ljp/co/evangelion/evaweather/b;->a:Landroid/location/LocationManager;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/b;->b:Landroid/location/LocationListener;

    invoke-virtual {v0, v1}, Landroid/location/LocationManager;->removeUpdates(Landroid/location/LocationListener;)V

    :cond_b
    return-void
.end method
