.class public Ljp/co/evangelion/nervhome/selector/a/c;
.super Landroid/view/SurfaceView;


# static fields
.field static final a:Ljava/lang/String;


# instance fields
.field b:Landroid/graphics/Rect;

.field private c:Landroid/graphics/Bitmap;

.field private d:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/c;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0, p1}, Landroid/view/SurfaceView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, -0x2

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->d:Landroid/graphics/Paint;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->d:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Ljp/co/evangelion/nervhome/bw;->b:I

    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setZOrderOnTop(Z)V

    return-void
.end method

.method private a(I)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/SurfaceHolder;->lockCanvas()Landroid/graphics/Canvas;

    move-result-object v0

    if-nez v0, :cond_12

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/c;->a:Ljava/lang/String;

    const-string v1, "draw canvas is null."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_11
    return-void

    :cond_12
    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/a/c;->d:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/selector/a/c;->draw(Landroid/graphics/Canvas;)V

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/SurfaceHolder;->unlockCanvasAndPost(Landroid/graphics/Canvas;)V

    goto :goto_11
.end method


# virtual methods
.method public final a()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a(I)V

    return-void
.end method

.method public final a(F)V
    .registers 4

    const/high16 v0, 0x41a00000    # 20.0f

    cmpl-float v0, p1, v0

    if-lez v0, :cond_b

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a(I)V

    :cond_a
    :goto_a
    return-void

    :cond_b
    float-to-int v0, p1

    mul-int/lit8 v0, v0, 0x3

    rsub-int/lit8 v0, v0, 0x3c

    rem-int/lit8 v1, v0, 0x5

    if-nez v1, :cond_a

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a(I)V

    goto :goto_a
.end method

.method public final a(FF)Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->left:I

    int-to-float v0, v0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->right:I

    int-to-float v0, v0

    cmpg-float v0, p1, v0

    if-gtz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    cmpl-float v0, p2, v0

    if-ltz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    cmpg-float v0, p2, v0

    if-gtz v0, :cond_26

    const/4 v0, 0x1

    :goto_25
    return v0

    :cond_26
    const/4 v0, 0x0

    goto :goto_25
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 6

    invoke-super {p0, p1}, Landroid/view/SurfaceView;->draw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v1, v1, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v2, v2, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/selector/a/c;->d:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 11

    new-instance v0, Landroid/graphics/Rect;

    div-int/lit8 v1, p1, 0x2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    div-int/lit8 v2, p2, 0x2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    div-int/lit8 v3, p1, 0x2

    iget-object v4, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    div-int/lit8 v4, p2, 0x2

    iget-object v5, p0, Ljp/co/evangelion/nervhome/selector/a/c;->c:Landroid/graphics/Bitmap;

    invoke-virtual {v5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->top:I

    add-int/lit8 v1, v1, 0x18

    iput v1, v0, Landroid/graphics/Rect;->top:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/a/c;->b:Landroid/graphics/Rect;

    iget v1, v0, Landroid/graphics/Rect;->bottom:I

    add-int/lit8 v1, v1, 0x18

    iput v1, v0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method
