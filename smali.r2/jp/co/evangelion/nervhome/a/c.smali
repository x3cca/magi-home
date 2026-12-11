.class public final Ljp/co/evangelion/nervhome/a/c;
.super Ljava/lang/Object;


# instance fields
.field protected a:Ljp/co/evangelion/nervhome/a/b;

.field protected b:Ljp/co/evangelion/nervhome/a/f;

.field protected c:Z

.field public d:Ljp/co/evangelion/nervhome/a/g;

.field public e:Ljp/co/evangelion/nervhome/a/g;

.field protected f:[F

.field protected g:[F

.field protected h:[F

.field protected i:[F

.field protected j:[F


# direct methods
.method public constructor <init>()V
    .registers 3

    const/16 v1, 0x10

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljp/co/evangelion/nervhome/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    new-instance v0, Ljp/co/evangelion/nervhome/a/g;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/g;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->g:[F

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->h:[F

    const/16 v0, 0x20

    new-array v0, v0, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->j:[F

    new-array v0, v1, [F

    iput-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/opengl/Matrix;->setIdentityM([FI)V

    return-void
.end method


# virtual methods
.method public final a()Ljp/co/evangelion/nervhome/a/f;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->b:Ljp/co/evangelion/nervhome/a/f;

    return-object v0
.end method

.method public final a(F)V
    .registers 4

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iput p1, v0, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iput v1, v0, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iput v1, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    return-void
.end method

.method public final a(FFF)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iput p1, v0, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iput p2, v0, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iput p3, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    return-void
.end method

.method public final a(III)V
    .registers 16

    const/16 v6, 0x10

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v4, 0x0

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->h:[F

    iget-object v5, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    array-length v5, v5

    invoke-static {v0, v1, v2, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v2, v0, Ljp/co/evangelion/nervhome/a/g;->a:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_dc

    iget v2, v0, Ljp/co/evangelion/nervhome/a/g;->b:F

    cmpl-float v2, v2, v4

    if-nez v2, :cond_dc

    iget v0, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_dc

    move v0, v11

    :goto_26
    if-nez v0, :cond_39

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->h:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v5, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v5, v5, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v7, p0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v7, v7, Ljp/co/evangelion/nervhome/a/g;->c:F

    invoke-static {v0, v1, v2, v5, v7}, Landroid/opengl/Matrix;->translateM([FIFFF)V

    :cond_39
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iget v0, v0, Ljp/co/evangelion/nervhome/a/g;->a:F

    cmpl-float v0, v0, v4

    if-nez v0, :cond_df

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    iget-object v5, p0, Ljp/co/evangelion/nervhome/a/c;->f:[F

    array-length v5, v5

    invoke-static {v0, v1, v2, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :goto_4b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iget v0, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    cmpl-float v0, v0, v4

    if-eqz v0, :cond_6a

    iget-object v5, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iget v7, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    move v8, v4

    move v9, v4

    move v10, v3

    invoke-static/range {v5 .. v10}, Landroid/opengl/Matrix;->setRotateM([FIFFFF)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    iget-object v4, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    move v3, v6

    move v5, v1

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    :cond_6a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->g:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->h:[F

    iget-object v4, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    move v3, v1

    move v5, v1

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->multiplyMM([FI[FI[FI)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->g:[F

    invoke-static {p1, v11, v1, v0, v1}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    const v0, 0x8892

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/b;->f:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    invoke-static {p2}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const/4 v3, 0x3

    const/16 v4, 0x1406

    move v2, p2

    move v5, v1

    move v6, v1

    move v7, v1

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    const v0, 0x8893

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/b;->g:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->b:Ljp/co/evangelion/nervhome/a/f;

    if-eqz v0, :cond_eb

    move v0, v11

    :goto_a0
    if-eqz v0, :cond_ed

    const v0, 0x8892

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/b;->h:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v0, 0x84c0

    invoke-static {v0}, Landroid/opengl/GLES20;->glActiveTexture(I)V

    const/16 v0, 0xde1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->b:Ljp/co/evangelion/nervhome/a/f;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/f;->b:I

    invoke-static {v0, v2}, Landroid/opengl/GLES20;->glBindTexture(II)V

    invoke-static {p3}, Landroid/opengl/GLES20;->glEnableVertexAttribArray(I)V

    const/4 v3, 0x2

    const/16 v4, 0x1406

    move v2, p3

    move v5, v1

    move v6, v1

    move v7, v1

    invoke-static/range {v2 .. v7}, Landroid/opengl/GLES20;->glVertexAttribPointer(IIIZII)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v0, v0, Ljp/co/evangelion/nervhome/a/b;->d:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/b;->e:I

    const/16 v3, 0x1403

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glDrawElements(IIII)V

    invoke-static {p3}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    :goto_d8
    invoke-static {p2}, Landroid/opengl/GLES20;->glDisableVertexAttribArray(I)V

    return-void

    :cond_dc
    move v0, v1

    goto/16 :goto_26

    :cond_df
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->i:[F

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/g;->a:F

    move v5, v4

    invoke-static/range {v0 .. v5}, Landroid/opengl/Matrix;->setRotateM([FIFFFF)V

    goto/16 :goto_4b

    :cond_eb
    move v0, v1

    goto :goto_a0

    :cond_ed
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v0, v0, Ljp/co/evangelion/nervhome/a/b;->d:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    iget v2, v2, Ljp/co/evangelion/nervhome/a/b;->e:I

    const/16 v3, 0x1403

    invoke-static {v0, v2, v3, v1}, Landroid/opengl/GLES20;->glDrawElements(IIII)V

    goto :goto_d8
.end method

.method public final a(Ljp/co/evangelion/nervhome/a/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/a/c;->a:Ljp/co/evangelion/nervhome/a/b;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/a/f;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/a/c;->b:Ljp/co/evangelion/nervhome/a/f;

    return-void
.end method

.method public final a(Z)V
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervhome/a/c;->c:Z

    return-void
.end method

.method public final b()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/a/c;->c:Z

    return v0
.end method
