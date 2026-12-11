.class public Ljp/co/evangelion/nervhome/a/e;
.super Ljp/co/evangelion/nervhome/a/i;


# static fields
.field static final a:Ljava/lang/String;

.field protected static final b:F


# instance fields
.field public c:Z

.field protected d:F

.field protected e:I

.field protected f:I

.field protected g:F

.field protected h:F

.field protected i:F

.field protected j:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-class v0, Ljp/co/evangelion/nervhome/a/e;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/a/e;->a:Ljava/lang/String;

    const/high16 v0, 0x41700000    # 15.0f

    sget v1, Ljp/co/evangelion/nervhome/a/e;->o:F

    mul-float/2addr v0, v1

    sput v0, Ljp/co/evangelion/nervhome/a/e;->b:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljp/co/evangelion/nervhome/a/j;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/a/i;-><init>(Landroid/content/Context;Ljp/co/evangelion/nervhome/a/j;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/a/e;->c:Z

    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 16

    const v13, 0x3f828f5c    # 1.02f

    const/4 v12, 0x1

    const/4 v8, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/a/e;->c:Z

    if-nez v0, :cond_d

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/a/i;->onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V

    :cond_c
    return-void

    :cond_d
    const/16 v0, 0x4100

    invoke-static {v0}, Landroid/opengl/GLES20;->glClear(I)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->r:I

    invoke-static {v0}, Landroid/opengl/GLES20;->glUseProgram(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/a;->a()V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->t:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/a;->d:[F

    invoke-static {v0, v12, v8, v1, v8}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v9, v0, Ljp/co/evangelion/nervhome/a/h;->e:[I

    array-length v10, v9

    move v7, v8

    :goto_2f
    if-ge v7, v10, :cond_7e

    aget v0, v9, v7

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    aget-object v11, v1, v0

    iget-boolean v0, v11, Ljp/co/evangelion/nervhome/a/c;->c:Z

    if-eqz v0, :cond_7a

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->j:I

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->f:I

    invoke-static {v8, v8, v0, v1}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->i:F

    iget-object v1, v11, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v1, v1, Ljp/co/evangelion/nervhome/a/g;->b:F

    neg-float v1, v1

    add-float/2addr v1, v13

    mul-float v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->g:F

    neg-float v1, v1

    sub-float/2addr v1, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/a/e;->g:F

    sub-float v2, v3, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/a/e;->h:F

    neg-float v3, v3

    iget v4, p0, Ljp/co/evangelion/nervhome/a/e;->h:F

    sget v5, Ljp/co/evangelion/nervhome/a/e;->l:F

    sget v6, Ljp/co/evangelion/nervhome/a/e;->m:F

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/a/a;->a(FFFFFF)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->s:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/a;->c:[F

    invoke-static {v0, v12, v8, v1, v8}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->u:I

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->v:I

    iget v2, p0, Ljp/co/evangelion/nervhome/a/e;->w:I

    invoke-virtual {v11, v0, v1, v2}, Ljp/co/evangelion/nervhome/a/c;->a(III)V

    :cond_7a
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_2f

    :cond_7e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v9, v0, Ljp/co/evangelion/nervhome/a/h;->e:[I

    array-length v10, v9

    move v7, v8

    :goto_84
    if-ge v7, v10, :cond_c

    aget v0, v9, v7

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    aget-object v11, v1, v0

    iget-boolean v0, v11, Ljp/co/evangelion/nervhome/a/c;->c:Z

    if-eqz v0, :cond_d0

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->j:I

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/a/e;->f:I

    invoke-static {v0, v8, v1, v2}, Landroid/opengl/GLES20;->glViewport(IIII)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->i:F

    iget-object v1, v11, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v1, v1, Ljp/co/evangelion/nervhome/a/g;->b:F

    neg-float v1, v1

    add-float/2addr v1, v13

    mul-float v2, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->g:F

    neg-float v1, v1

    add-float/2addr v1, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/a/e;->g:F

    add-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/a/e;->h:F

    neg-float v3, v3

    iget v4, p0, Ljp/co/evangelion/nervhome/a/e;->h:F

    sget v5, Ljp/co/evangelion/nervhome/a/e;->l:F

    sget v6, Ljp/co/evangelion/nervhome/a/e;->m:F

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/a/a;->a(FFFFFF)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->s:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/e;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/a;->c:[F

    invoke-static {v0, v12, v8, v1, v8}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v0, p0, Ljp/co/evangelion/nervhome/a/e;->u:I

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->v:I

    iget v2, p0, Ljp/co/evangelion/nervhome/a/e;->w:I

    invoke-virtual {v11, v0, v1, v2}, Ljp/co/evangelion/nervhome/a/c;->a(III)V

    :cond_d0
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_84
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .registers 6

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/a/e;->c:Z

    if-nez v0, :cond_8

    invoke-super {p0, p1, p2, p3}, Ljp/co/evangelion/nervhome/a/i;->onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V

    :goto_7
    return-void

    :cond_8
    iput p2, p0, Ljp/co/evangelion/nervhome/a/e;->e:I

    iput p3, p0, Ljp/co/evangelion/nervhome/a/e;->f:I

    new-instance v0, Ljp/co/sharp/android/stereo3dlcd/Parallax;

    invoke-direct {v0}, Ljp/co/sharp/android/stereo3dlcd/Parallax;-><init>()V

    invoke-virtual {v0}, Ljp/co/sharp/android/stereo3dlcd/Parallax;->get3dDepthSettingsFl()F

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/e;->d:F

    int-to-float v0, p2

    sget v1, Ljp/co/evangelion/nervhome/a/e;->o:F

    mul-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/a/e;->g:F

    int-to-float v0, p3

    sget v1, Ljp/co/evangelion/nervhome/a/e;->o:F

    mul-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/a/e;->h:F

    sget v0, Ljp/co/evangelion/nervhome/a/e;->b:F

    iget v1, p0, Ljp/co/evangelion/nervhome/a/e;->d:F

    mul-float/2addr v0, v1

    const v1, -0x414ccccd    # -0.35f

    mul-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/a/e;->i:F

    shr-int/lit8 v0, p2, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/a/e;->j:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/e;->x:Ljp/co/evangelion/nervhome/a/j;

    invoke-interface {v0, p2, p3}, Ljp/co/evangelion/nervhome/a/j;->a(II)V

    goto :goto_7
.end method
