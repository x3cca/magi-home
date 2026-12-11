.class public final La/a/a/a/c;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private b:[F

.field private c:[F

.field private d:[F

.field private e:[I

.field private f:F

.field private g:F

.field private h:F

.field private i:F

.field private j:F

.field private k:F

.field private l:F

.field private m:F

.field private n:Z

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:Z

.field private s:I

.field private t:J


# direct methods
.method public constructor <init>()V
    .registers 3

    const/16 v1, 0xa

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, v1, [F

    iput-object v0, p0, La/a/a/a/c;->b:[F

    new-array v0, v1, [F

    iput-object v0, p0, La/a/a/a/c;->c:[F

    new-array v0, v1, [F

    iput-object v0, p0, La/a/a/a/c;->d:[F

    new-array v0, v1, [I

    iput-object v0, p0, La/a/a/a/c;->e:[I

    return-void
.end method

.method static synthetic a(La/a/a/a/c;)J
    .registers 3

    iget-wide v0, p0, La/a/a/a/c;->t:J

    return-wide v0
.end method

.method static synthetic a(La/a/a/a/c;I[F[F[F[IIZJ)V
    .registers 16

    const/high16 v5, 0x3f000000    # 0.5f

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput-wide p8, p0, La/a/a/a/c;->t:J

    iput p6, p0, La/a/a/a/c;->s:I

    iput p1, p0, La/a/a/a/c;->a:I

    move v0, v2

    :goto_b
    if-ge v0, p1, :cond_28

    iget-object v3, p0, La/a/a/a/c;->b:[F

    aget v4, p2, v0

    aput v4, v3, v0

    iget-object v3, p0, La/a/a/a/c;->c:[F

    aget v4, p3, v0

    aput v4, v3, v0

    iget-object v3, p0, La/a/a/a/c;->d:[F

    aget v4, p4, v0

    aput v4, v3, v0

    iget-object v3, p0, La/a/a/a/c;->e:[I

    aget v4, p5, v0

    aput v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_28
    iput-boolean p7, p0, La/a/a/a/c;->n:Z

    const/4 v0, 0x2

    if-lt p1, v0, :cond_69

    move v0, v1

    :goto_2e
    iput-boolean v0, p0, La/a/a/a/c;->o:Z

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-eqz v0, :cond_6b

    aget v0, p2, v2

    aget v3, p2, v1

    add-float/2addr v0, v3

    mul-float/2addr v0, v5

    iput v0, p0, La/a/a/a/c;->f:F

    aget v0, p3, v2

    aget v3, p3, v1

    add-float/2addr v0, v3

    mul-float/2addr v0, v5

    iput v0, p0, La/a/a/a/c;->g:F

    aget v0, p4, v2

    aget v3, p4, v1

    add-float/2addr v0, v3

    mul-float/2addr v0, v5

    iput v0, p0, La/a/a/a/c;->h:F

    aget v0, p2, v1

    aget v3, p2, v2

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iput v0, p0, La/a/a/a/c;->i:F

    aget v0, p3, v1

    aget v1, p3, v2

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iput v0, p0, La/a/a/a/c;->j:F

    :goto_62
    iput-boolean v2, p0, La/a/a/a/c;->r:Z

    iput-boolean v2, p0, La/a/a/a/c;->q:Z

    iput-boolean v2, p0, La/a/a/a/c;->p:Z

    return-void

    :cond_69
    move v0, v2

    goto :goto_2e

    :cond_6b
    aget v0, p2, v2

    iput v0, p0, La/a/a/a/c;->f:F

    aget v0, p3, v2

    iput v0, p0, La/a/a/a/c;->g:F

    aget v0, p4, v2

    iput v0, p0, La/a/a/a/c;->h:F

    const/4 v0, 0x0

    iput v0, p0, La/a/a/a/c;->j:F

    iput v0, p0, La/a/a/a/c;->i:F

    goto :goto_62
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    return v0
.end method

.method public final b()F
    .registers 2

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-eqz v0, :cond_7

    iget v0, p0, La/a/a/a/c;->i:F

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method public final c()F
    .registers 2

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-eqz v0, :cond_7

    iget v0, p0, La/a/a/a/c;->j:F

    :goto_6
    return v0

    :cond_7
    const/4 v0, 0x0

    goto :goto_6
.end method

.method public final d()F
    .registers 9

    const/4 v6, 0x1

    const/4 v1, 0x0

    iget-boolean v0, p0, La/a/a/a/c;->q:Z

    if-nez v0, :cond_e

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-nez v0, :cond_11

    iput v1, p0, La/a/a/a/c;->k:F

    :cond_c
    :goto_c
    iput-boolean v6, p0, La/a/a/a/c;->q:Z

    :cond_e
    iget v0, p0, La/a/a/a/c;->k:F

    return v0

    :cond_11
    iget-boolean v0, p0, La/a/a/a/c;->p:Z

    if-nez v0, :cond_28

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-eqz v0, :cond_49

    iget v0, p0, La/a/a/a/c;->i:F

    iget v2, p0, La/a/a/a/c;->i:F

    mul-float/2addr v0, v2

    iget v2, p0, La/a/a/a/c;->j:F

    iget v3, p0, La/a/a/a/c;->j:F

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    :goto_24
    iput v0, p0, La/a/a/a/c;->l:F

    iput-boolean v6, p0, La/a/a/a/c;->p:Z

    :cond_28
    iget v0, p0, La/a/a/a/c;->l:F

    cmpl-float v2, v0, v1

    if-nez v2, :cond_4b

    :goto_2e
    iput v1, p0, La/a/a/a/c;->k:F

    iget v0, p0, La/a/a/a/c;->k:F

    iget v1, p0, La/a/a/a/c;->i:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_3c

    iget v0, p0, La/a/a/a/c;->i:F

    iput v0, p0, La/a/a/a/c;->k:F

    :cond_3c
    iget v0, p0, La/a/a/a/c;->k:F

    iget v1, p0, La/a/a/a/c;->j:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_c

    iget v0, p0, La/a/a/a/c;->j:F

    iput v0, p0, La/a/a/a/c;->k:F

    goto :goto_c

    :cond_49
    move v0, v1

    goto :goto_24

    :cond_4b
    const/high16 v1, 0x43800000    # 256.0f

    mul-float/2addr v0, v1

    float-to-int v3, v0

    const/4 v2, 0x0

    const v1, 0x8000

    const/16 v0, 0xf

    move v4, v1

    move v1, v3

    move v7, v2

    move v2, v0

    move v0, v7

    :goto_5a
    shl-int/lit8 v3, v0, 0x1

    add-int v5, v3, v4

    add-int/lit8 v3, v2, -0x1

    shl-int v2, v5, v2

    if-lt v1, v2, :cond_66

    add-int/2addr v0, v4

    sub-int/2addr v1, v2

    :cond_66
    shr-int/lit8 v2, v4, 0x1

    if-gtz v2, :cond_70

    int-to-float v0, v0

    const/high16 v1, 0x41800000    # 16.0f

    div-float v1, v0, v1

    goto :goto_2e

    :cond_70
    move v4, v2

    move v2, v3

    goto :goto_5a
.end method

.method public final e()F
    .registers 7

    const/4 v5, 0x0

    const/4 v4, 0x1

    iget-boolean v0, p0, La/a/a/a/c;->r:Z

    if-nez v0, :cond_f

    iget-boolean v0, p0, La/a/a/a/c;->o:Z

    if-nez v0, :cond_12

    const/4 v0, 0x0

    iput v0, p0, La/a/a/a/c;->m:F

    :goto_d
    iput-boolean v4, p0, La/a/a/a/c;->r:Z

    :cond_f
    iget v0, p0, La/a/a/a/c;->m:F

    return v0

    :cond_12
    iget-object v0, p0, La/a/a/a/c;->c:[F

    aget v0, v0, v4

    iget-object v1, p0, La/a/a/a/c;->c:[F

    aget v1, v1, v5

    sub-float/2addr v0, v1

    float-to-double v0, v0

    iget-object v2, p0, La/a/a/a/c;->b:[F

    aget v2, v2, v4

    iget-object v3, p0, La/a/a/a/c;->b:[F

    aget v3, v3, v5

    sub-float/2addr v2, v3

    float-to-double v2, v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v0

    double-to-float v0, v0

    iput v0, p0, La/a/a/a/c;->m:F

    goto :goto_d
.end method

.method public final f()F
    .registers 2

    iget v0, p0, La/a/a/a/c;->f:F

    return v0
.end method

.method public final g()F
    .registers 2

    iget v0, p0, La/a/a/a/c;->g:F

    return v0
.end method

.method public final h()Z
    .registers 2

    iget-boolean v0, p0, La/a/a/a/c;->n:Z

    return v0
.end method

.method public final i()J
    .registers 3

    iget-wide v0, p0, La/a/a/a/c;->t:J

    return-wide v0
.end method
