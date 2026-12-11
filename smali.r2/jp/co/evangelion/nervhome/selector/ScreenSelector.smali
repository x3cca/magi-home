.class public Ljp/co/evangelion/nervhome/selector/ScreenSelector;
.super Landroid/opengl/GLSurfaceView;


# static fields
.field static final a:Ljava/lang/String;


# instance fields
.field public b:Ljp/co/evangelion/nervhome/selector/a/e;

.field protected c:Ljp/co/evangelion/nervhome/a/i;

.field protected d:Ljp/co/evangelion/nervhome/selector/b;

.field protected e:Ljp/co/evangelion/nervhome/selector/a;

.field public f:F

.field public g:F

.field public h:I

.field protected i:Ljp/co/evangelion/nervhome/selector/a/c;

.field public j:Ljp/co/evangelion/nervhome/selector/j;

.field private k:J

.field private l:Z

.field private m:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 10

    const/4 v6, 0x0

    const/16 v1, 0x8

    invoke-direct {p0, p1, p2}, Landroid/opengl/GLSurfaceView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView;->setEGLContextClientVersion(I)V

    const/16 v5, 0x10

    move-object v0, p0

    move v2, v1

    move v3, v1

    move v4, v1

    invoke-virtual/range {v0 .. v6}, Landroid/opengl/GLSurfaceView;->setEGLConfigChooser(IIIIII)V

    new-instance v0, Ljp/co/evangelion/nervhome/selector/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/selector/c;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(Ljp/co/evangelion/nervhome/a/j;)Ljp/co/evangelion/nervhome/a/i;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/opengl/GLSurfaceView;->setRenderer(Landroid/opengl/GLSurfaceView$Renderer;)V

    invoke-virtual {p0, v6}, Landroid/opengl/GLSurfaceView;->setRenderMode(I)V

    invoke-virtual {p0}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object v0

    const/4 v1, -0x3

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    return-void
.end method

.method private a(IZ)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v1, p1, 0x1f

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/c;->b()Z

    move-result v1

    if-eq v1, p2, :cond_13

    invoke-virtual {v0, p2}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    :cond_13
    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V
    .registers 6

    const/4 v1, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->j:Ljp/co/evangelion/nervhome/selector/j;

    if-eqz v0, :cond_e

    sget-object v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a:Ljava/lang/String;

    const-string v1, "autoRotate - in progress"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_d
    return-void

    :cond_e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/selector/a/d;->g:Z

    new-instance v0, Ljp/co/evangelion/nervhome/selector/j;

    invoke-direct {v0, p0, v3}, Ljp/co/evangelion/nervhome/selector/j;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->j:Ljp/co/evangelion/nervhome/selector/j;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->j:Ljp/co/evangelion/nervhome/selector/j;

    new-array v1, v1, [Ljava/lang/Integer;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_d
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    return v0
.end method

.method private b()V
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d()Z

    move-result v0

    if-nez v0, :cond_7

    :goto_6
    return-void

    :cond_7
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/selector/a/d;->g:Z

    goto :goto_6
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)Z
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d()Z

    move-result v0

    return v0
.end method

.method private c()V
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->j:Ljp/co/evangelion/nervhome/selector/j;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_f
    return-void
.end method

.method static synthetic d(I)I
    .registers 2

    add-int/lit8 v0, p0, 0x7

    rem-int/lit8 v0, v0, 0x7

    return v0
.end method

.method private d()Z
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    iget-boolean v0, v0, Ljp/co/evangelion/nervhome/selector/a/d;->g:Z

    return v0
.end method


# virtual methods
.method protected a(Ljp/co/evangelion/nervhome/a/j;)Ljp/co/evangelion/nervhome/a/i;
    .registers 4

    new-instance v0, Ljp/co/evangelion/nervhome/a/i;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljp/co/evangelion/nervhome/a/i;-><init>(Landroid/content/Context;Ljp/co/evangelion/nervhome/a/j;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    return-object v0
.end method

.method public final a(I)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_8

    iget p1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    :cond_8
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_22

    const/4 v0, 0x1

    :goto_f
    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IZ)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {v0, p1, v1, v2}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    return-void

    :cond_22
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public final a(IF)V
    .registers 10

    const-wide/16 v5, 0x29

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    if-nez v0, :cond_7

    :cond_6
    :goto_6
    return-void

    :cond_7
    neg-float v0, p2

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-nez v1, :cond_58

    iput v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_1b

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IZ)V

    :cond_1b
    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->k:J

    :goto_21
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    const v2, 0x3d8f5c29    # 0.07f

    mul-float/2addr v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {v0, p1, v1, v2}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    move-result v0

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->k:J

    sub-long/2addr v1, v3

    cmp-long v3, v1, v5

    if-gez v3, :cond_43

    sub-long v1, v5, v1

    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    :cond_43
    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->k:J

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v2, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v1, v2, :cond_6

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a(F)V

    goto :goto_6

    :cond_58
    iget v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    add-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    goto :goto_21
.end method

