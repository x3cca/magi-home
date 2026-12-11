.class public final Ljp/co/evangelion/batteryreceiver/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Ljp/co/evangelion/batteryreceiver/c;

.field private b:[[Ljava/lang/String;

.field private c:I

.field private d:I

.field private e:I

.field private f:Landroid/content/Context;

.field private g:Landroid/graphics/Typeface;

.field private h:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Typeface;II)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    iput p4, p0, Ljp/co/evangelion/batteryreceiver/c;->e:I

    iput-object p0, p0, Ljp/co/evangelion/batteryreceiver/c;->a:Ljp/co/evangelion/batteryreceiver/c;

    iput-object p1, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    iput-object p2, p0, Ljp/co/evangelion/batteryreceiver/c;->g:Landroid/graphics/Typeface;

    iput p3, p0, Ljp/co/evangelion/batteryreceiver/c;->h:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    iget v1, p0, Ljp/co/evangelion/batteryreceiver/c;->e:I

    if-gt v0, v1, :cond_4f

    new-instance v0, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/c;->g:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    iget v2, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    if-nez v2, :cond_27

    iget-object v2, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    iget v3, p0, Ljp/co/evangelion/batteryreceiver/c;->h:I

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Ljp/co/evangelion/batteryreceiver/d;->a(Landroid/content/Context;II)V

    :cond_27
    iget v2, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverViews;->a(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    const v3, 0x7f070008

    invoke-virtual {v0, v3, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iget v2, p0, Ljp/co/evangelion/batteryreceiver/c;->h:I

    invoke-virtual {v1, v2, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->a:Ljp/co/evangelion/batteryreceiver/c;

    const-wide/16 v2, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_48
    iget v0, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    return-void

    :cond_4f
    iget-object v0, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    iget v1, p0, Ljp/co/evangelion/batteryreceiver/c;->h:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Ljp/co/evangelion/batteryreceiver/d;->a(Landroid/content/Context;II)V

    goto :goto_48
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CountUpAnimator [countUpAnimator="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->a:Ljp/co/evangelion/batteryreceiver/c;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", texts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->b:[[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", drawTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/batteryreceiver/c;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/batteryreceiver/c;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rootContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->f:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/c;->g:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
