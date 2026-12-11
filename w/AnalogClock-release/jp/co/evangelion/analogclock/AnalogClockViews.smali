.class public Ljp/co/evangelion/analogclock/AnalogClockViews;
.super Landroid/widget/RemoteViews;


# instance fields
.field private a:Landroid/content/Context;

.field private b:Ljava/lang/String;

.field private c:Landroid/graphics/Typeface;

.field private d:Landroid/graphics/Bitmap;

.field private e:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V
    .registers 5

    const/high16 v0, 0x7f030000

    invoke-direct {p0, p1, v0}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    iput-object p1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->b:Ljava/lang/String;

    iput-object p2, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->c:Landroid/graphics/Typeface;

    return-void
.end method

.method private a(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 10

    const/4 v4, 0x1

    const/16 v0, 0xa4

    const/16 v1, 0xa8

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    iget-object v3, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->c:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setSubpixelText(Z)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/16 v3, 0xff

    const/16 v4, 0x84

    const/16 v5, 0xd9

    const/4 v6, 0x4

    invoke-static {v3, v4, v5, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    int-to-float v3, p2

    const/high16 v4, 0x42be0000    # 95.0f

    invoke-virtual {v1, p1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method private static a(Landroid/graphics/Bitmap;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_5
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->d:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Landroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->e:Landroid/graphics/Bitmap;

    invoke-static {v0}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public final a(I)V
    .registers 6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "circle"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    iget-object v3, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->b:Ljava/lang/String;

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    const v1, 0x7f070001

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .registers 5

    const/4 v2, 0x0

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    invoke-static {v1, v2, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const/high16 v1, 0x7f070000

    invoke-virtual {p0, v1, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    return-void
.end method

.method final b()V
    .registers 13

    const/high16 v11, 0x42b00000    # 88.0f

    const/high16 v10, 0x42a40000    # 82.0f

    const/4 v9, 0x0

    const/16 v8, 0xa4

    const/16 v0, 0xa8

    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_4444:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v0, v1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->save()I

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0}, Ljava/util/Date;->getHours()I

    move-result v1

    invoke-virtual {v0}, Ljava/util/Date;->getMinutes()I

    move-result v4

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x7f020015

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    const/16 v0, 0xc

    if-lt v1, v0, :cond_b4

    add-int/lit8 v0, v1, -0xc

    :goto_37
    mul-int/lit8 v0, v0, 0x1e

    int-to-float v0, v0

    int-to-float v6, v4

    const v7, 0x3f19999a    # 0.6f

    mul-float/2addr v6, v7

    add-float/2addr v0, v6

    invoke-virtual {v3, v0, v10, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    invoke-virtual {v5, v9, v9, v8, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v5, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {v3}, Landroid/graphics/Canvas;->restore()V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v5, 0x7f020014

    invoke-virtual {v0, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    int-to-float v5, v4

    const/high16 v6, 0x40c00000    # 6.0f

    mul-float/2addr v5, v6

    invoke-virtual {v3, v5, v10, v11}, Landroid/graphics/Canvas;->rotate(FFF)V

    invoke-virtual {v0, v9, v9, v8, v8}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    const v0, 0x7f070004

    invoke-virtual {p0, v0, v2}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const/16 v0, 0xa

    if-ge v1, v0, :cond_b6

    const/16 v0, 0x4a

    :goto_72
    iget-object v2, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " :"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->d:Landroid/graphics/Bitmap;

    const/16 v0, 0x9

    if-le v4, v0, :cond_b9

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_99
    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    const/16 v1, 0x60

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->e:Landroid/graphics/Bitmap;

    const v0, 0x7f070005

    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    const v0, 0x7f070006

    iget-object v1, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v0, v1}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void

    :cond_b4
    move v0, v1

    goto :goto_37

    :cond_b6
    const/16 v0, 0x48

    goto :goto_72

    :cond_b9
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_99
.end method

.method public final c()V
    .registers 9

    const v7, 0x7f070006

    const v6, 0x7f070005

    const v5, 0x7f070001

    const/16 v4, 0x7f

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "circle0"

    const-string v2, "drawable"

    iget-object v3, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->b:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v5, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const v0, 0x7f070003

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070002

    const-string v1, "setAlpha"

    invoke-virtual {p0, v0, v1, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const-string v0, "setAlpha"

    invoke-virtual {p0, v5, v0, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const-string v0, "setAlpha"

    invoke-virtual {p0, v6, v0, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const-string v0, "setAlpha"

    invoke-virtual {p0, v7, v0, v4}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    const v0, 0x7f070004

    const-string v1, "setAlpha"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Landroid/widget/RemoteViews;->setInt(ILjava/lang/String;I)V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    const-string v0, "-- :"

    const/16 v1, 0x48

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->d:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->a:Landroid/content/Context;

    const-string v0, "--"

    const/16 v1, 0x60

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/analogclock/AnalogClockViews;->a(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->e:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->d:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v6, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    iget-object v0, p0, Ljp/co/evangelion/analogclock/AnalogClockViews;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0, v7, v0}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    return-void
.end method
