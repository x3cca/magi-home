.class public final Ljp/co/evangelion/nervhome/a/b;
.super Ljava/lang/Object;


# instance fields
.field public a:[F

.field public b:[S

.field public c:[F

.field public d:I

.field public e:I

.field public f:I

.field public g:I

.field public h:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 10

    const/4 v8, 0x1

    const/4 v7, 0x0

    const v6, 0x88e4

    const/4 v5, 0x0

    const v4, 0x8892

    const/4 v0, 0x3

    new-array v0, v0, [I

    array-length v1, v0

    invoke-static {v1, v0, v5}, Landroid/opengl/GLES20;->glGenBuffers(I[II)V

    aget v1, v0, v5

    invoke-static {v4, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    invoke-static {v2}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-static {v4, v1, v2, v6}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    const v1, 0x8893

    aget v2, v0, v8

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    const v1, 0x8893

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    array-length v2, v2

    mul-int/lit8 v2, v2, 0x2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    invoke-static {v3}, Ljava/nio/ShortBuffer;->wrap([S)Ljava/nio/ShortBuffer;

    move-result-object v3

    invoke-static {v1, v2, v3, v6}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    const/4 v1, 0x2

    aget v1, v0, v1

    invoke-static {v4, v1}, Landroid/opengl/GLES20;->glBindBuffer(II)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    array-length v1, v1

    mul-int/lit8 v1, v1, 0x4

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    invoke-static {v2}, Ljava/nio/FloatBuffer;->wrap([F)Ljava/nio/FloatBuffer;

    move-result-object v2

    invoke-static {v4, v1, v2, v6}, Landroid/opengl/GLES20;->glBufferData(IILjava/nio/Buffer;I)V

    aget v1, v0, v5

    iput v1, p0, Ljp/co/evangelion/nervhome/a/b;->f:I

    aget v1, v0, v8

    iput v1, p0, Ljp/co/evangelion/nervhome/a/b;->g:I

    const/4 v1, 0x2

    aget v0, v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/a/b;->h:I

    iput-object v7, p0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    iput-object v7, p0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    iput-object v7, p0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    return-void
.end method
