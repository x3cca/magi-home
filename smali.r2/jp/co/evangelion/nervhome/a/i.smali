.class public Ljp/co/evangelion/nervhome/a/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/opengl/GLSurfaceView$Renderer;


# static fields
.field static final k:Ljava/lang/String;

.field public static l:F

.field public static m:F

.field public static n:F

.field public static o:F


# instance fields
.field public p:Ljp/co/evangelion/nervhome/a/h;

.field protected q:Landroid/content/Context;

.field protected r:I

.field protected s:I

.field protected t:I

.field protected u:I

.field protected v:I

.field protected w:I

.field protected x:Ljp/co/evangelion/nervhome/a/j;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const-class v0, Ljp/co/evangelion/nervhome/a/i;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    const v0, 0x3dcccccd    # 0.1f

    sput v0, Ljp/co/evangelion/nervhome/a/i;->l:F

    const/high16 v0, 0x41200000    # 10.0f

    sput v0, Ljp/co/evangelion/nervhome/a/i;->m:F

    const/high16 v0, 0x44340000    # 720.0f

    sput v0, Ljp/co/evangelion/nervhome/a/i;->n:F

    const/high16 v0, 0x3f000000    # 0.5f

    sget v1, Ljp/co/evangelion/nervhome/a/i;->l:F

    sget v2, Ljp/co/evangelion/nervhome/a/i;->n:F

    div-float/2addr v1, v2

    mul-float/2addr v0, v1

    sput v0, Ljp/co/evangelion/nervhome/a/i;->o:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljp/co/evangelion/nervhome/a/j;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/evangelion/nervhome/a/i;->q:Landroid/content/Context;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/a/i;->x:Ljp/co/evangelion/nervhome/a/j;

    return-void
.end method

