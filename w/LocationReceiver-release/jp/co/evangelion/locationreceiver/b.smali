.class public final Ljp/co/evangelion/locationreceiver/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Typeface;

.field private c:I

.field private d:D


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Typeface;ID)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/evangelion/locationreceiver/b;->a:Landroid/content/Context;

    iput-object p2, p0, Ljp/co/evangelion/locationreceiver/b;->b:Landroid/graphics/Typeface;

    iput p3, p0, Ljp/co/evangelion/locationreceiver/b;->c:I

    iput-wide p4, p0, Ljp/co/evangelion/locationreceiver/b;->d:D

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    new-instance v0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/b;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/b;->a:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/b;->b:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-wide v1, p0, Ljp/co/evangelion/locationreceiver/b;->d:D

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(D)V

    const-string v1, "jp.co.evangelion.locationreceiver.LocationReceiverService.MY_TOUCH_ACTION"

    iget v2, p0, Ljp/co/evangelion/locationreceiver/b;->c:I

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a(Ljava/lang/String;I)V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/b;->a:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    iget v2, p0, Ljp/co/evangelion/locationreceiver/b;->c:I

    invoke-virtual {v1, v2, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    invoke-static {}, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a()V

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/b;->a:Landroid/content/Context;

    iget v1, p0, Ljp/co/evangelion/locationreceiver/b;->c:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Ljp/co/evangelion/locationreceiver/e;->a(Landroid/content/Context;II)V

    return-void
.end method
