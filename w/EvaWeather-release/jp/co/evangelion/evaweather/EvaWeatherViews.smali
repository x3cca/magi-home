.class public Ljp/co/evangelion/evaweather/EvaWeatherViews;
.super Landroid/widget/RemoteViews;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Landroid/graphics/Bitmap;

.field private c:Landroid/graphics/Bitmap;

.field private d:Landroid/graphics/Bitmap;

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/graphics/Bitmap;

.field private g:Landroid/graphics/Bitmap;

.field private h:Landroid/graphics/Bitmap;

.field private i:Landroid/graphics/Bitmap;

.field private j:Landroid/graphics/Bitmap;

.field private k:Landroid/graphics/Bitmap;

.field private l:Landroid/graphics/Typeface;

.field private m:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V
    .registers 6

    const/high16 v0, 0x7f030000

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    iput-object p4, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->m:Landroid/graphics/Typeface;

    return-void
.end method

.method private static a(Ljava/lang/String;ILandroid/graphics/Typeface;III)Landroid/graphics/Bitmap;
    .registers 11

    const/4 v1, 0x1

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-float v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {p3, p4, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    div-int/lit8 v3, p3, 0x2

    int-to-float v3, v3

    int-to-float v4, p4

    invoke-virtual {v2, p0, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v1
.end method

.method private static a(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;
    .registers 10

    const/4 v0, 0x1

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41e00000    # 28.0f

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/16 v0, 0x23

    const/16 v2, 0x14

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    :goto_2c
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-gt v0, v4, :cond_52

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    sub-int/2addr v4, v0

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v0, 0x1

    mul-int/lit8 v5, v5, 0xe

    rsub-int/lit8 v5, v5, 0x23

    int-to-float v5, v5

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-virtual {v3, v4, v5, v6, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2c

    :cond_52
    return-object v2
.end method

.method private static a(Landroid/graphics/Bitmap;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    return-void
.end method

.method private static b(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;
    .registers 8

    const/4 v1, 0x1

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/16 v1, 0x5d

    const/16 v2, 0xd

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 v3, 0x0

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v2, p0, v3, v4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v1
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->m:Landroid/graphics/Typeface;

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->c:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->d:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->e:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->f:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->g:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->h:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->i:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->j:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a:Landroid/content/Context;

    invoke-static {v1, v2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v1, 0x7f060000

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 3

    const v0, 0x7f060002

    invoke-virtual {p0, v0, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    const/16 v0, 0xff

    const/16 v1, 0x34

    invoke-static {v0, v1, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v1, 0xc

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    const/16 v3, 0x78

    const/16 v4, 0xd

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;ILandroid/graphics/Typeface;III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b:Landroid/graphics/Bitmap;

    const v0, 0x7f060003

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .registers 5

    const/16 v2, 0xff

    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->m:Landroid/graphics/Typeface;

    invoke-static {p1, v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->c:Landroid/graphics/Bitmap;

    const v0, 0x7f060004

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->c:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->c:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .registers 5

    const/16 v2, 0xff

    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->m:Landroid/graphics/Typeface;

    invoke-static {p1, v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->d:Landroid/graphics/Bitmap;

    const v0, 0x7f060005

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->d:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .registers 3

    const v0, 0x7f060007

    invoke-virtual {p0, v0, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void
.end method

.method public final g(Ljava/lang/String;)V
    .registers 5

    const/16 v2, 0xff

    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    invoke-static {p1, v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->e:Landroid/graphics/Bitmap;

    const v0, 0x7f060006

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->e:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final h(Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    const/16 v0, 0xff

    const/16 v1, 0x34

    invoke-static {v0, v1, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v1, 0xa

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    const/16 v3, 0x5e

    const/16 v4, 0x8

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;ILandroid/graphics/Typeface;III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->h:Landroid/graphics/Bitmap;

    const v0, 0x7f060008

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->h:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->h:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final i(Ljava/lang/String;)V
    .registers 5

    const/16 v2, 0xff

    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    invoke-static {p1, v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->f:Landroid/graphics/Bitmap;

    const v0, 0x7f060009

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->f:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->f:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final j(Ljava/lang/String;)V
    .registers 3

    const v0, 0x7f06000a

    invoke-virtual {p0, v0, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void
.end method

.method public final k(Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    const/16 v0, 0xff

    const/16 v1, 0x34

    invoke-static {v0, v1, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v1, 0xa

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    const/16 v3, 0x5e

    const/16 v4, 0x8

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;ILandroid/graphics/Typeface;III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->i:Landroid/graphics/Bitmap;

    const v0, 0x7f06000b

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->i:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->i:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final l(Ljava/lang/String;)V
    .registers 5

    const/16 v2, 0xff

    const/16 v0, 0x78

    const/4 v1, 0x0

    invoke-static {v2, v2, v0, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    invoke-static {p1, v1, v0}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->b(Ljava/lang/String;Landroid/graphics/Typeface;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->g:Landroid/graphics/Bitmap;

    const v0, 0x7f06000c

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->g:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->g:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final m(Ljava/lang/String;)V
    .registers 3

    const v0, 0x7f06000d

    invoke-virtual {p0, v0, p1}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    return-void
.end method

.method public final n(Ljava/lang/String;)V
    .registers 8

    const/4 v2, 0x0

    const/16 v0, 0xff

    const/16 v1, 0x34

    invoke-static {v0, v1, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    const/16 v1, 0xa

    iget-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->l:Landroid/graphics/Typeface;

    const/16 v3, 0x5e

    const/16 v4, 0x8

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a(Ljava/lang/String;ILandroid/graphics/Typeface;III)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->j:Landroid/graphics/Bitmap;

    const v0, 0x7f06000e

    iget-object v1, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->j:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->j:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final o(Ljava/lang/String;)V
    .registers 12

    const/4 v9, 0x0

    const/16 v8, 0x2f

    const/4 v1, 0x0

    const-string v0, "0"

    if-eq p1, v0, :cond_61

    new-instance v0, Ljp/co/evangelion/evaweather/h;

    invoke-direct {v0}, Ljp/co/evangelion/evaweather/h;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Ljp/co/evangelion/evaweather/i;

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    iget v0, v7, Ljp/co/evangelion/evaweather/i;->a:I

    int-to-float v0, v0

    invoke-virtual {v5, v0}, Landroid/graphics/Matrix;->postRotate(F)Z

    iget-object v0, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v2, 0x7f020000

    invoke-static {v0, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v6, 0x1

    move v2, v1

    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v8, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k:Landroid/graphics/Bitmap;

    new-instance v2, Landroid/graphics/Canvas;

    iget-object v3, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k:Landroid/graphics/Bitmap;

    invoke-direct {v2, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    iget v3, v7, Ljp/co/evangelion/evaweather/i;->b:I

    int-to-float v3, v3

    iget v4, v7, Ljp/co/evangelion/evaweather/i;->c:I

    int-to-float v4, v4

    invoke-virtual {v2, v1, v3, v4, v9}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    const v2, 0x7f06000f

    iget-object v3, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v2, v3}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iput-object v9, p0, Ljp/co/evangelion/evaweather/EvaWeatherViews;->k:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    :cond_61
    return-void
.end method