.method private static a(ILjava/lang/String;)I
    .registers 7

    const/4 v0, 0x0

    invoke-static {p0}, Landroid/opengl/GLES20;->glCreateShader(I)I

    move-result v1

    if-eqz v1, :cond_41

    invoke-static {v1, p1}, Landroid/opengl/GLES20;->glShaderSource(ILjava/lang/String;)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glCompileShader(I)V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const v3, 0x8b81

    invoke-static {v1, v3, v2, v0}, Landroid/opengl/GLES20;->glGetShaderiv(II[II)V

    aget v2, v2, v0

    if-nez v2, :cond_41

    sget-object v2, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Could not compile shader "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetShaderInfoLog(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteShader(I)V

    :goto_40
    return v0

    :cond_41
    move v0, v1

    goto :goto_40
.end method

.method private static a(Landroid/content/res/Resources;I)Ljava/lang/String;
    .registers 6

    new-instance v1, Ljava/lang/StringBuffer;

    invoke-direct {v1}, Ljava/lang/StringBuffer;-><init>()V

    :try_start_5
    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;

    move-result-object v0

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-direct {v3, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    :goto_13
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2e

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "line.separator"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    :try_end_25
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_25} :catch_26

    goto :goto_13

    :catch_26
    move-exception v0

    sget-object v2, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    const-string v3, "Failed to load asset file."

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_2e
    invoke-virtual {v1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static a(Ljava/lang/String;)V
    .registers 5

    invoke-static {}, Landroid/opengl/GLES20;->glGetError()I

    move-result v0

    if-eqz v0, :cond_3f

    sget-object v1, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Ljava/lang/RuntimeException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ": glError "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_3f
    return-void
.end method


# virtual methods
.method public onDrawFrame(Ljavax/microedition/khronos/opengles/GL10;)V
    .registers 9

    const/4 v3, 0x1

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/a/a;->a()V

    const/16 v1, 0x4100

    invoke-static {v1}, Landroid/opengl/GLES20;->glClear(I)V

    iget v1, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    invoke-static {v1}, Landroid/opengl/GLES20;->glUseProgram(I)V

    const-string v1, "glUseProgram"

    invoke-static {v1}, Ljp/co/evangelion/nervhome/a/i;->a(Ljava/lang/String;)V

    iget v1, p0, Ljp/co/evangelion/nervhome/a/i;->s:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/a/a;->c:[F

    invoke-static {v1, v3, v0, v2, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget v1, p0, Ljp/co/evangelion/nervhome/a/i;->t:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/a/a;->d:[F

    invoke-static {v1, v3, v0, v2, v0}, Landroid/opengl/GLES20;->glUniformMatrix4fv(IIZ[FI)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/h;->e:[I

    array-length v2, v1

    :goto_33
    if-ge v0, v2, :cond_4d

    aget v3, v1, v0

    iget-object v4, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v4, v4, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    aget-object v3, v4, v3

    iget-boolean v4, v3, Ljp/co/evangelion/nervhome/a/c;->c:Z

    if-eqz v4, :cond_4a

    iget v4, p0, Ljp/co/evangelion/nervhome/a/i;->u:I

    iget v5, p0, Ljp/co/evangelion/nervhome/a/i;->v:I

    iget v6, p0, Ljp/co/evangelion/nervhome/a/i;->w:I

    invoke-virtual {v3, v4, v5, v6}, Ljp/co/evangelion/nervhome/a/c;->a(III)V

    :cond_4a
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    :cond_4d
    return-void
.end method

.method public onSurfaceChanged(Ljavax/microedition/khronos/opengles/GL10;II)V
    .registers 11

    const/4 v0, 0x0

    invoke-static {v0, v0, p2, p3}, Landroid/opengl/GLES20;->glViewport(IIII)V

    int-to-float v0, p2

    sget v1, Ljp/co/evangelion/nervhome/a/i;->o:F

    mul-float v2, v0, v1

    int-to-float v0, p3

    sget v1, Ljp/co/evangelion/nervhome/a/i;->o:F

    mul-float v4, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    neg-float v1, v2

    neg-float v3, v4

    sget v5, Ljp/co/evangelion/nervhome/a/i;->l:F

    sget v6, Ljp/co/evangelion/nervhome/a/i;->m:F

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/a/a;->a(FFFFFF)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/i;->x:Ljp/co/evangelion/nervhome/a/j;

    invoke-interface {v0, p2, p3}, Ljp/co/evangelion/nervhome/a/j;->a(II)V

    return-void
.end method

.method public onSurfaceCreated(Ljavax/microedition/khronos/opengles/GL10;Ljavax/microedition/khronos/egl/EGLConfig;)V
    .registers 9

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/i;->q:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    sget v2, Ljp/co/evangelion/nervhome/bx;->c:I

    invoke-static {v1, v2}, Ljp/co/evangelion/nervhome/a/i;->a(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v2

    sget v3, Ljp/co/evangelion/nervhome/bx;->a:I

    invoke-static {v1, v3}, Ljp/co/evangelion/nervhome/a/i;->a(Landroid/content/res/Resources;I)Ljava/lang/String;

    move-result-object v1

    const v3, 0x8b31

    invoke-static {v3, v2}, Ljp/co/evangelion/nervhome/a/i;->a(ILjava/lang/String;)I

    move-result v2

    if-nez v2, :cond_76

    :cond_1e
    :goto_1e
    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    iget v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    const-string v1, "uProjection"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->s:I

    iget v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    const-string v1, "uView"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->t:I

    iget v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    const-string v1, "uModel"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetUniformLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->u:I

    iget v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    const-string v1, "aVertices"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->v:I

    iget v0, p0, Ljp/co/evangelion/nervhome/a/i;->r:I

    const-string v1, "aTextureCoords"

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glGetAttribLocation(ILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/a/i;->w:I

    const/16 v0, 0xb71

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v0, 0xbd0

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    const/16 v0, 0xb44

    invoke-static {v0}, Landroid/opengl/GLES20;->glDisable(I)V

    invoke-static {v4, v4, v4, v4}, Landroid/opengl/GLES20;->glClearColor(FFFF)V

    const/16 v0, 0x302

    const/16 v1, 0x303

    invoke-static {v0, v1}, Landroid/opengl/GLES20;->glBlendFunc(II)V

    const/16 v0, 0xbe2

    invoke-static {v0}, Landroid/opengl/GLES20;->glEnable(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/i;->x:Ljp/co/evangelion/nervhome/a/j;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/a/j;->a()V

    return-void

    :cond_76
    const v3, 0x8b30

    invoke-static {v3, v1}, Ljp/co/evangelion/nervhome/a/i;->a(ILjava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_1e

    invoke-static {}, Landroid/opengl/GLES20;->glCreateProgram()I

    move-result v1

    if-eqz v1, :cond_b9

    invoke-static {v1, v2}, Landroid/opengl/GLES20;->glAttachShader(II)V

    const-string v2, "glAttachShader"

    invoke-static {v2}, Ljp/co/evangelion/nervhome/a/i;->a(Ljava/lang/String;)V

    invoke-static {v1, v3}, Landroid/opengl/GLES20;->glAttachShader(II)V

    const-string v2, "glAttachShader"

    invoke-static {v2}, Ljp/co/evangelion/nervhome/a/i;->a(Ljava/lang/String;)V

    invoke-static {v1}, Landroid/opengl/GLES20;->glLinkProgram(I)V

    new-array v2, v5, [I

    const v3, 0x8b82

    invoke-static {v1, v3, v2, v0}, Landroid/opengl/GLES20;->glGetProgramiv(II[II)V

    aget v2, v2, v0

    if-eq v2, v5, :cond_b9

    sget-object v2, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    const-string v3, "Could not link program: "

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Ljp/co/evangelion/nervhome/a/i;->k:Ljava/lang/String;

    invoke-static {v1}, Landroid/opengl/GLES20;->glGetProgramInfoLog(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v1}, Landroid/opengl/GLES20;->glDeleteProgram(I)V

    goto/16 :goto_1e

    :cond_b9
    move v0, v1

    goto/16 :goto_1e
.end method
