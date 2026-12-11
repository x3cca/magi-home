.class final Ljp/co/evangelion/nervhome/cb;
.super Ljava/lang/Object;


# static fields
.field private static a:I

.field private static b:I

.field private static final c:Landroid/graphics/Paint;

.field private static final d:Landroid/graphics/Rect;

.field private static final e:Landroid/graphics/Rect;

.field private static f:Landroid/graphics/Canvas;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v0, -0x1

    sput v0, Ljp/co/evangelion/nervhome/cb;->a:I

    sput v0, Ljp/co/evangelion/nervhome/cb;->b:I

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/cb;->c:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/cb;->d:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/cb;->f:Landroid/graphics/Canvas;

    new-instance v1, Landroid/graphics/PaintFlagsDrawFilter;

    const/4 v2, 0x4

    const/4 v3, 0x2

    invoke-direct {v1, v2, v3}, Landroid/graphics/PaintFlagsDrawFilter;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->setDrawFilter(Landroid/graphics/DrawFilter;)V

    return-void
.end method

.method static a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;
    .registers 13

    const/4 v7, 0x1

    const/4 v10, 0x0

    sget v0, Ljp/co/evangelion/nervhome/cb;->a:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_16

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x1050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Ljp/co/evangelion/nervhome/cb;->b:I

    sput v0, Ljp/co/evangelion/nervhome/cb;->a:I

    :cond_16
    sget v1, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v0, Ljp/co/evangelion/nervhome/cb;->b:I

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    if-lez v1, :cond_75

    if-lez v0, :cond_75

    if-lt v1, v3, :cond_2a

    if-ge v0, v4, :cond_7f

    :cond_2a
    int-to-float v2, v3

    int-to-float v5, v4

    div-float/2addr v2, v5

    if-le v3, v4, :cond_76

    int-to-float v0, v1

    div-float/2addr v0, v2

    float-to-int v0, v0

    :cond_32
    :goto_32
    sget v2, Ljp/co/evangelion/nervhome/cb;->a:I

    if-ne v1, v2, :cond_7c

    sget v2, Ljp/co/evangelion/nervhome/cb;->b:I

    if-ne v0, v2, :cond_7c

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    if-eqz v2, :cond_7c

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v2

    :goto_44
    sget v5, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v6, Ljp/co/evangelion/nervhome/cb;->b:I

    invoke-static {v5, v6, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v5, Ljp/co/evangelion/nervhome/cb;->f:Landroid/graphics/Canvas;

    sget-object v6, Ljp/co/evangelion/nervhome/cb;->c:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v6, v7}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    sget-object v7, Ljp/co/evangelion/nervhome/cb;->d:Landroid/graphics/Rect;

    sget v8, Ljp/co/evangelion/nervhome/cb;->a:I

    sub-int/2addr v8, v1

    div-int/lit8 v8, v8, 0x2

    sget v9, Ljp/co/evangelion/nervhome/cb;->b:I

    sub-int/2addr v9, v0

    div-int/lit8 v9, v9, 0x2

    invoke-virtual {v7, v8, v9, v1, v0}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v0, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    invoke-virtual {v0, v10, v10, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v0, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    sget-object v1, Ljp/co/evangelion/nervhome/cb;->d:Landroid/graphics/Rect;

    invoke-virtual {v5, p0, v0, v1, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    move-object p0, v2

    :cond_75
    :goto_75
    return-object p0

    :cond_76
    if-le v4, v3, :cond_32

    int-to-float v1, v0

    mul-float/2addr v1, v2

    float-to-int v1, v1

    goto :goto_32

    :cond_7c
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    goto :goto_44

    :cond_7f
    if-lt v3, v1, :cond_83

    if-ge v4, v0, :cond_75

    :cond_83
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sget v1, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v2, Ljp/co/evangelion/nervhome/cb;->b:I

    invoke-static {v1, v2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/cb;->f:Landroid/graphics/Canvas;

    sget-object v2, Ljp/co/evangelion/nervhome/cb;->c:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    sget v5, Ljp/co/evangelion/nervhome/cb;->a:I

    sub-int v3, v5, v3

    div-int/lit8 v3, v3, 0x2

    int-to-float v3, v3

    sget v5, Ljp/co/evangelion/nervhome/cb;->b:I

    sub-int v4, v5, v4

    div-int/lit8 v4, v4, 0x2

    int-to-float v4, v4

    invoke-virtual {v1, p0, v3, v4, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    move-object p0, v0

    goto :goto_75
.end method

.method static a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 11

    const/4 v6, -0x1

    sget v0, Ljp/co/evangelion/nervhome/cb;->a:I

    if-ne v0, v6, :cond_14

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x1050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Ljp/co/evangelion/nervhome/cb;->b:I

    sput v0, Ljp/co/evangelion/nervhome/cb;->a:I

    :cond_14
    sget v2, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v1, Ljp/co/evangelion/nervhome/cb;->b:I

    instance-of v0, p0, Landroid/graphics/drawable/PaintDrawable;

    if-eqz v0, :cond_79

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/PaintDrawable;

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/ShapeDrawable;->setIntrinsicWidth(I)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/ShapeDrawable;->setIntrinsicHeight(I)V

    :cond_25
    :goto_25
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v3

    if-lez v2, :cond_78

    if-lez v1, :cond_78

    if-lt v2, v0, :cond_35

    if-ge v1, v3, :cond_a2

    :cond_35
    int-to-float v4, v0

    int-to-float v5, v3

    div-float/2addr v4, v5

    if-le v0, v3, :cond_96

    int-to-float v0, v2

    div-float/2addr v0, v4

    float-to-int v0, v0

    move v1, v2

    :goto_3e
    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getOpacity()I

    move-result v2

    if-eq v2, v6, :cond_9f

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :goto_46
    sget v3, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v4, Ljp/co/evangelion/nervhome/cb;->b:I

    invoke-static {v3, v4, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/nervhome/cb;->f:Landroid/graphics/Canvas;

    invoke-virtual {v3, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    sget-object v4, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    sget v4, Ljp/co/evangelion/nervhome/cb;->a:I

    sub-int/2addr v4, v1

    div-int/lit8 v4, v4, 0x2

    sget v5, Ljp/co/evangelion/nervhome/cb;->b:I

    sub-int/2addr v5, v0

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v1, v4

    add-int/2addr v0, v5

    invoke-virtual {p0, v4, v5, v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    sget-object v0, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    new-instance p0, Ljp/co/evangelion/nervhome/z;

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    :cond_78
    :goto_78
    return-object p0

    :cond_79
    instance-of v0, p0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v0, :cond_25

    move-object v0, p0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getDensity()I

    move-result v3

    if-nez v3, :cond_25

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/BitmapDrawable;->setTargetDensity(Landroid/util/DisplayMetrics;)V

    goto :goto_25

    :cond_96
    if-le v3, v0, :cond_d7

    int-to-float v0, v1

    mul-float/2addr v0, v4

    float-to-int v0, v0

    move v8, v1

    move v1, v0

    move v0, v8

    goto :goto_3e

    :cond_9f
    sget-object v2, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    goto :goto_46

    :cond_a2
    if-ge v0, v2, :cond_78

    if-ge v3, v1, :cond_78

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    sget v5, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v6, Ljp/co/evangelion/nervhome/cb;->b:I

    invoke-static {v5, v6, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    sget-object v5, Ljp/co/evangelion/nervhome/cb;->f:Landroid/graphics/Canvas;

    invoke-virtual {v5, v4}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    sget-object v6, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/graphics/Rect;->set(Landroid/graphics/Rect;)V

    sub-int/2addr v2, v0

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v2

    add-int/2addr v3, v1

    invoke-virtual {p0, v2, v1, v0, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v5}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    sget-object v0, Ljp/co/evangelion/nervhome/cb;->e:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    new-instance p0, Ljp/co/evangelion/nervhome/z;

    invoke-direct {p0, v4}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    goto :goto_78

    :cond_d7
    move v0, v1

    move v1, v2

    goto/16 :goto_3e
.end method

.method static b(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;
    .registers 7

    const/4 v4, 0x0

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const/high16 v1, 0x1050000

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Ljp/co/evangelion/nervhome/cb;->b:I

    sput v0, Ljp/co/evangelion/nervhome/cb;->a:I

    sget v1, Ljp/co/evangelion/nervhome/cb;->b:I

    :try_start_12
    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;
    :try_end_17
    .catch Ljava/lang/OutOfMemoryError; {:try_start_12 .. :try_end_17} :catch_3b

    move-result-object v2

    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v3, v2}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {p0, v4, v4, v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, v3}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    const/16 v0, 0x5a

    const/16 v1, 0x5a

    const/4 v3, 0x1

    :try_start_2b
    invoke-static {v2, v0, v1, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    new-instance v0, Ljp/co/evangelion/nervhome/z;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V
    :try_end_37
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2b .. :try_end_37} :catch_39

    move-object p0, v0

    :goto_38
    return-object p0

    :catch_39
    move-exception v0

    goto :goto_38

    :catch_3b
    move-exception v0

    goto :goto_38
.end method
