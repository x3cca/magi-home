.class public Ljp/co/evangelion/nervhome/selector/a/d;
.super Ljp/co/evangelion/nervhome/a/h;


# static fields
.field static final f:Ljava/lang/String;


# instance fields
.field public g:Z

.field private h:I

.field private i:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/d;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/d;->f:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/a/h;-><init>()V

    return-void
.end method

.method private static a(I)F
    .registers 4

    const/high16 v2, 0x43b40000    # 360.0f

    const v0, 0x424db6db

    neg-int v1, p0

    int-to-float v1, v1

    mul-float/2addr v0, v1

    add-float/2addr v0, v2

    rem-float/2addr v0, v2

    return v0
.end method

.method public static a(Landroid/content/res/Resources;)Ljp/co/evangelion/nervhome/selector/a/d;
    .registers 12

    const/high16 v5, 0x3fc00000    # 1.5f

    const v8, -0x40333333    # -1.6f

    const/4 v2, 0x0

    const/4 v7, 0x0

    const/4 v10, 0x1

    new-instance v3, Ljp/co/evangelion/nervhome/selector/a/d;

    invoke-direct {v3}, Ljp/co/evangelion/nervhome/selector/a/d;-><init>()V

    const/4 v0, 0x4

    new-array v0, v0, [Ljp/co/evangelion/nervhome/a/b;

    iput-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    const/16 v0, 0x25

    new-array v0, v0, [Ljp/co/evangelion/nervhome/a/f;

    iput-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    const/16 v0, 0x26

    new-array v0, v0, [Ljp/co/evangelion/nervhome/a/c;

    iput-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    const v0, 0x40266666    # 2.6f

    const v1, 0x40266666    # 2.6f

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/a/d;->a(FF)Ljp/co/evangelion/nervhome/a/b;

    move-result-object v0

    iget-object v1, v3, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    aput-object v0, v1, v2

    sget v1, Ljp/co/evangelion/nervhome/bw;->e:I

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    iget-object v4, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    aput-object v1, v4, v10

    new-instance v4, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v4, v7, v7, v5}, Ljp/co/evangelion/nervhome/a/c;->a(FFF)V

    const/high16 v1, 0x43870000    # 270.0f

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(F)V

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v1, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    aput-object v4, v1, v2

    sget v1, Ljp/co/evangelion/nervhome/bw;->d:I

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    iget-object v4, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    aput-object v1, v4, v10

    new-instance v4, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v4, v7, v7, v8}, Ljp/co/evangelion/nervhome/a/c;->a(FFF)V

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(F)V

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    aput-object v4, v0, v10

    invoke-static {}, Ljp/co/evangelion/nervhome/selector/a/i;->a()Ljp/co/evangelion/nervhome/a/b;

    move-result-object v0

    iget-object v1, v3, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    const/4 v4, 0x2

    aput-object v0, v1, v4

    sget v1, Ljp/co/evangelion/nervhome/bw;->c:I

    invoke-static {p0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    iget-object v4, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    aput-object v1, v4, v2

    new-instance v4, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v4, v7, v7, v5}, Ljp/co/evangelion/nervhome/a/c;->a(FFF)V

    const/high16 v5, 0x43870000    # 270.0f

    invoke-virtual {v4, v5}, Ljp/co/evangelion/nervhome/a/c;->a(F)V

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v5, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    const/4 v6, 0x2

    aput-object v4, v5, v6

    new-instance v4, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v4, v7, v7, v8}, Ljp/co/evangelion/nervhome/a/c;->a(FFF)V

    const/high16 v0, 0x42b40000    # 90.0f

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(F)V

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    const/4 v1, 0x3

    aput-object v4, v0, v1

    invoke-static {}, Ljp/co/evangelion/nervhome/selector/a/f;->a()Ljp/co/evangelion/nervhome/a/b;

    move-result-object v0

    iget-object v1, v3, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    aput-object v0, v1, v10

    sget v1, Ljp/co/evangelion/nervhome/bx;->b:I

    invoke-static {p0, v1}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/content/res/Resources;I)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    iget-object v4, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    const/4 v5, 0x3

    aput-object v1, v4, v5

    new-instance v4, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v4, v0}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v4, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    const/4 v1, 0x4

    aput-object v4, v0, v1

    invoke-static {}, Ljp/co/evangelion/nervhome/selector/a/b;->a()Ljp/co/evangelion/nervhome/a/b;

    move-result-object v4

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    aput-object v4, v0, v10

    invoke-static {}, Ljp/co/evangelion/nervhome/selector/a/f;->b()Ljava/util/List;

    move-result-object v5

    move v1, v2

    :goto_fc
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    if-ge v1, v0, :cond_13a

    invoke-interface {v5, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/a/g;

    sget v6, Ljp/co/evangelion/nervhome/bw;->a:I

    add-int/2addr v6, v1

    invoke-static {p0, v6}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-static {v6}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v6

    iget-object v7, v3, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    add-int/lit8 v8, v1, 0x4

    aput-object v6, v7, v8

    new-instance v7, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v7}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    iget v8, v0, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget v9, v0, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget v0, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    invoke-virtual {v7, v8, v9, v0}, Ljp/co/evangelion/nervhome/a/c;->a(FFF)V

    invoke-virtual {v7, v4}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v7, v6}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v7, v10}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v6, v1, 0x5

    aput-object v7, v0, v6

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_fc

    :cond_13a
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v0

    iput v0, v3, Ljp/co/evangelion/nervhome/selector/a/d;->h:I

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->e:[I

    :goto_147
    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->e:[I

    array-length v0, v0

    if-ge v2, v0, :cond_153

    iget-object v0, v3, Ljp/co/evangelion/nervhome/a/h;->e:[I

    aput v2, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_147

    :cond_153
    return-object v3
.end method

.method private a(FFF)V
    .registers 11

    const v0, 0x3c8efa35

    mul-float/2addr v0, p1

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    float-to-double v2, p2

    float-to-double v4, v0

    invoke-static {v4, v5}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    mul-double/2addr v2, v4

    double-to-float v2, v2

    neg-float v3, p2

    float-to-double v3, v3

    float-to-double v5, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    mul-double/2addr v3, v5

    double-to-float v0, v3

    iget-object v3, v1, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iput v2, v3, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v2, v1, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iput v0, v2, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v0, v1, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iput p3, v0, Ljp/co/evangelion/nervhome/a/g;->c:F

    return-void
.end method

.method private b(I)V
    .registers 7

    const/4 v4, 0x7

    const/4 v0, 0x0

    move v1, v0

    :goto_3
    if-ge v1, v4, :cond_2f

    sub-int v0, p1, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_1b

    rem-int v2, v4, v0

    int-to-float v2, v2

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    const/high16 v3, -0x40800000    # -1.0f

    mul-float/2addr v0, v3

    mul-float/2addr v0, v2

    float-to-int v0, v0

    :cond_1b
    if-gez v0, :cond_21

    mul-int/lit8 v0, v0, -0x1

    add-int/lit8 v0, v0, 0x3

    :cond_21
    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/h;->e:[I

    rsub-int/lit8 v0, v0, 0x6

    add-int/lit8 v0, v0, 0x1f

    add-int/lit8 v3, v1, 0x1f

    aput v3, v2, v0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_3

    :cond_2f
    return-void
.end method


# virtual methods
.method public final a(IFLjp/co/evangelion/nervhome/selector/a/e;)F
    .registers 16

    invoke-static {p1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(I)F

    move-result v0

    add-float/2addr v0, p2

    const/high16 v1, 0x43b40000    # 360.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float v2, v0, v1

    const v0, 0x424db6db

    rem-float v0, v2, v0

    const v1, 0x424db6db

    sub-float/2addr v1, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v1, 0x3f828f5c    # 1.02f

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne p3, v0, :cond_5c

    const v0, 0x3f2e147b    # 0.68f

    :goto_23
    add-float/2addr v0, v1

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne p3, v1, :cond_36

    const/high16 v1, 0x41a00000    # 20.0f

    cmpg-float v1, v4, v1

    if-gtz v1, :cond_36

    const/high16 v1, 0x41a00000    # 20.0f

    sub-float/2addr v1, v4

    const v3, 0x3c23d70a    # 0.01f

    mul-float/2addr v1, v3

    sub-float/2addr v0, v1

    :cond_36
    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne p3, v1, :cond_60

    const/4 v1, 0x0

    :goto_3b
    invoke-direct {p0, v2, v0, v1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(FFF)V

    const/high16 v0, 0x42b40000    # 90.0f

    sub-float v0, v2, v0

    neg-float v0, v0

    const/high16 v1, 0x43b40000    # 360.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float v5, v0, v1

    const/4 v0, 0x0

    :goto_4b
    iget v1, p0, Ljp/co/evangelion/nervhome/selector/a/d;->h:I

    if-ge v0, v1, :cond_64

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v2, v0, 0x5

    aget-object v1, v1, v2

    iget-object v1, v1, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iput v5, v1, Ljp/co/evangelion/nervhome/a/g;->c:F

    add-int/lit8 v0, v0, 0x1

    goto :goto_4b

    :cond_5c
    const v0, 0x3fe3d70a    # 1.78f

    goto :goto_23

    :cond_60
    const v1, 0x3e19999a    # 0.15f

    goto :goto_3b

    :cond_64
    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    const/16 v1, 0x1f

    aget-object v0, v0, v1

    if-eqz v0, :cond_11e

    const/4 v3, -0x1

    const v1, 0x7f7fffff    # Float.MAX_VALUE

    const/4 v2, 0x0

    :goto_71
    const/4 v0, 0x7

    if-ge v2, v0, :cond_da

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v6, v2, 0x1f

    aget-object v0, v0, v6

    iget-object v6, v0, Ljp/co/evangelion/nervhome/a/c;->e:Ljp/co/evangelion/nervhome/a/g;

    iput v5, v6, Ljp/co/evangelion/nervhome/a/g;->c:F

    const v6, 0x424db6db

    neg-int v7, v2

    int-to-float v7, v7

    mul-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    add-float/2addr v6, v7

    const/high16 v7, 0x43b40000    # 360.0f

    rem-float/2addr v6, v7

    const v7, 0x3c8efa35

    mul-float/2addr v6, v7

    iget-object v7, v0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    const-wide v8, 0x3ff051eb80000000L    # 1.0199999809265137

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->cos(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    double-to-float v8, v8

    iput v8, v7, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v7, v0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    const-wide v8, -0x400fae1480000000L    # -1.0199999809265137

    float-to-double v10, v6

    invoke-static {v10, v11}, Ljava/lang/Math;->sin(D)D

    move-result-wide v10

    mul-double/2addr v8, v10

    double-to-float v6, v8

    iput v6, v7, Ljp/co/evangelion/nervhome/a/g;->b:F

    sget-object v6, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne p3, v6, :cond_127

    iget-object v6, p0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v6, v6, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iget v6, v6, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v7, v0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v7, v7, Ljp/co/evangelion/nervhome/a/g;->a:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget-object v8, p0, Ljp/co/evangelion/nervhome/a/h;->a:Ljp/co/evangelion/nervhome/a/a;

    iget-object v8, v8, Ljp/co/evangelion/nervhome/a/a;->a:Ljp/co/evangelion/nervhome/a/g;

    iget v8, v8, Ljp/co/evangelion/nervhome/a/g;->b:F

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    iget v0, v0, Ljp/co/evangelion/nervhome/a/g;->b:F

    sub-float v0, v8, v0

    float-to-double v8, v0

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v0, v6

    cmpg-float v6, v0, v1

    if-gez v6, :cond_127

    move v1, v2

    :goto_d5
    add-int/lit8 v2, v2, 0x1

    move v3, v1

    move v1, v0

    goto :goto_71

    :cond_da
    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne p3, v0, :cond_11e

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v0, v4, v0

    if-gtz v0, :cond_11e

    const v0, 0x424db6db

    neg-int v1, v3

    int-to-float v1, v1

    mul-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    add-float/2addr v0, v1

    const/high16 v1, 0x43b40000    # 360.0f

    rem-float/2addr v0, v1

    const v1, 0x3c8efa35

    mul-float/2addr v0, v1

    const v1, 0x3f828f5c    # 1.02f

    const/high16 v2, 0x41a00000    # 20.0f

    sub-float/2addr v2, v4

    const v5, 0x3c75c28f    # 0.015f

    mul-float/2addr v2, v5

    add-float/2addr v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v3, v3, 0x1f

    aget-object v2, v2, v3

    iget-object v3, v2, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    float-to-double v5, v1

    float-to-double v7, v0

    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    mul-double/2addr v5, v7

    double-to-float v5, v5

    iput v5, v3, Ljp/co/evangelion/nervhome/a/g;->a:F

    iget-object v2, v2, Ljp/co/evangelion/nervhome/a/c;->d:Ljp/co/evangelion/nervhome/a/g;

    neg-float v1, v1

    float-to-double v5, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v0, v5

    double-to-float v0, v0

    iput v0, v2, Ljp/co/evangelion/nervhome/a/g;->b:F

    :cond_11e
    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-nez v0, :cond_126

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/selector/a/d;->b(I)V

    :cond_126
    return v4

    :cond_127
    move v0, v1

    move v1, v3

    goto :goto_d5
.end method

.method public final a(II)V
    .registers 9

    const/4 v1, 0x0

    int-to-float v0, p1

    int-to-float v2, p2

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/selector/a/h;->a(FF)Ljp/co/evangelion/nervhome/a/b;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/h;->b:[Ljp/co/evangelion/nervhome/a/b;

    const/4 v3, 0x2

    aput-object v2, v0, v3

    move v0, v1

    :goto_d
    const/4 v3, 0x7

    if-ge v0, v3, :cond_24

    new-instance v3, Ljp/co/evangelion/nervhome/a/c;

    invoke-direct {v3}, Ljp/co/evangelion/nervhome/a/c;-><init>()V

    invoke-virtual {v3, v2}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/b;)V

    invoke-virtual {v3, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    iget-object v4, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v5, v0, 0x1f

    aput-object v3, v4, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_24
    return-void
.end method

.method public final a(IIFLjp/co/evangelion/nervhome/selector/a/e;Ljp/co/evangelion/nervhome/selector/a/a;)V
    .registers 16

    const-wide/16 v8, 0x29

    const/high16 v1, 0x40800000    # 4.0f

    sub-int v0, p1, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_1a

    const/4 v2, 0x7

    rem-int/2addr v2, v0

    int-to-float v2, v2

    int-to-float v0, v0

    invoke-static {v0}, Ljava/lang/Math;->signum(F)F

    move-result v0

    const/high16 v3, -0x40800000    # -1.0f

    mul-float/2addr v0, v3

    mul-float/2addr v0, v2

    float-to-int v0, v0

    :cond_1a
    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/4 v3, 0x1

    if-le v2, v3, :cond_2a

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v1, v2

    :cond_2a
    const v2, 0x424db6db

    int-to-float v0, v0

    mul-float/2addr v0, v2

    sub-float v2, v0, p3

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v3

    :cond_35
    :goto_35
    const/4 v0, 0x0

    cmpl-float v0, v2, v0

    if-eqz v0, :cond_76

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v4

    iput-wide v4, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/selector/a/d;->g:Z

    if-eqz v0, :cond_74

    const/high16 v0, 0x40000000    # 2.0f

    :goto_46
    mul-float/2addr v0, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v5

    cmpg-float v4, v4, v5

    if-gez v4, :cond_57

    invoke-direct {p0, p2}, Ljp/co/evangelion/nervhome/selector/a/d;->b(I)V

    move v0, v2

    :cond_57
    add-float/2addr p3, v0

    invoke-virtual {p0, p1, p3, p4}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    move-result v4

    sub-float/2addr v2, v0

    invoke-interface {p5, v4}, Ljp/co/evangelion/nervhome/selector/a/a;->a(F)Z

    move-result v0

    if-eqz v0, :cond_76

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v4

    iget-wide v6, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    sub-long/2addr v4, v6

    cmp-long v0, v4, v8

    if-gez v0, :cond_35

    sub-long v4, v8, v4

    invoke-static {v4, v5}, Landroid/os/SystemClock;->sleep(J)V

    goto :goto_35

    :cond_74
    move v0, v1

    goto :goto_46

    :cond_76
    invoke-interface {p5}, Ljp/co/evangelion/nervhome/selector/a/a;->a()V

    return-void
.end method

.method public final a(ILandroid/graphics/Bitmap;)V
    .registers 8

    const/4 v3, 0x0

    const/4 v4, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a/h;->d:[Ljp/co/evangelion/nervhome/a/c;

    add-int/lit8 v1, p1, 0x1f

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/c;->a()Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    if-eqz v1, :cond_17

    new-array v2, v4, [I

    iget v1, v1, Ljp/co/evangelion/nervhome/a/f;->b:I

    aput v1, v2, v3

    invoke-static {v4, v2, v3}, Landroid/opengl/GLES20;->glDeleteTextures(I[II)V

    :cond_17
    invoke-static {p2}, Ljp/co/evangelion/nervhome/a/f;->a(Landroid/graphics/Bitmap;)Ljp/co/evangelion/nervhome/a/f;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/a/h;->c:[Ljp/co/evangelion/nervhome/a/f;

    add-int/lit8 v3, p1, 0x1e

    aput-object v1, v2, v3

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/a/c;->a(Ljp/co/evangelion/nervhome/a/f;)V

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervhome/a/c;->a(Z)V

    return-void
.end method

.method public final a(ILjp/co/evangelion/nervhome/selector/a/a;)V
    .registers 11

    const-wide/16 v6, 0x29

    const/4 v5, 0x0

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {p0, p1, v5, v0}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    const v0, 0x3f2e147b    # 0.68f

    :goto_11
    const v1, 0x3fe3d70a    # 1.78f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_3e

    invoke-static {p1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(I)F

    move-result v1

    const v2, 0x3f828f5c    # 1.02f

    add-float/2addr v2, v0

    const v3, 0x3e19999a    # 0.15f

    invoke-direct {p0, v1, v2, v3}, Ljp/co/evangelion/nervhome/selector/a/d;->a(FFF)V

    invoke-interface {p2, v0}, Ljp/co/evangelion/nervhome/selector/a/a;->a(F)Z

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    sub-long/2addr v1, v3

    cmp-long v3, v1, v6

    if-gez v3, :cond_39

    sub-long v1, v6, v1

    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    :cond_39
    const v1, 0x3e4ccccd    # 0.2f

    add-float/2addr v0, v1

    goto :goto_11

    :cond_3e
    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {p0, p1, v5, v0}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/selector/a/d;->b(I)V

    invoke-interface {p2}, Ljp/co/evangelion/nervhome/selector/a/a;->a()V

    return-void
.end method

.method public final b(ILjp/co/evangelion/nervhome/selector/a/a;)V
    .registers 11

    const-wide/16 v6, 0x29

    const/4 v5, 0x0

    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {p0, p1, v5, v0}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    const v0, 0x3fe3d70a    # 1.78f

    :goto_11
    const v1, 0x3f6147ae    # 0.88f

    cmpl-float v1, v0, v1

    if-lez v1, :cond_3b

    invoke-static {p1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(I)F

    move-result v1

    const v2, 0x3f828f5c    # 1.02f

    add-float/2addr v2, v0

    invoke-direct {p0, v1, v2, v5}, Ljp/co/evangelion/nervhome/selector/a/d;->a(FFF)V

    invoke-interface {p2, v0}, Ljp/co/evangelion/nervhome/selector/a/a;->a(F)Z

    invoke-static {}, Landroid/os/SystemClock;->currentThreadTimeMillis()J

    move-result-wide v1

    iget-wide v3, p0, Ljp/co/evangelion/nervhome/selector/a/d;->i:J

    sub-long/2addr v1, v3

    cmp-long v3, v1, v6

    if-gez v3, :cond_36

    sub-long v1, v6, v1

    invoke-static {v1, v2}, Landroid/os/SystemClock;->sleep(J)V

    :cond_36
    const v1, 0x3e4ccccd    # 0.2f

    sub-float/2addr v0, v1

    goto :goto_11

    :cond_3b
    sget-object v0, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    invoke-virtual {p0, p1, v5, v0}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IFLjp/co/evangelion/nervhome/selector/a/e;)F

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/selector/a/d;->b(I)V

    invoke-interface {p2}, Ljp/co/evangelion/nervhome/selector/a/a;->a()V

    return-void
.end method
