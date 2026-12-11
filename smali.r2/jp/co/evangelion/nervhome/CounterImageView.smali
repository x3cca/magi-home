.class public Ljp/co/evangelion/nervhome/CounterImageView;
.super Landroid/widget/ImageView;


# instance fields
.field private a:Ljava/lang/String;

.field private b:I

.field private c:I

.field private final d:Landroid/graphics/Rect;

.field private e:Landroid/graphics/Paint;

.field private f:Landroid/graphics/Paint;

.field private g:Landroid/graphics/Paint$FontMetrics;

.field private h:I

.field private i:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    const v0, -0xff0100

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    const v0, -0x999a

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/CounterImageView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    const v0, -0xff0100

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    const v0, -0x999a

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/CounterImageView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    iput v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    const v0, -0xff0100

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    const v0, -0x999a

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/CounterImageView;->a()V

    return-void
.end method

.method private a()V
    .registers 6

    const/4 v4, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    const/16 v2, 0xff

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41600000    # 14.0f

    mul-float/2addr v0, v1

    const/high16 v1, 0x3f000000    # 0.5f

    add-float/2addr v0, v1

    float-to-int v0, v0

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->e:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/graphics/Paint;->setARGB(IIII)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->g:Landroid/graphics/Paint$FontMetrics;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0008

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    return-void
.end method


# virtual methods
.method public final a(II)V
    .registers 10

    const/4 v6, 0x0

    const/high16 v5, 0x3fc00000    # 1.5f

    const/4 v1, 0x0

    if-eqz p2, :cond_20

    iget v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    if-eq p2, v0, :cond_20

    iput p2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    const/4 v0, 0x3

    new-array v0, v0, [F

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    invoke-static {v2, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 v2, 0x2

    const v3, 0x3dcccccd    # 0.1f

    aput v3, v0, v2

    invoke-static {v0}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    :cond_20
    if-lez p1, :cond_67

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0, v2, v6, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    add-int/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    new-instance v0, Landroid/graphics/RadialGradient;

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    neg-int v2, v2

    int-to-float v2, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    int-to-float v3, v3

    mul-float/2addr v3, v5

    iget v4, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    iget v5, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    sget-object v6, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->e:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    :goto_66
    return-void

    :cond_67
    const/4 v0, -0x1

    if-ne p1, v0, :cond_ad

    const-string v0, "?"

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0, v2, v6, v3, v4}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    add-int/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    new-instance v0, Landroid/graphics/RadialGradient;

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    neg-int v2, v2

    int-to-float v2, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    int-to-float v3, v3

    mul-float/2addr v3, v5

    iget v4, p0, Ljp/co/evangelion/nervhome/CounterImageView;->h:I

    iget v5, p0, Ljp/co/evangelion/nervhome/CounterImageView;->i:I

    sget-object v6, Landroid/graphics/Shader$TileMode;->MIRROR:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->e:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_66

    :cond_ad
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    goto :goto_66
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 7

    const/4 v4, 0x0

    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    if-eqz v0, :cond_6c

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    sub-int/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->c:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    iget v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->g:Landroid/graphics/Paint$FontMetrics;

    iget v2, v2, Landroid/graphics/Paint$FontMetrics;->top:F

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v2, v3

    sub-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    add-int/lit8 v1, v1, 0x1

    int-to-float v1, v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->d:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    neg-int v0, v0

    div-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    iget v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->b:I

    int-to-float v1, v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CounterImageView;->e:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v0, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CounterImageView;->a:Ljava/lang/String;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;->f:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_6c
    return-void
.end method