.method public final a(II)V
    .registers 9

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    if-nez v0, :cond_f

    new-instance v0, Ljp/co/evangelion/nervhome/selector/f;

    invoke-direct {v0, p0, p1, p2}, Ljp/co/evangelion/nervhome/selector/f;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;II)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_e
    return-void

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    const v2, 0x3d8f5c29    # 0.07f

    mul-float v3, v1, v2

    iget-object v4, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    new-instance v5, Ljp/co/evangelion/nervhome/selector/g;

    invoke-direct {v5, p0, p2}, Ljp/co/evangelion/nervhome/selector/g;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V

    move v1, p1

    move v2, p2

    invoke-virtual/range {v0 .. v5}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IIFLjp/co/evangelion/nervhome/selector/a/e;Ljp/co/evangelion/nervhome/selector/a/a;)V

    goto :goto_e
.end method

.method public final a(ILandroid/view/View;)V
    .registers 5

    invoke-static {p2}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/view/View;)Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervhome/selector/e;

    invoke-direct {v1, p0, p1, v0}, Ljp/co/evangelion/nervhome/selector/e;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;ILandroid/graphics/Bitmap;)V

    invoke-virtual {p0, v1}, Landroid/opengl/GLSurfaceView;->queueEvent(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/selector/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->e:Ljp/co/evangelion/nervhome/selector/a;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/selector/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d:Ljp/co/evangelion/nervhome/selector/b;

    return-void
.end method

.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    return v0
.end method

.method public final b(I)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_7

    :goto_6
    return-void

    :cond_7
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->m:Z

    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IZ)V

    iput p1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    new-instance v1, Ljp/co/evangelion/nervhome/selector/h;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/selector/h;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V

    invoke-virtual {v0, p1, v1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(ILjp/co/evangelion/nervhome/selector/a/a;)V

    goto :goto_6
.end method

.method public final c(I)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_7

    :goto_6
    return-void

    :cond_7
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c()V

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    new-instance v1, Ljp/co/evangelion/nervhome/selector/i;

    invoke-direct {v1, p0, p1}, Ljp/co/evangelion/nervhome/selector/i;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V

    invoke-virtual {v0, p1, v1}, Ljp/co/evangelion/nervhome/selector/a/d;->b(ILjp/co/evangelion/nervhome/selector/a/a;)V

    goto :goto_6
.end method

.method public onPause()V
    .registers 3

    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onPause()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_18

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c()V

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/selector/a/c;->a()V

    invoke-virtual {p0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    :cond_18
    return-void
.end method

.method public onResume()V
    .registers 1

    invoke-super {p0}, Landroid/opengl/GLSurfaceView;->onResume()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    const/4 v1, 0x0

    const/4 v6, 0x1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v0

    if-gt v0, v6, :cond_12

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v2, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-eq v0, v2, :cond_13

    :cond_12
    :goto_12
    return v6

    :cond_13
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    packed-switch v0, :pswitch_data_9a

    :cond_1e
    :goto_1e
    iput v2, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->f:F

    goto :goto_12

    :pswitch_21
    iput v2, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->f:F

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    iput-boolean v6, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->m:Z

    goto :goto_1e

    :pswitch_29
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->m:Z

    if-eqz v0, :cond_1e

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d()Z

    move-result v0

    if-nez v0, :cond_1e

    iget v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->f:F

    sub-float v1, v2, v1

    neg-float v1, v1

    invoke-virtual {p0, v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IF)V

    goto :goto_1e

    :pswitch_3e
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->m:Z

    if-eqz v0, :cond_1e

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d()Z

    move-result v0

    if-eqz v0, :cond_4e

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b()V

    :goto_4b
    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->m:Z

    goto :goto_1e

    :cond_4e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v3, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v3, :cond_74

    iget v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v3, 0x40800000    # 4.0f

    cmpg-float v0, v0, v3

    if-gtz v0, :cond_74

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljp/co/evangelion/nervhome/selector/a/c;->a(FF)Z

    move-result v0

    if-eqz v0, :cond_74

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->e:Ljp/co/evangelion/nervhome/selector/a;

    iget v3, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    invoke-interface {v0, v3}, Ljp/co/evangelion/nervhome/selector/a;->c(I)V

    goto :goto_4b

    :cond_74
    iget v3, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    iget v4, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    iget v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v5, 0x43480000    # 200.0f

    cmpl-float v0, v0, v5

    if-lez v0, :cond_97

    iget v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    neg-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    float-to-int v0, v0

    :goto_8c
    add-int/2addr v0, v4

    add-int/lit8 v0, v0, 0x7

    rem-int/lit8 v0, v0, 0x7

    invoke-virtual {p0, v3, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(II)V

    iput v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    goto :goto_4b

    :cond_97
    move v0, v1

    goto :goto_8c

    nop

    :pswitch_data_9a
    .packed-switch 0x0
        :pswitch_21
        :pswitch_3e
        :pswitch_29
    .end packed-switch
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/opengl/GLSurfaceView;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/opengl/GLSurfaceView;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 3

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->l:Z

    invoke-super {p0, p1}, Landroid/opengl/GLSurfaceView;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    return-void
.end method
