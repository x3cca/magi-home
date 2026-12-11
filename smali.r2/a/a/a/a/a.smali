.class public final La/a/a/a/a;
.super Ljava/lang/Object;


# static fields
.field private static A:Ljava/lang/reflect/Method;

.field private static B:Ljava/lang/reflect/Method;

.field private static C:Ljava/lang/reflect/Method;

.field private static D:Ljava/lang/reflect/Method;

.field private static E:I

.field private static F:I

.field private static final G:[F

.field private static final H:[F

.field private static final I:[F

.field private static final J:[I

.field public static final b:Z

.field private static w:Ljava/lang/reflect/Method;

.field private static x:Ljava/lang/reflect/Method;

.field private static y:Ljava/lang/reflect/Method;

.field private static z:Ljava/lang/reflect/Method;


# instance fields
.field a:La/a/a/a/b;

.field private c:La/a/a/a/c;

.field private d:La/a/a/a/c;

.field private e:F

.field private f:F

.field private g:F

.field private h:F

.field private i:F

.field private j:F

.field private k:Z

.field private l:Ljava/lang/Object;

.field private m:La/a/a/a/d;

.field private n:J

.field private o:J

.field private p:F

.field private q:F

.field private r:F

.field private s:F

.field private t:F

.field private u:F

.field private v:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/16 v7, 0xa

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x6

    sput v2, La/a/a/a/a;->E:I

    const/16 v2, 0x8

    sput v2, La/a/a/a/a;->F:I

    :try_start_b
    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getPointerCount"

    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/Class;

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->w:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "findPointerIndex"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->x:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getPressure"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->y:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getHistoricalX"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->z:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getHistoricalY"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->A:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getHistoricalPressure"

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    const/4 v5, 0x1

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->B:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getX"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->C:Ljava/lang/reflect/Method;

    const-class v2, Landroid/view/MotionEvent;

    const-string v3, "getY"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Class;

    const/4 v5, 0x0

    sget-object v6, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v6, v4, v5

    invoke-virtual {v2, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v2

    sput-object v2, La/a/a/a/a;->D:Ljava/lang/reflect/Method;
    :try_end_a5
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_a5} :catch_d8

    :goto_a5
    sput-boolean v0, La/a/a/a/a;->b:Z

    if-eqz v0, :cond_c7

    :try_start_a9
    const-class v0, Landroid/view/MotionEvent;

    const-string v1, "ACTION_POINTER_UP"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sput v0, La/a/a/a/a;->E:I

    const-class v0, Landroid/view/MotionEvent;

    const-string v1, "ACTION_POINTER_INDEX_SHIFT"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    move-result v0

    sput v0, La/a/a/a/a;->F:I
    :try_end_c7
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_c7} :catch_e2

    :cond_c7
    :goto_c7
    new-array v0, v7, [F

    sput-object v0, La/a/a/a/a;->G:[F

    new-array v0, v7, [F

    sput-object v0, La/a/a/a/a;->H:[F

    new-array v0, v7, [F

    sput-object v0, La/a/a/a/a;->I:[F

    new-array v0, v7, [I

    sput-object v0, La/a/a/a/a;->J:[I

    return-void

    :catch_d8
    move-exception v0

    const-string v2, "MultiTouchController"

    const-string v3, "static initializer failed"

    invoke-static {v2, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v0, v1

    goto :goto_a5

    :catch_e2
    move-exception v0

    goto :goto_c7
.end method

.method public constructor <init>(La/a/a/a/b;)V
    .registers 4

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    new-instance v0, La/a/a/a/d;

    invoke-direct {v0}, La/a/a/a/d;-><init>()V

    iput-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    iput v1, p0, La/a/a/a/a;->v:I

    new-instance v0, La/a/a/a/c;

    invoke-direct {v0}, La/a/a/a/c;-><init>()V

    iput-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    new-instance v0, La/a/a/a/c;

    invoke-direct {v0}, La/a/a/a/c;-><init>()V

    iput-object v0, p0, La/a/a/a/a;->d:La/a/a/a/c;

    iput-boolean v1, p0, La/a/a/a/a;->k:Z

    iput-object p1, p0, La/a/a/a/a;->a:La/a/a/a/b;

    return-void
.end method

.method private a()V
    .registers 5

    const/high16 v3, 0x41f00000    # 30.0f

    const/4 v1, 0x0

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->f()F

    move-result v0

    iput v0, p0, La/a/a/a/a;->e:F

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->g()F

    move-result v0

    iput v0, p0, La/a/a/a/a;->f:F

    const v2, 0x41aa6666    # 21.3f

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->a(La/a/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_4e

    move v0, v1

    :goto_1f
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, La/a/a/a/a;->g:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->b(La/a/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_55

    move v0, v1

    :goto_2e
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, La/a/a/a/a;->h:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->b(La/a/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_5c

    move v0, v1

    :goto_3d
    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, La/a/a/a/a;->i:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->c(La/a/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_63

    :goto_4b
    iput v1, p0, La/a/a/a/a;->j:F

    return-void

    :cond_4e
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->d()F

    move-result v0

    goto :goto_1f

    :cond_55
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->b()F

    move-result v0

    goto :goto_2e

    :cond_5c
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->c()F

    move-result v0

    goto :goto_3d

    :cond_63
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->e()F

    move-result v1

    goto :goto_4b
.end method

.method private b()V
    .registers 4

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v0, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    if-nez v0, :cond_7

    :goto_6
    return-void

    :cond_7
    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    iget-object v2, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v2, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-interface {v0, v2}, La/a/a/a/b;->a(La/a/a/a/d;)V

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->a(La/a/a/a/d;)Z

    move-result v0

    if-nez v0, :cond_63

    move v0, v1

    :goto_19
    div-float v0, v1, v0

    invoke-direct {p0}, La/a/a/a/a;->a()V

    iget v1, p0, La/a/a/a/a;->e:F

    iget-object v2, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v2}, La/a/a/a/d;->e(La/a/a/a/d;)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float/2addr v1, v0

    iput v1, p0, La/a/a/a/a;->p:F

    iget v1, p0, La/a/a/a/a;->f:F

    iget-object v2, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v2}, La/a/a/a/d;->f(La/a/a/a/d;)F

    move-result v2

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iput v0, p0, La/a/a/a/a;->q:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->d(La/a/a/a/d;)F

    move-result v0

    iget v1, p0, La/a/a/a/a;->g:F

    div-float/2addr v0, v1

    iput v0, p0, La/a/a/a/a;->r:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->g(La/a/a/a/d;)F

    move-result v0

    iget v1, p0, La/a/a/a/a;->h:F

    div-float/2addr v0, v1

    iput v0, p0, La/a/a/a/a;->t:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->h(La/a/a/a/d;)F

    move-result v0

    iget v1, p0, La/a/a/a/a;->i:F

    div-float/2addr v0, v1

    iput v0, p0, La/a/a/a/a;->u:F

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->i(La/a/a/a/d;)F

    move-result v0

    iget v1, p0, La/a/a/a/a;->j:F

    sub-float/2addr v0, v1

    iput v0, p0, La/a/a/a/a;->s:F

    goto :goto_6

    :cond_63
    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->d(La/a/a/a/d;)F

    move-result v0

    const/4 v2, 0x0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_70

    move v0, v1

    goto :goto_19

    :cond_70
    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->d(La/a/a/a/d;)F

    move-result v0

    goto :goto_19
.end method

.method private c()V
    .registers 8

    const/high16 v0, 0x3f800000    # 1.0f

    iget-object v1, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    if-nez v1, :cond_7

    :goto_6
    return-void

    :cond_7
    iget-object v1, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v1}, La/a/a/a/d;->a(La/a/a/a/d;)Z

    move-result v1

    if-nez v1, :cond_46

    :cond_f
    :goto_f
    invoke-direct {p0}, La/a/a/a/a;->a()V

    iget v1, p0, La/a/a/a/a;->e:F

    iget v2, p0, La/a/a/a/a;->p:F

    mul-float/2addr v2, v0

    sub-float/2addr v1, v2

    iget v2, p0, La/a/a/a/a;->f:F

    iget v3, p0, La/a/a/a/a;->q:F

    mul-float/2addr v0, v3

    sub-float/2addr v2, v0

    iget v0, p0, La/a/a/a/a;->r:F

    iget v3, p0, La/a/a/a/a;->g:F

    mul-float/2addr v3, v0

    iget v0, p0, La/a/a/a/a;->t:F

    iget v4, p0, La/a/a/a/a;->h:F

    mul-float/2addr v4, v0

    iget v0, p0, La/a/a/a/a;->u:F

    iget v5, p0, La/a/a/a/a;->i:F

    mul-float/2addr v5, v0

    iget v0, p0, La/a/a/a/a;->s:F

    iget v6, p0, La/a/a/a/a;->j:F

    add-float/2addr v6, v0

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-virtual/range {v0 .. v6}, La/a/a/a/d;->a(FFFFFF)V

    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    iget-object v1, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v1, p0, La/a/a/a/a;->m:La/a/a/a/d;

    iget-object v2, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-interface {v0, v1}, La/a/a/a/b;->b(La/a/a/a/d;)Z

    const/4 v0, 0x0

    iput v0, p0, La/a/a/a/a;->v:I

    goto :goto_6

    :cond_46
    iget-object v1, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v1}, La/a/a/a/d;->d(La/a/a/a/d;)F

    move-result v1

    const/4 v2, 0x0

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_f

    iget-object v0, p0, La/a/a/a/a;->m:La/a/a/a/d;

    invoke-static {v0}, La/a/a/a/d;->d(La/a/a/a/d;)F

    move-result v0

    goto :goto_f
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)Z
    .registers 16

    :try_start_0
    sget-boolean v0, La/a/a/a/a;->b:Z

    if-eqz v0, :cond_20

    sget-object v0, La/a/a/a/a;->w:Ljava/lang/reflect/Method;

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, p1, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_13
    iget v0, p0, La/a/a/a/a;->v:I

    if-nez v0, :cond_22

    iget-boolean v0, p0, La/a/a/a/a;->k:Z

    if-nez v0, :cond_22

    const/4 v0, 0x1

    if-ne v1, v0, :cond_22

    const/4 v0, 0x0

    :goto_1f
    return v0

    :cond_20
    const/4 v1, 0x1

    goto :goto_13

    :cond_22
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v10

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getHistorySize()I

    move-result v0

    div-int v12, v0, v1

    const/4 v0, 0x0

    move v11, v0

    :goto_2e
    if-gt v11, v12, :cond_2cf

    if-ge v11, v12, :cond_86

    const/4 v0, 0x1

    move v8, v0

    :goto_34
    sget-boolean v0, La/a/a/a/a;->b:Z

    if-eqz v0, :cond_3b

    const/4 v0, 0x1

    if-ne v1, v0, :cond_98

    :cond_3b
    sget-object v2, La/a/a/a/a;->G:[F

    const/4 v3, 0x0

    if-eqz v8, :cond_89

    invoke-virtual {p1, v11}, Landroid/view/MotionEvent;->getHistoricalX(I)F

    move-result v0

    :goto_44
    aput v0, v2, v3

    sget-object v2, La/a/a/a/a;->H:[F

    const/4 v3, 0x0

    if-eqz v8, :cond_8e

    invoke-virtual {p1, v11}, Landroid/view/MotionEvent;->getHistoricalY(I)F

    move-result v0

    :goto_4f
    aput v0, v2, v3

    sget-object v2, La/a/a/a/a;->I:[F

    const/4 v3, 0x0

    if-eqz v8, :cond_93

    invoke-virtual {p1, v11}, Landroid/view/MotionEvent;->getHistoricalPressure(I)F

    move-result v0

    :goto_5a
    aput v0, v2, v3

    :cond_5c
    sget-object v2, La/a/a/a/a;->G:[F

    sget-object v3, La/a/a/a/a;->H:[F

    sget-object v4, La/a/a/a/a;->I:[F

    sget-object v5, La/a/a/a/a;->J:[I

    if-eqz v8, :cond_15d

    const/4 v6, 0x2

    :goto_67
    if-eqz v8, :cond_160

    const/4 v7, 0x1

    :goto_6a
    if-eqz v8, :cond_177

    invoke-virtual {p1, v11}, Landroid/view/MotionEvent;->getHistoricalEventTime(I)J

    move-result-wide v8

    :goto_70
    iget-object v0, p0, La/a/a/a/a;->d:La/a/a/a/c;

    iget-object v13, p0, La/a/a/a/a;->c:La/a/a/a/c;

    iput-object v13, p0, La/a/a/a/a;->d:La/a/a/a/c;

    iput-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-static/range {v0 .. v9}, La/a/a/a/c;->a(La/a/a/a/c;I[F[F[F[IIZJ)V

    iget v0, p0, La/a/a/a/a;->v:I

    packed-switch v0, :pswitch_data_2d2

    :cond_82
    :goto_82
    add-int/lit8 v0, v11, 0x1

    move v11, v0

    goto :goto_2e

    :cond_86
    const/4 v0, 0x0

    move v8, v0

    goto :goto_34

    :cond_89
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    goto :goto_44

    :cond_8e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    goto :goto_4f

    :cond_93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPressure()F

    move-result v0

    goto :goto_5a

    :cond_98
    const/16 v0, 0xa

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/4 v0, 0x0

    move v2, v0

    :goto_a0
    if-ge v2, v3, :cond_5c

    sget-object v0, La/a/a/a/a;->x:Ljava/lang/reflect/Method;

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, p1, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v4

    sget-object v0, La/a/a/a/a;->J:[I

    aput v4, v0, v2

    sget-object v5, La/a/a/a/a;->G:[F

    if-eqz v8, :cond_12a

    sget-object v0, La/a/a/a/a;->z:Ljava/lang/reflect/Method;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    const/4 v7, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_d7
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    aput v0, v5, v2

    sget-object v5, La/a/a/a/a;->H:[F

    if-eqz v8, :cond_13b

    sget-object v0, La/a/a/a/a;->A:Ljava/lang/reflect/Method;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    const/4 v7, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_fa
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    aput v0, v5, v2

    sget-object v5, La/a/a/a/a;->I:[F

    if-eqz v8, :cond_14c

    sget-object v0, La/a/a/a/a;->B:Ljava/lang/reflect/Method;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v7

    const/4 v4, 0x1

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    aput-object v7, v6, v4

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_11d
    check-cast v0, Ljava/lang/Float;

    invoke-virtual {v0}, Ljava/lang/Float;->floatValue()F

    move-result v0

    aput v0, v5, v2

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto/16 :goto_a0

    :cond_12a
    sget-object v0, La/a/a/a/a;->C:Ljava/lang/reflect/Method;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_d7

    :cond_13b
    sget-object v0, La/a/a/a/a;->D:Ljava/lang/reflect/Method;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    aput-object v9, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_fa

    :cond_14c
    sget-object v0, La/a/a/a/a;->y:Ljava/lang/reflect/Method;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v6, v7

    invoke-virtual {v0, p1, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_11d

    :cond_15d
    move v6, v10

    goto/16 :goto_67

    :cond_160
    const/4 v0, 0x1

    if-eq v10, v0, :cond_174

    const/4 v0, 0x1

    sget v7, La/a/a/a/a;->F:I

    shl-int/2addr v0, v7

    add-int/lit8 v0, v0, -0x1

    and-int/2addr v0, v10

    sget v7, La/a/a/a/a;->E:I

    if-eq v0, v7, :cond_174

    const/4 v0, 0x3

    if-eq v10, v0, :cond_174

    const/4 v7, 0x1

    goto/16 :goto_6a

    :cond_174
    const/4 v7, 0x0

    goto/16 :goto_6a

    :cond_177
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getEventTime()J

    move-result-wide v8

    goto/16 :goto_70

    :pswitch_17d
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->h()Z

    move-result v0

    if-eqz v0, :cond_82

    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    iget-object v2, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-interface {v0}, La/a/a/a/b;->t()Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v0, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    if-eqz v0, :cond_82

    const/4 v0, 0x1

    iput v0, p0, La/a/a/a/a;->v:I

    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    iget-object v2, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v2, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-interface {v0}, La/a/a/a/b;->u()V

    invoke-direct {p0}, La/a/a/a/a;->b()V

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->i()J

    move-result-wide v2

    iput-wide v2, p0, La/a/a/a/a;->o:J

    iput-wide v2, p0, La/a/a/a/a;->n:J
    :try_end_1ac
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1ac} :catch_1ae

    goto/16 :goto_82

    :catch_1ae
    move-exception v0

    const-string v1, "MultiTouchController"

    const-string v2, "onTouchEvent() failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    goto/16 :goto_1f

    :pswitch_1b9
    :try_start_1b9
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->h()Z

    move-result v0

    if-nez v0, :cond_1d0

    const/4 v0, 0x0

    iput v0, p0, La/a/a/a/a;->v:I

    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    const/4 v2, 0x0

    iput-object v2, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v2, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-interface {v0}, La/a/a/a/b;->u()V

    goto/16 :goto_82

    :cond_1d0
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->a()Z

    move-result v0

    if-eqz v0, :cond_1ef

    const/4 v0, 0x2

    iput v0, p0, La/a/a/a/a;->v:I

    invoke-direct {p0}, La/a/a/a/a;->b()V

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->i()J

    move-result-wide v2

    iput-wide v2, p0, La/a/a/a/a;->n:J

    iget-wide v2, p0, La/a/a/a/a;->n:J

    const-wide/16 v4, 0x14

    add-long/2addr v2, v4

    iput-wide v2, p0, La/a/a/a/a;->o:J

    goto/16 :goto_82

    :cond_1ef
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->i()J

    move-result-wide v2

    iget-wide v4, p0, La/a/a/a/a;->o:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_200

    invoke-direct {p0}, La/a/a/a/a;->b()V

    goto/16 :goto_82

    :cond_200
    invoke-direct {p0}, La/a/a/a/a;->c()V

    goto/16 :goto_82

    :pswitch_205
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->a()Z

    move-result v0

    if-eqz v0, :cond_215

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->h()Z

    move-result v0

    if-nez v0, :cond_243

    :cond_215
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->h()Z

    move-result v0

    if-nez v0, :cond_22c

    const/4 v0, 0x0

    iput v0, p0, La/a/a/a/a;->v:I

    iget-object v0, p0, La/a/a/a/a;->a:La/a/a/a/b;

    const/4 v2, 0x0

    iput-object v2, p0, La/a/a/a/a;->l:Ljava/lang/Object;

    iget-object v2, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-interface {v0}, La/a/a/a/b;->u()V

    goto/16 :goto_82

    :cond_22c
    const/4 v0, 0x1

    iput v0, p0, La/a/a/a/a;->v:I

    invoke-direct {p0}, La/a/a/a/a;->b()V

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->i()J

    move-result-wide v2

    iput-wide v2, p0, La/a/a/a/a;->n:J

    iget-wide v2, p0, La/a/a/a/a;->n:J

    const-wide/16 v4, 0x14

    add-long/2addr v2, v4

    iput-wide v2, p0, La/a/a/a/a;->o:J

    goto/16 :goto_82

    :cond_243
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->f()F

    move-result v0

    iget-object v2, p0, La/a/a/a/a;->d:La/a/a/a/c;

    invoke-virtual {v2}, La/a/a/a/c;->f()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41f00000    # 30.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2a5

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->g()F

    move-result v0

    iget-object v2, p0, La/a/a/a/a;->d:La/a/a/a/c;

    invoke-virtual {v2}, La/a/a/a/c;->g()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41f00000    # 30.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2a5

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->b()F

    move-result v0

    iget-object v2, p0, La/a/a/a/a;->d:La/a/a/a/c;

    invoke-virtual {v2}, La/a/a/a/c;->b()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    const/high16 v2, 0x42200000    # 40.0f

    cmpl-float v0, v0, v2

    if-gtz v0, :cond_2a5

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->c()F

    move-result v0

    iget-object v2, p0, La/a/a/a/a;->d:La/a/a/a/c;

    invoke-virtual {v2}, La/a/a/a/c;->c()F

    move-result v2

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v0, v2

    const/high16 v2, 0x42200000    # 40.0f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2b9

    :cond_2a5
    invoke-direct {p0}, La/a/a/a/a;->b()V

    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-virtual {v0}, La/a/a/a/c;->i()J

    move-result-wide v2

    iput-wide v2, p0, La/a/a/a/a;->n:J

    iget-wide v2, p0, La/a/a/a/a;->n:J

    const-wide/16 v4, 0x14

    add-long/2addr v2, v4

    iput-wide v2, p0, La/a/a/a/a;->o:J

    goto/16 :goto_82

    :cond_2b9
    iget-object v0, p0, La/a/a/a/a;->c:La/a/a/a/c;

    invoke-static {v0}, La/a/a/a/c;->a(La/a/a/a/c;)J

    move-result-wide v2

    iget-wide v4, p0, La/a/a/a/a;->o:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_2ca

    invoke-direct {p0}, La/a/a/a/a;->b()V

    goto/16 :goto_82

    :cond_2ca
    invoke-direct {p0}, La/a/a/a/a;->c()V
    :try_end_2cd
    .catch Ljava/lang/Exception; {:try_start_1b9 .. :try_end_2cd} :catch_1ae

    goto/16 :goto_82

    :cond_2cf
    const/4 v0, 0x1

    goto/16 :goto_1f

    :pswitch_data_2d2
    .packed-switch 0x0
        :pswitch_17d
        :pswitch_1b9
        :pswitch_205
    .end packed-switch
.end method
