.class public final Ljp/co/evangelion/nervhome/k;
.super Ljava/lang/Object;


# instance fields
.field private a:I

.field private b:I

.field private c:I

.field private d:I

.field private e:I

.field private f:I

.field private g:I

.field private h:I

.field private i:I

.field private j:I

.field private k:I

.field private l:J

.field private m:I

.field private n:F

.field private o:F

.field private p:F

.field private q:F

.field private r:F

.field private s:Z

.field private t:Landroid/view/animation/Interpolator;

.field private u:F

.field private v:F

.field private w:F

.field private final x:F

.field private y:Ljp/co/evangelion/nervhome/l;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->u:F

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->v:F

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    iput-object p2, p0, Ljp/co/evangelion/nervhome/k;->t:Landroid/view/animation/Interpolator;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x43200000    # 160.0f

    mul-float/2addr v0, v1

    const v1, 0x43c10b3d

    mul-float/2addr v0, v1

    invoke-static {}, Landroid/view/ViewConfiguration;->getScrollFriction()F

    move-result v1

    mul-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->x:F

    return-void
.end method

.method private a(F)F
    .registers 6

    const/high16 v3, 0x3f800000    # 1.0f

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->q:F

    mul-float/2addr v0, p1

    cmpg-float v1, v0, v3

    if-gez v1, :cond_17

    neg-float v1, v0

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->exp(D)D

    move-result-wide v1

    double-to-float v1, v1

    sub-float v1, v3, v1

    sub-float/2addr v0, v1

    :goto_13
    iget v1, p0, Ljp/co/evangelion/nervhome/k;->r:F

    mul-float/2addr v0, v1

    return v0

    :cond_17
    sub-float v0, v3, v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->exp(D)D

    move-result-wide v0

    double-to-float v0, v0

    sub-float v0, v3, v0

    const v1, 0x3ebc5ab2

    const v2, 0x3f21d2a7

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    goto :goto_13
.end method

.method private f()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/k;->y:Ljp/co/evangelion/nervhome/l;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/k;->y:Ljp/co/evangelion/nervhome/l;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/l;->a()V

    :cond_9
    return-void
.end method


# virtual methods
.method public final a(III)V
    .registers 8

    const/4 v3, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    iput v3, p0, Ljp/co/evangelion/nervhome/k;->a:I

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    iput p3, p0, Ljp/co/evangelion/nervhome/k;->m:I

    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/k;->l:J

    iput p1, p0, Ljp/co/evangelion/nervhome/k;->b:I

    iput v3, p0, Ljp/co/evangelion/nervhome/k;->c:I

    add-int v0, p1, p2

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->d:I

    iput v3, p0, Ljp/co/evangelion/nervhome/k;->e:I

    int-to-float v0, p2

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->o:F

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->p:F

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->m:I

    int-to-float v0, v0

    div-float v0, v2, v0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->n:F

    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->q:F

    iput v2, p0, Ljp/co/evangelion/nervhome/k;->r:F

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/k;->a(F)F

    move-result v0

    div-float v0, v2, v0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->r:F

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/l;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/k;->y:Ljp/co/evangelion/nervhome/l;

    return-void
.end method

.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->j:I

    return v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    return v0
.end method

.method public final d()Z
    .registers 7

    const/4 v1, 0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    :goto_6
    return v0

    :cond_7
    invoke-static {}, Landroid/view/animation/AnimationUtils;->currentAnimationTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Ljp/co/evangelion/nervhome/k;->l:J

    sub-long/2addr v2, v4

    long-to-int v0, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->m:I

    if-ge v0, v2, :cond_ba

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->a:I

    packed-switch v2, :pswitch_data_ca

    :cond_18
    :goto_18
    move v0, v1

    goto :goto_6

    :pswitch_1a
    int-to-float v0, v0

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->n:F

    mul-float/2addr v0, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/k;->t:Landroid/view/animation/Interpolator;

    if-nez v2, :cond_50

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/k;->a(F)F

    move-result v0

    :goto_26
    iget v2, p0, Ljp/co/evangelion/nervhome/k;->b:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->o:F

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->c:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->p:F

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->d:I

    if-ne v0, v2, :cond_18

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->e:I

    if-ne v0, v2, :cond_18

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/k;->f()V

    goto :goto_18

    :cond_50
    iget-object v2, p0, Ljp/co/evangelion/nervhome/k;->t:Landroid/view/animation/Interpolator;

    invoke-interface {v2, v0}, Landroid/view/animation/Interpolator;->getInterpolation(F)F

    move-result v0

    goto :goto_26

    :pswitch_57
    int-to-float v0, v0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->w:F

    mul-float/2addr v2, v0

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->x:F

    mul-float/2addr v3, v0

    mul-float/2addr v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    sub-float v0, v2, v0

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->b:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->u:F

    mul-float/2addr v3, v0

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->g:I

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->f:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->c:I

    iget v3, p0, Ljp/co/evangelion/nervhome/k;->v:F

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, v2

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->i:I

    invoke-static {v0, v2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->h:I

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->d:I

    if-ne v0, v2, :cond_18

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iget v2, p0, Ljp/co/evangelion/nervhome/k;->e:I

    if-ne v0, v2, :cond_18

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/k;->f()V

    goto/16 :goto_18

    :cond_ba
    iget v0, p0, Ljp/co/evangelion/nervhome/k;->d:I

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->e:I

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/k;->f()V

    goto/16 :goto_18

    nop

    :pswitch_data_ca
    .packed-switch 0x0
        :pswitch_1a
        :pswitch_57
    .end packed-switch
.end method

.method public final e()V
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->d:I

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->j:I

    iget v0, p0, Ljp/co/evangelion/nervhome/k;->e:I

    iput v0, p0, Ljp/co/evangelion/nervhome/k;->k:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/k;->s:Z

    return-void
.end method
