.class public final La/a/a/a/d;
.super Ljava/lang/Object;


# instance fields
.field private a:F

.field private b:F

.field private c:F

.field private d:F

.field private e:F

.field private f:F

.field private g:Z

.field private h:Z

.field private i:Z


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(La/a/a/a/d;)Z
    .registers 2

    iget-boolean v0, p0, La/a/a/a/d;->g:Z

    return v0
.end method

.method static synthetic b(La/a/a/a/d;)Z
    .registers 2

    iget-boolean v0, p0, La/a/a/a/d;->h:Z

    return v0
.end method

.method static synthetic c(La/a/a/a/d;)Z
    .registers 2

    iget-boolean v0, p0, La/a/a/a/d;->i:Z

    return v0
.end method

.method static synthetic d(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->c:F

    return v0
.end method

.method static synthetic e(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->a:F

    return v0
.end method

.method static synthetic f(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->b:F

    return v0
.end method

.method static synthetic g(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->d:F

    return v0
.end method

.method static synthetic h(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->e:F

    return v0
.end method

.method static synthetic i(La/a/a/a/d;)F
    .registers 2

    iget v0, p0, La/a/a/a/d;->f:F

    return v0
.end method


# virtual methods
.method public final a()V
    .registers 5

    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    iput v1, p0, La/a/a/a/d;->a:F

    iput v1, p0, La/a/a/a/d;->b:F

    const/4 v0, 0x1

    iput-boolean v0, p0, La/a/a/a/d;->g:Z

    iput v2, p0, La/a/a/a/d;->c:F

    iput-boolean v3, p0, La/a/a/a/d;->h:Z

    iput v2, p0, La/a/a/a/d;->d:F

    iput v2, p0, La/a/a/a/d;->e:F

    iput-boolean v3, p0, La/a/a/a/d;->i:Z

    iput v1, p0, La/a/a/a/d;->f:F

    return-void
.end method

.method protected final a(FFFFFF)V
    .registers 10

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    iput p1, p0, La/a/a/a/d;->a:F

    iput p2, p0, La/a/a/a/d;->b:F

    cmpl-float v1, p3, v2

    if-nez v1, :cond_c

    move p3, v0

    :cond_c
    iput p3, p0, La/a/a/a/d;->c:F

    cmpl-float v1, p4, v2

    if-nez v1, :cond_13

    move p4, v0

    :cond_13
    iput p4, p0, La/a/a/a/d;->d:F

    cmpl-float v1, p5, v2

    if-nez v1, :cond_1e

    :goto_19
    iput v0, p0, La/a/a/a/d;->e:F

    iput p6, p0, La/a/a/a/d;->f:F

    return-void

    :cond_1e
    move v0, p5

    goto :goto_19
.end method

.method public final b()F
    .registers 2

    iget-boolean v0, p0, La/a/a/a/d;->g:Z

    if-nez v0, :cond_7

    const/high16 v0, 0x3f800000    # 1.0f

    :goto_6
    return v0

    :cond_7
    iget v0, p0, La/a/a/a/d;->c:F

    goto :goto_6
.end method
