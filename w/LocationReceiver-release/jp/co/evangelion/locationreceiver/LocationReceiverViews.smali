.class public Ljp/co/evangelion/locationreceiver/LocationReceiverViews;
.super Landroid/widget/RemoteViews;


# static fields
.field private static a:Landroid/graphics/Bitmap;


# instance fields
.field private b:Ljava/lang/String;

.field private c:Landroid/content/Context;

.field private d:Landroid/graphics/Typeface;

.field private e:Ljp/co/evangelion/locationreceiver/a;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 5

    const v0, 0x7f030001

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    new-instance v0, Ljp/co/evangelion/locationreceiver/a;

    invoke-direct {v0}, Ljp/co/evangelion/locationreceiver/a;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iput-object p1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->b:Ljava/lang/String;

    iput-object p2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    return-void
.end method

.method public static a()V
    .registers 1

    sget-object v0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_7
    return-void
.end method


# virtual methods
.method public final a(D)V
    .registers 11

    const/16 v6, 0x3c

    const/16 v0, 0x37

    const/16 v1, 0x14

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    div-double v2, p1, v2

    const-wide/high16 v4, 0x404e000000000000L    # 60.0

    mul-double/2addr v2, v4

    double-to-int v2, v2

    if-le v2, v0, :cond_3f

    :goto_10
    rsub-int/lit8 v1, v0, 0x3c

    div-int/lit8 v1, v1, 0x2

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v6, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f020008

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    add-int/lit8 v5, v1, 0x1

    add-int/lit8 v6, v1, 0x1

    add-int v7, v0, v1

    add-int/2addr v0, v1

    invoke-virtual {v4, v5, v6, v7, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v4, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    const/high16 v0, 0x7f070000

    invoke-virtual {p0, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void

    :cond_3f
    if-ge v2, v1, :cond_43

    move v0, v1

    goto :goto_10

    :cond_43
    move v0, v2

    goto :goto_10
.end method

.method public final a(DDDD)V
    .registers 15

    const/16 v0, 0x9

    invoke-static {}, Ljava/lang/System;->gc()V

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    invoke-static {p1, p2}, Ljp/co/evangelion/locationreceiver/a;->a(D)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    invoke-static {p3, p4}, Ljp/co/evangelion/locationreceiver/a;->a(D)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v2, v3}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    invoke-static {p5, p6}, Ljp/co/evangelion/locationreceiver/a;->b(D)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v3, v4}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    invoke-static {p7, p8}, Ljp/co/evangelion/locationreceiver/a;->b(D)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v4, v5}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v4

    const v5, 0x7f070004

    invoke-virtual {p0, v5, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070005

    invoke-virtual {p0, v1, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070007

    invoke-virtual {p0, v1, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v1, 0x7f070006

    invoke-virtual {p0, v1, v4}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    double-to-int v1, p5

    div-int/lit8 v1, v1, 0x64

    if-le v1, v0, :cond_8e

    :goto_62
    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "location_graph"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "drawable"

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const v1, 0x7f07000d

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    return-void

    :cond_8e
    move v0, v1

    goto :goto_62
.end method

.method public final a(Ljava/lang/String;I)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    const/high16 v2, 0x8000000

    invoke-static {v1, p2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v1, 0x7f070001

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method public final b()V
    .registers 5

    const v3, 0x7f07000a

    invoke-virtual {p0, v3}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    new-instance v0, Landroid/widget/RemoteViews;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->b:Ljava/lang/String;

    const/high16 v2, 0x7f030000

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    invoke-virtual {p0, v3, v0}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    return-void
.end method

.method public final c()V
    .registers 7

    const/16 v5, 0x3f

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    const-string v0, "--"

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v0, v1}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v1, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    const-string v1, "--"

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v1, v2}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v2, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    const-string v2, "-- m"

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v2, v3}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->e:Ljp/co/evangelion/locationreceiver/a;

    iget-object v3, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->c:Landroid/content/Context;

    const-string v3, "-- m"

    iget-object v4, p0, Ljp/co/evangelion/locationreceiver/LocationReceiverViews;->d:Landroid/graphics/Typeface;

    invoke-static {v3, v4}, Ljp/co/evangelion/locationreceiver/a;->a(Ljava/lang/String;Landroid/graphics/Typeface;)Landroid/graphics/Bitmap;

    move-result-object v3

    const v4, 0x7f070004

    invoke-virtual {p0, v4, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070005

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070007

    invoke-virtual {p0, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070006

    invoke-virtual {p0, v0, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f07000a

    invoke-virtual {p0, v0}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    const v0, 0x7f07000d

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07000b

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v5}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070003

    const-string v1, "setAlpha"

    const/16 v2, 0x7f

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    return-void
.end method

.method public final d()V
    .registers 4

    const/16 v2, 0xff

    const v0, 0x7f07000d

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f07000b

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070003

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    return-void
.end method
