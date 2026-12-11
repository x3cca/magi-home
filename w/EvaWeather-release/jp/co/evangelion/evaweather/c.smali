.class public final Ljp/co/evangelion/evaweather/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/location/LocationListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/evaweather/b;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/evaweather/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evaweather/c;->a:Ljp/co/evangelion/evaweather/b;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onLocationChanged(Landroid/location/Location;)V
    .registers 2

    return-void
.end method

.method public final onProviderDisabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public final onProviderEnabled(Ljava/lang/String;)V
    .registers 2

    return-void
.end method

.method public final onStatusChanged(Ljava/lang/String;ILandroid/os/Bundle;)V
    .registers 4

    return-void
.end method
