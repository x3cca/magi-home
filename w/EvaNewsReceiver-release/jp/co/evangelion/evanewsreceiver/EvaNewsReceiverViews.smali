.class public Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;
.super Landroid/widget/RemoteViews;


# static fields
.field private static a:Landroid/graphics/Bitmap;

.field private static final d:Ljava/text/SimpleDateFormat;

.field private static final e:Ljava/text/SimpleDateFormat;


# instance fields
.field private b:Landroid/content/Context;

.field private c:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM/dd"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->d:Ljava/text/SimpleDateFormat;

    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "k:mm"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->e:Ljava/text/SimpleDateFormat;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 5

    const/high16 v0, 0x7f030000

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->b:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->c:Landroid/graphics/Typeface;

    return-void
.end method

.method public static a()V
    .registers 1

    sget-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_7
    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;I)V
    .registers 6

    const/4 v2, 0x0

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->b:Landroid/content/Context;

    invoke-static {v1, v2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p0, p2, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/evanewsreceiver/c;)V
    .registers 9

    const v3, 0x7f090002

    const/16 v5, 0xff

    const/4 v4, 0x1

    const/high16 v6, 0x42500000    # 52.0f

    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-virtual {p0, v3}, Landroid/widget/RemoteViews;->removeAllViews(I)V

    new-instance v0, Landroid/widget/RemoteViews;

    iget-object v1, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->b:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f030001

    invoke-direct {v0, v1, v2}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const v1, 0x7f090005

    invoke-virtual {p1}, Ljp/co/evangelion/evanewsreceiver/c;->c()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    invoke-virtual {p0, v3, v0}, Landroid/widget/RemoteViews;->addView(ILandroid/widget/RemoteViews;)V

    sget-object v0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->d:Ljava/text/SimpleDateFormat;

    invoke-virtual {p1}, Ljp/co/evangelion/evanewsreceiver/c;->a()Ljava/util/Date;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->e:Ljava/text/SimpleDateFormat;

    invoke-virtual {p1}, Ljp/co/evangelion/evanewsreceiver/c;->a()Ljava/util/Date;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->b:Landroid/content/Context;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget-object v3, p0, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->c:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v3, 0x78

    const/4 v4, 0x0

    invoke-virtual {v2, v5, v5, v3, v4}, Landroid/graphics/Paint;->setARGB(IIII)V

    sget-object v3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    const/16 v3, 0x34

    const/16 v4, 0x2e

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v4, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    sput-object v3, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/Canvas;

    sget-object v4, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a:Landroid/graphics/Bitmap;

    invoke-direct {v3, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v4, 0x41a00000    # 20.0f

    invoke-virtual {v3, v0, v6, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v0, 0x42200000    # 40.0f

    invoke-virtual {v3, v1, v6, v0, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v0, 0x7f090001

    sget-object v1, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverViews;->a:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void
.end method
