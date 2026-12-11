.class public Ljp/co/evangelion/cpucounter/EvaCPUViews;
.super Landroid/widget/RemoteViews;


# static fields
.field private static final c:I

.field private static final d:I


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Typeface;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/16 v3, 0xff

    const/16 v0, 0xa0

    const/16 v1, 0xd4

    const/16 v2, 0x32

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->c:I

    const/16 v0, 0xec

    const/16 v1, 0xa7

    const/16 v2, 0x20

    invoke-static {v3, v0, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->d:I

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 5

    const/high16 v0, 0x7f030000

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b:Landroid/graphics/Typeface;

    return-void
.end method

.method private a(I)Landroid/graphics/Bitmap;
    .registers 6

    const/4 v3, 0x0

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-static {v0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    invoke-static {v0, v3, v3, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private static a(Landroid/graphics/Bitmap;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    return-void
.end method

.method private static a(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;)V
    .registers 8

    const/16 v1, 0x16

    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    if-gt v0, v2, :cond_30

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    sub-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    int-to-float v3, v1

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {p0, v2, v3, v4, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    add-int/lit8 v1, v1, -0x5

    :goto_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_2d
    add-int/lit8 v1, v1, -0xa

    goto :goto_2a

    :cond_30
    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 4

    sget v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->c:I

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->e:Landroid/graphics/Bitmap;

    const v0, 0x7f060002

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->e:Landroid/graphics/Bitmap;

    return-void
.end method

.method private b(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 7

    const/16 v3, 0x16

    const/4 v2, 0x1

    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    iget-object v2, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v3, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-static {v2, p1, v1}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method private b(Ljava/lang/String;)V
    .registers 4

    sget v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->d:I

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->f:Landroid/graphics/Bitmap;

    const v0, 0x7f060003

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->f:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->f:Landroid/graphics/Bitmap;

    return-void
.end method

.method private c(Ljava/lang/String;)V
    .registers 4

    sget v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->d:I

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->g:Landroid/graphics/Bitmap;

    const v0, 0x7f060004

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->g:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->g:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b:Landroid/graphics/Typeface;

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->e:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->f:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->g:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public final a(Ljava/lang/String;I)V
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a:Landroid/content/Context;

    const/high16 v2, 0x8000000

    invoke-static {v1, p2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v1, 0x7f060000

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .registers 7

    const/16 v2, 0xff

    const v0, 0x7f060001

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f060005

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    invoke-direct {p0, p1}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b(Ljava/lang/String;)V

    invoke-direct {p0, p3}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->c(Ljava/lang/String;)V

    return-void
.end method

.method public final a([I[I)V
    .registers 14

    const/4 v10, 0x0

    const/4 v9, 0x1

    const/4 v1, 0x0

    const v0, 0x7f020003

    invoke-direct {p0, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(I)Landroid/graphics/Bitmap;

    move-result-object v3

    const v0, 0x7f020006

    invoke-direct {p0, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(I)Landroid/graphics/Bitmap;

    move-result-object v4

    const/16 v0, 0x209

    const/16 v2, 0x74

    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v5}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v5

    new-instance v6, Landroid/graphics/Canvas;

    invoke-direct {v6, v5}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    move v2, v1

    :goto_21
    const/16 v0, 0x1a

    if-gt v2, v0, :cond_60

    move v0, v1

    :goto_26
    aget v7, p2, v2

    if-ge v0, v7, :cond_40

    sget-object v7, Ljp/co/evangelion/cpucounter/d;->a:[[[F

    aget-object v7, v7, v2

    aget-object v7, v7, v0

    aget v7, v7, v1

    sget-object v8, Ljp/co/evangelion/cpucounter/d;->a:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v0

    aget v8, v8, v9

    invoke-virtual {v6, v4, v7, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    :cond_40
    aget v0, p2, v2

    :goto_42
    aget v7, p1, v2

    if-ge v0, v7, :cond_5c

    sget-object v7, Ljp/co/evangelion/cpucounter/d;->a:[[[F

    aget-object v7, v7, v2

    aget-object v7, v7, v0

    aget v7, v7, v1

    sget-object v8, Ljp/co/evangelion/cpucounter/d;->a:[[[F

    aget-object v8, v8, v2

    aget-object v8, v8, v0

    aget v8, v8, v9

    invoke-virtual {v6, v3, v7, v8, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    :cond_5c
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_21

    :cond_60
    const v0, 0x7f060005

    invoke-virtual {p0, v0, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void
.end method

.method public final b()V
    .registers 4

    const v0, 0x7f060001

    const-string v1, "setAlpha"

    const/16 v2, 0x7f

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f060005

    const-string v1, "setAlpha"

    const/16 v2, 0x3f

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const-string v0, "--"

    invoke-direct {p0, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;)V

    const-string v0, "--"

    invoke-direct {p0, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->b(Ljava/lang/String;)V

    const-string v0, "--"

    invoke-direct {p0, v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->c(Ljava/lang/String;)V

    return-void
.end method
