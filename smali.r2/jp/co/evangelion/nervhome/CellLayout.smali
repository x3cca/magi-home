.class public Ljp/co/evangelion/nervhome/CellLayout;
.super Lmobi/intuitit/android/widget/WidgetCellLayout;


# instance fields
.field a:[I

.field b:[[Z

.field private c:Z

.field private final d:I

.field private final e:I

.field private f:I

.field private final g:I

.field private final h:I

.field private i:I

.field private final j:I

.field private final k:I

.field private l:I

.field private m:I

.field private n:I

.field private o:I

.field private final p:Landroid/graphics/Rect;

.field private final q:Ljp/co/evangelion/nervhome/i;

.field private final r:Landroid/graphics/RectF;

.field private s:Z

.field private t:Z

.field private final u:Landroid/app/WallpaperManager;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/CellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 9

    const/4 v4, 0x2

    const/4 v3, 0x0

    const/16 v2, 0xa

    invoke-direct {p0, p1, p2, p3}, Lmobi/intuitit/android/widget/WidgetCellLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->p:Landroid/graphics/Rect;

    new-instance v0, Ljp/co/evangelion/nervhome/i;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/i;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->q:Ljp/co/evangelion/nervhome/i;

    new-array v0, v4, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->a:[I

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->r:Landroid/graphics/RectF;

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->t:Z

    sget-object v0, Ljp/co/evangelion/nervhome/by;->d:[I

    invoke-virtual {p1, p2, v0, p3, v3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->d:I

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->e:I

    invoke-virtual {v0, v4, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    const/4 v1, 0x3

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->g:I

    const/4 v1, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    const/4 v1, 0x5

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->j:I

    iget v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->h:I

    iget v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    iput v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->k:I

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->setAlwaysDrawnWithCacheEnabled(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->u:Landroid/app/WallpaperManager;

    invoke-virtual {p0, v3}, Landroid/view/View;->setWillNotDraw(Z)V

    return-void
.end method

.method private a(II[[ZLandroid/view/View;)V
    .registers 12

    const/4 v0, 0x0

    move v2, v0

    :goto_2
    if-ge v2, p1, :cond_12

    move v1, v0

    :goto_5
    if-ge v1, p2, :cond_e

    aget-object v3, p3, v2

    aput-boolean v0, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_e
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_2

    :cond_12
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    move v3, v0

    :goto_17
    if-ge v3, v4, :cond_52

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    instance-of v1, v0, Ljp/co/evangelion/nervhome/Folder;

    if-nez v1, :cond_4e

    invoke-virtual {v0, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4e

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    :goto_2f
    iget v2, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v5, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    add-int/2addr v2, v5

    if-ge v1, v2, :cond_4e

    if-ge v1, p1, :cond_4e

    iget v2, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    :goto_3a
    iget v5, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iget v6, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    add-int/2addr v5, v6

    if-ge v2, v5, :cond_4b

    if-ge v2, p2, :cond_4b

    aget-object v5, p3, v1

    const/4 v6, 0x1

    aput-boolean v6, v5, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_3a

    :cond_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2f

    :cond_4e
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_17

    :cond_52
    return-void
.end method

.method private static a(Landroid/graphics/Rect;II[[ZLjp/co/evangelion/nervhome/i;)V
    .registers 13

    const/4 v1, 0x0

    move v2, v1

    :goto_2
    if-ge v2, p1, :cond_73

    move v5, v2

    :goto_5
    if-ge v5, p1, :cond_70

    move v4, v1

    :goto_8
    if-ge v4, p2, :cond_6c

    move v3, v4

    :goto_b
    if-ge v3, p2, :cond_69

    move v0, v2

    :goto_e
    if-gt v0, v5, :cond_67

    aget-object v6, p3, v0

    aget-boolean v6, v6, v3

    if-eqz v6, :cond_64

    move v0, v1

    :goto_17
    if-eqz v0, :cond_69

    iput v2, p0, Landroid/graphics/Rect;->left:I

    iput v5, p0, Landroid/graphics/Rect;->right:I

    iput v4, p0, Landroid/graphics/Rect;->top:I

    iput v3, p0, Landroid/graphics/Rect;->bottom:I

    invoke-static {}, Ljp/co/evangelion/nervhome/j;->a()Ljp/co/evangelion/nervhome/j;

    move-result-object v0

    iget v6, p0, Landroid/graphics/Rect;->left:I

    iput v6, v0, Ljp/co/evangelion/nervhome/j;->a:I

    iget v6, p0, Landroid/graphics/Rect;->top:I

    iput v6, v0, Ljp/co/evangelion/nervhome/j;->b:I

    iget v6, p0, Landroid/graphics/Rect;->right:I

    iget v7, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, Ljp/co/evangelion/nervhome/j;->c:I

    iget v6, p0, Landroid/graphics/Rect;->bottom:I

    iget v7, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x1

    iput v6, v0, Ljp/co/evangelion/nervhome/j;->d:I

    iget v6, v0, Ljp/co/evangelion/nervhome/j;->c:I

    iget v7, p4, Ljp/co/evangelion/nervhome/i;->i:I

    if-le v6, v7, :cond_4d

    iget v6, v0, Ljp/co/evangelion/nervhome/j;->c:I

    iput v6, p4, Ljp/co/evangelion/nervhome/i;->i:I

    iget v6, v0, Ljp/co/evangelion/nervhome/j;->d:I

    iput v6, p4, Ljp/co/evangelion/nervhome/i;->j:I

    :cond_4d
    iget v6, v0, Ljp/co/evangelion/nervhome/j;->d:I

    iget v7, p4, Ljp/co/evangelion/nervhome/i;->k:I

    if-le v6, v7, :cond_5b

    iget v6, v0, Ljp/co/evangelion/nervhome/j;->d:I

    iput v6, p4, Ljp/co/evangelion/nervhome/i;->k:I

    iget v6, v0, Ljp/co/evangelion/nervhome/j;->c:I

    iput v6, p4, Ljp/co/evangelion/nervhome/i;->l:I

    :cond_5b
    iget-object v6, p4, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_b

    :cond_64
    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_67
    const/4 v0, 0x1

    goto :goto_17

    :cond_69
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_6c
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_5

    :cond_70
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_73
    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/i;IIII[[Z)V
    .registers 6

    invoke-static/range {p0 .. p5}, Ljp/co/evangelion/nervhome/CellLayout;->b(Ljp/co/evangelion/nervhome/i;IIII[[Z)V

    return-void
.end method

.method static a([I[[Z)Z
    .registers 11

    const/4 v8, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v6, v2

    :goto_4
    if-ge v6, v8, :cond_45

    move v4, v2

    :goto_7
    if-ge v4, v8, :cond_42

    aget-object v0, p1, v6

    aget-boolean v0, v0, v4

    if-nez v0, :cond_30

    move v0, v1

    :goto_10
    move v5, v6

    :goto_11
    add-int/lit8 v3, v6, 0x1

    add-int/lit8 v3, v3, -0x1

    if-ge v5, v3, :cond_38

    if-ge v6, v8, :cond_38

    move v3, v4

    :goto_1a
    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v7, v7, -0x1

    if-ge v3, v7, :cond_34

    if-ge v4, v8, :cond_34

    if-eqz v0, :cond_32

    aget-object v0, p1, v5

    aget-boolean v0, v0, v3

    if-nez v0, :cond_32

    move v0, v1

    :goto_2b
    if-eqz v0, :cond_38

    add-int/lit8 v3, v3, 0x1

    goto :goto_1a

    :cond_30
    move v0, v2

    goto :goto_10

    :cond_32
    move v0, v2

    goto :goto_2b

    :cond_34
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    goto :goto_11

    :cond_38
    if-eqz v0, :cond_3f

    aput v6, p0, v2

    aput v4, p0, v1

    :goto_3e
    return v1

    :cond_3f
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_42
    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_45
    move v1, v2

    goto :goto_3e
.end method

.method private static b(Ljp/co/evangelion/nervhome/i;IIII[[Z)V
    .registers 7

    const/high16 v0, -0x80000000

    iput v0, p0, Ljp/co/evangelion/nervhome/i;->i:I

    iput v0, p0, Ljp/co/evangelion/nervhome/i;->j:I

    iput v0, p0, Ljp/co/evangelion/nervhome/i;->k:I

    iput v0, p0, Ljp/co/evangelion/nervhome/i;->l:I

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/i;->a()V

    :try_start_d
    aget-object v0, p5, p1

    aget-boolean v0, v0, p2
    :try_end_11
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_d .. :try_end_11} :catch_1f

    if-eqz v0, :cond_14

    :goto_13
    return-void

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervhome/i;->m:Landroid/graphics/Rect;

    invoke-virtual {v0, p1, p2, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/i;->m:Landroid/graphics/Rect;

    invoke-static {v0, p3, p4, p5, p0}, Ljp/co/evangelion/nervhome/CellLayout;->a(Landroid/graphics/Rect;II[[ZLjp/co/evangelion/nervhome/i;)V

    goto :goto_13

    :catch_1f
    move-exception v0

    goto :goto_13
.end method

.method private e()Ljp/co/evangelion/nervhome/i;
    .registers 7

    invoke-super {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->s:Z

    if-eqz v1, :cond_28

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/i;->g:Z

    if-eqz v1, :cond_28

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v1, :cond_29

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    :goto_14
    if-eqz v1, :cond_2c

    iget v4, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_18
    iget-object v5, p0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    const/4 v1, 0x0

    invoke-direct {p0, v3, v4, v5, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[[ZLandroid/view/View;)V

    iget v1, v0, Ljp/co/evangelion/nervhome/i;->b:I

    iget v2, v0, Ljp/co/evangelion/nervhome/i;->c:I

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/nervhome/CellLayout;->b(Ljp/co/evangelion/nervhome/i;IIII[[Z)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->s:Z

    :cond_28
    return-object v0

    :cond_29
    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    goto :goto_14

    :cond_2c
    iget v4, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_18
.end method


# virtual methods
.method final a()I
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v0, :cond_7

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    :goto_6
    return v0

    :cond_7
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    goto :goto_6
.end method

.method final a([ZLandroid/view/View;)Ljp/co/evangelion/nervhome/i;
    .registers 11

    const/4 v2, 0x0

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v1, :cond_22

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move v4, v0

    :goto_8
    if-eqz v1, :cond_26

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_c
    iget-object v5, p0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    if-eqz p1, :cond_2d

    move v3, v2

    :goto_11
    if-ge v3, v0, :cond_30

    move v1, v2

    :goto_14
    if-ge v1, v4, :cond_29

    aget-object v6, v5, v1

    mul-int v7, v3, v4

    add-int/2addr v7, v1

    aget-boolean v7, p1, v7

    aput-boolean v7, v6, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_14

    :cond_22
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move v4, v0

    goto :goto_8

    :cond_26
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_c

    :cond_29
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_11

    :cond_2d
    invoke-direct {p0, v4, v0, v5, p2}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[[ZLandroid/view/View;)V

    :cond_30
    invoke-virtual {p0, v5, v4, v0}, Ljp/co/evangelion/nervhome/CellLayout;->a([[ZII)Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    return-object v0
.end method

.method final a([[ZII)Ljp/co/evangelion/nervhome/i;
    .registers 8

    const/4 v3, -0x1

    const/4 v0, 0x0

    const/high16 v2, -0x80000000

    new-instance v1, Ljp/co/evangelion/nervhome/i;

    invoke-direct {v1}, Ljp/co/evangelion/nervhome/i;-><init>()V

    iput v3, v1, Ljp/co/evangelion/nervhome/i;->b:I

    iput v3, v1, Ljp/co/evangelion/nervhome/i;->c:I

    iput v0, v1, Ljp/co/evangelion/nervhome/i;->e:I

    iput v0, v1, Ljp/co/evangelion/nervhome/i;->d:I

    iput v2, v1, Ljp/co/evangelion/nervhome/i;->i:I

    iput v2, v1, Ljp/co/evangelion/nervhome/i;->j:I

    iput v2, v1, Ljp/co/evangelion/nervhome/i;->k:I

    iput v2, v1, Ljp/co/evangelion/nervhome/i;->l:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->q:Ljp/co/evangelion/nervhome/i;

    iget v2, v2, Ljp/co/evangelion/nervhome/i;->f:I

    iput v2, v1, Ljp/co/evangelion/nervhome/i;->f:I

    iget-object v2, v1, Ljp/co/evangelion/nervhome/i;->m:Landroid/graphics/Rect;

    invoke-static {v2, p2, p3, p1, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a(Landroid/graphics/Rect;II[[ZLjp/co/evangelion/nervhome/i;)V

    iget-object v2, v1, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_2d

    const/4 v0, 0x1

    :cond_2d
    iput-boolean v0, v1, Ljp/co/evangelion/nervhome/i;->g:Z

    return-object v1
.end method

.method final a(II[I)V
    .registers 11

    const/4 v6, 0x1

    const/4 v5, 0x0

    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v2, :cond_4c

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    move v1, v0

    :goto_9
    if-eqz v2, :cond_50

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    :goto_d
    sub-int v1, p1, v1

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->d:I

    iget v4, p0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    add-int/2addr v3, v4

    div-int/2addr v1, v3

    aput v1, p3, v5

    sub-int v0, p2, v0

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->e:I

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    add-int/2addr v1, v3

    div-int/2addr v0, v1

    aput v0, p3, v6

    if-eqz v2, :cond_53

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move v1, v0

    :goto_2b
    if-eqz v2, :cond_57

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_2f
    aget v2, p3, v5

    if-gez v2, :cond_35

    aput v5, p3, v5

    :cond_35
    aget v2, p3, v5

    if-lt v2, v1, :cond_3d

    add-int/lit8 v1, v1, -0x1

    aput v1, p3, v5

    :cond_3d
    aget v1, p3, v6

    if-gez v1, :cond_43

    aput v5, p3, v6

    :cond_43
    aget v1, p3, v6

    if-lt v1, v0, :cond_4b

    add-int/lit8 v0, v0, -0x1

    aput v0, p3, v6

    :cond_4b
    return-void

    :cond_4c
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    move v1, v0

    goto :goto_9

    :cond_50
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    goto :goto_d

    :cond_53
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move v1, v0

    goto :goto_2b

    :cond_57
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_2f
.end method

.method final a(Landroid/view/View;)V
    .registers 4

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->e:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    return-void
.end method

.method final a(Landroid/view/View;[I)V
    .registers 7

    const/4 v3, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_23

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    if-eqz v0, :cond_23

    aget v1, p2, v2

    iput v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    aget v1, p2, v3

    iput v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iput-boolean v2, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->e:Z

    iput-boolean v3, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->i:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    invoke-virtual {p1}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_23
    return-void
.end method

.method public final a(II)[I
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0d0009

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    int-to-float v1, p1

    div-float/2addr v1, v0

    invoke-static {v1}, Landroid/util/FloatMath;->ceil(F)F

    move-result v1

    float-to-int v1, v1

    int-to-float v2, p2

    div-float v0, v2, v0

    invoke-static {v0}, Landroid/util/FloatMath;->ceil(F)F

    move-result v0

    float-to-int v0, v0

    const/4 v2, 0x2

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v1, v2, v3

    const/4 v1, 0x1

    aput v0, v2, v1

    return-object v2
.end method

.method final a(IIIILjp/co/evangelion/nervhome/i;[I)[I
    .registers 20

    if-eqz p6, :cond_12

    :goto_2
    iget-object v7, p0, Ljp/co/evangelion/nervhome/CellLayout;->a:[I

    const-wide v4, 0x7fefffffffffffffL    # Double.MAX_VALUE

    move-object/from16 v0, p5

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/i;->g:Z

    if-nez v1, :cond_18

    const/16 p6, 0x0

    :cond_11
    :goto_11
    return-object p6

    :cond_12
    const/4 v1, 0x2

    new-array v0, v1, [I

    move-object/from16 p6, v0

    goto :goto_2

    :cond_18
    move-object/from16 v0, p5

    iget-object v1, v0, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v1, 0x0

    move v6, v1

    :goto_22
    if-ge v6, v8, :cond_70

    move-object/from16 v0, p5

    iget-object v1, v0, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/j;

    iget v2, v1, Ljp/co/evangelion/nervhome/j;->c:I

    move/from16 v0, p3

    if-ne v2, v0, :cond_7c

    iget v2, v1, Ljp/co/evangelion/nervhome/j;->d:I

    move/from16 v0, p4

    if-ne v2, v0, :cond_7c

    iget v2, v1, Ljp/co/evangelion/nervhome/j;->a:I

    iget v3, v1, Ljp/co/evangelion/nervhome/j;->b:I

    invoke-virtual {p0, v2, v3, v7}, Ljp/co/evangelion/nervhome/CellLayout;->b(II[I)V

    const/4 v2, 0x0

    aget v2, v7, v2

    sub-int/2addr v2, p1

    int-to-double v2, v2

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    const/4 v9, 0x1

    aget v9, v7, v9

    sub-int/2addr v9, p2

    int-to-double v9, v9

    const-wide/high16 v11, 0x4000000000000000L    # 2.0

    invoke-static {v9, v10, v11, v12}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v9

    add-double/2addr v2, v9

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    cmpg-double v9, v2, v4

    if-gtz v9, :cond_7c

    const/4 v4, 0x0

    iget v5, v1, Ljp/co/evangelion/nervhome/j;->a:I

    aput v5, p6, v4

    const/4 v4, 0x1

    iget v1, v1, Ljp/co/evangelion/nervhome/j;->b:I

    aput v1, p6, v4

    move-wide v1, v2

    :goto_6b
    add-int/lit8 v3, v6, 0x1

    move v6, v3

    move-wide v4, v1

    goto :goto_22

    :cond_70
    const-wide v1, 0x7fefffffffffffffL    # Double.MAX_VALUE

    cmpg-double v1, v4, v1

    if-ltz v1, :cond_11

    const/16 p6, 0x0

    goto :goto_11

    :cond_7c
    move-wide v1, v4

    goto :goto_6b
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 6

    move-object v0, p3

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->h:Z

    :try_start_6
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_9} :catch_a

    :goto_9
    return-void

    :catch_a
    move-exception v0

    goto :goto_9
.end method

.method final b()I
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v0, :cond_7

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_6
    return v0

    :cond_7
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_6
.end method

.method final b(II[I)V
    .registers 9

    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v2, :cond_25

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    move v1, v0

    :goto_7
    if-eqz v2, :cond_29

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    :goto_b
    const/4 v2, 0x0

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->d:I

    iget v4, p0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    add-int/2addr v3, v4

    mul-int/2addr v3, p1

    add-int/2addr v1, v3

    aput v1, p3, v2

    const/4 v1, 0x1

    iget v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->e:I

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    add-int/2addr v2, v3

    mul-int/2addr v2, p2

    add-int/2addr v0, v2

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v2

    add-int/2addr v0, v2

    aput v0, p3, v1

    return-void

    :cond_25
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    move v1, v0

    goto :goto_7

    :cond_29
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    goto :goto_b
.end method

.method final b(Landroid/view/View;)V
    .registers 4

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->e:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->r:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    return-void
.end method

.method final c()[Z
    .registers 10

    const/4 v2, 0x0

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v1, :cond_28

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move v4, v0

    :goto_8
    if-eqz v1, :cond_2c

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_c
    iget-object v5, p0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    const/4 v1, 0x0

    invoke-direct {p0, v4, v0, v5, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[[ZLandroid/view/View;)V

    mul-int v1, v4, v0

    new-array v6, v1, [Z

    move v3, v2

    :goto_17
    if-ge v3, v0, :cond_33

    move v1, v2

    :goto_1a
    if-ge v1, v4, :cond_2f

    mul-int v7, v3, v4

    add-int/2addr v7, v1

    aget-object v8, v5, v1

    aget-boolean v8, v8, v3

    aput-boolean v8, v6, v7

    add-int/lit8 v1, v1, 0x1

    goto :goto_1a

    :cond_28
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move v4, v0

    goto :goto_8

    :cond_2c
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_c

    :cond_2f
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_17

    :cond_33
    return-object v6
.end method

.method public cancelLongPress()V
    .registers 4

    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v0, 0x0

    :goto_8
    if-ge v0, v1, :cond_14

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->cancelLongPress()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_14
    return-void
.end method

.method protected checkLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Z
    .registers 3

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    return v0
.end method

.method public final d()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->t:Z

    return v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public generateLayoutParams(Landroid/util/AttributeSet;)Landroid/view/ViewGroup$LayoutParams;
    .registers 4

    new-instance v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1}, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-object v0
.end method

.method protected generateLayoutParams(Landroid/view/ViewGroup$LayoutParams;)Landroid/view/ViewGroup$LayoutParams;
    .registers 3

    new-instance v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    invoke-direct {v0, p1}, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public synthetic getTag()Ljava/lang/Object;
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/CellLayout;->e()Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->q:Ljp/co/evangelion/nervhome/i;

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v0

    iput v0, v1, Ljp/co/evangelion/nervhome/i;->f:I

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    const/4 v3, -0x1

    const/4 v9, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    iget-object v4, p0, Ljp/co/evangelion/nervhome/CellLayout;->q:Ljp/co/evangelion/nervhome/i;

    if-nez v0, :cond_b7

    iget-object v3, p0, Ljp/co/evangelion/nervhome/CellLayout;->p:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v5

    add-int/2addr v5, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v6

    add-int/2addr v6, v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_28
    if-ltz v0, :cond_cb

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-eqz v8, :cond_3a

    invoke-virtual {v7}, Landroid/view/View;->getAnimation()Landroid/view/animation/Animation;

    move-result-object v8

    if-eqz v8, :cond_aa

    :cond_3a
    invoke-virtual {v7, v3}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Rect;->contains(II)Z

    move-result v8

    if-eqz v8, :cond_aa

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iput-object v7, v4, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iput v3, v4, Ljp/co/evangelion/nervhome/i;->b:I

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iput v3, v4, Ljp/co/evangelion/nervhome/i;->c:I

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iput v3, v4, Ljp/co/evangelion/nervhome/i;->d:I

    iget v0, v0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    iput v0, v4, Ljp/co/evangelion/nervhome/i;->e:I

    iput-boolean v1, v4, Ljp/co/evangelion/nervhome/i;->g:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->s:Z

    move v0, v1

    :goto_60
    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->t:Z

    if-nez v0, :cond_a6

    iget-object v7, p0, Ljp/co/evangelion/nervhome/CellLayout;->a:[I

    invoke-virtual {p0, v5, v6, v7}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[I)V

    iget-boolean v5, p0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v5, :cond_ae

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move v3, v0

    :goto_70
    if-eqz v5, :cond_b2

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    :goto_74
    iget-object v5, p0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    invoke-direct {p0, v3, v0, v5, v9}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[[ZLandroid/view/View;)V

    iput-object v9, v4, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    aget v6, v7, v2

    iput v6, v4, Ljp/co/evangelion/nervhome/i;->b:I

    aget v6, v7, v1

    iput v6, v4, Ljp/co/evangelion/nervhome/i;->c:I

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->d:I

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->e:I

    aget v6, v7, v2

    if-ltz v6, :cond_b5

    aget v6, v7, v1

    if-ltz v6, :cond_b5

    aget v6, v7, v2

    if-ge v6, v3, :cond_b5

    aget v3, v7, v1

    if-ge v3, v0, :cond_b5

    aget v0, v7, v2

    aget-object v0, v5, v0

    aget v3, v7, v1

    aget-boolean v0, v0, v3

    if-nez v0, :cond_b5

    move v0, v1

    :goto_a2
    iput-boolean v0, v4, Ljp/co/evangelion/nervhome/i;->g:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/CellLayout;->s:Z

    :cond_a6
    invoke-virtual {p0, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    :cond_a9
    :goto_a9
    return v2

    :cond_aa
    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_28

    :cond_ae
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move v3, v0

    goto :goto_70

    :cond_b2
    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    goto :goto_74

    :cond_b5
    move v0, v2

    goto :goto_a2

    :cond_b7
    if-ne v0, v1, :cond_a9

    iput-object v9, v4, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    iput v3, v4, Ljp/co/evangelion/nervhome/i;->b:I

    iput v3, v4, Ljp/co/evangelion/nervhome/i;->c:I

    iput v2, v4, Ljp/co/evangelion/nervhome/i;->d:I

    iput v2, v4, Ljp/co/evangelion/nervhome/i;->e:I

    iput-boolean v2, v4, Ljp/co/evangelion/nervhome/i;->g:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/CellLayout;->s:Z

    invoke-virtual {p0, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_a9

    :cond_cb
    move v0, v2

    goto :goto_60
.end method

.method protected onLayout(ZIIII)V
    .registers 16

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    const/4 v0, 0x0

    move v7, v0

    :goto_6
    if-ge v7, v8, :cond_57

    invoke-virtual {p0, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/16 v2, 0x8

    if-eq v0, v2, :cond_53

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v3, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->f:I

    iget v5, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->g:I

    iget v0, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    add-int/2addr v0, v3

    iget v2, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int/2addr v2, v5

    invoke-virtual {v1, v3, v5, v0, v2}, Landroid/view/View;->layout(IIII)V

    iget-boolean v0, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->i:Z

    if-eqz v0, :cond_53

    const/4 v0, 0x0

    iput-boolean v0, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->i:Z

    iget-object v6, p0, Ljp/co/evangelion/nervhome/CellLayout;->a:[I

    invoke-virtual {p0, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/CellLayout;->u:Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const-string v2, "android.home.drop"

    const/4 v9, 0x0

    aget v9, v6, v9

    add-int/2addr v3, v9

    iget v9, v4, Landroid/view/ViewGroup$LayoutParams;->width:I

    div-int/lit8 v9, v9, 0x2

    add-int/2addr v3, v9

    const/4 v9, 0x1

    aget v6, v6, v9

    add-int/2addr v5, v6

    iget v4, v4, Landroid/view/ViewGroup$LayoutParams;->height:I

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Landroid/app/WallpaperManager;->sendWallpaperCommand(Landroid/os/IBinder;Ljava/lang/String;IIILandroid/os/Bundle;)V

    :cond_53
    add-int/lit8 v0, v7, 0x1

    move v7, v0

    goto :goto_6

    :cond_57
    return-void
.end method

.method protected onMeasure(II)V
    .registers 25

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v3

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v18

    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v4

    invoke-static/range {p2 .. p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v19

    if-eqz v3, :cond_14

    if-nez v4, :cond_1c

    :cond_14
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v4, "CellLayout cannot have UNSPECIFIED dimensions"

    invoke-direct {v3, v4}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_1c
    move/from16 v0, v19

    move/from16 v1, v18

    if-le v0, v1, :cond_122

    const/4 v3, 0x1

    :goto_23
    move-object/from16 v0, p0

    iput-boolean v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    move-object/from16 v0, p0

    iget-boolean v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v3, :cond_125

    const/4 v3, 0x6

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    const/4 v3, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->h:I

    add-int/lit8 v3, v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->k:I

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    :goto_49
    move-object/from16 v0, p0

    iget-object v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    if-nez v3, :cond_6d

    move-object/from16 v0, p0

    iget-boolean v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v3, :cond_143

    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move-object/from16 v0, p0

    iget v4, v0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    filled-new-array {v3, v4}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[Z

    move-object/from16 v0, p0

    iput-object v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    :cond_6d
    :goto_6d
    move-object/from16 v0, p0

    iget v6, v0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move-object/from16 v0, p0

    iget v7, v0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move-object/from16 v0, p0

    iget v9, v0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    move-object/from16 v0, p0

    iget v10, v0, Ljp/co/evangelion/nervhome/CellLayout;->g:I

    move-object/from16 v0, p0

    iget v8, v0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    move-object/from16 v0, p0

    iget v11, v0, Ljp/co/evangelion/nervhome/CellLayout;->j:I

    move-object/from16 v0, p0

    iget v4, v0, Ljp/co/evangelion/nervhome/CellLayout;->d:I

    move-object/from16 v0, p0

    iget v5, v0, Ljp/co/evangelion/nervhome/CellLayout;->e:I

    move/from16 v0, v19

    move/from16 v1, v18

    if-le v0, v1, :cond_15d

    const/4 v3, 0x1

    :goto_94
    move-object/from16 v0, p0

    iput-boolean v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    add-int/lit8 v3, v6, -0x1

    add-int/lit8 v12, v7, -0x1

    move-object/from16 v0, p0

    iget-boolean v13, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v13, :cond_167

    sub-int v13, v19, v9

    sub-int v10, v13, v10

    mul-int/2addr v7, v5

    sub-int v7, v10, v7

    div-int/2addr v7, v12

    move-object/from16 v0, p0

    iput v7, v0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    sub-int v7, v18, v8

    sub-int/2addr v7, v11

    mul-int/2addr v6, v4

    sub-int v6, v7, v6

    if-lez v3, :cond_160

    div-int v3, v6, v3

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    :goto_bc
    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v20

    const/4 v3, 0x0

    move/from16 v17, v3

    :goto_c3
    move/from16 v0, v17

    move/from16 v1, v20

    if-ge v0, v1, :cond_19d

    move-object/from16 v0, p0

    move/from16 v1, v17

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v21

    invoke-virtual/range {v21 .. v21}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    move-object/from16 v0, p0

    iget-boolean v6, v0, Ljp/co/evangelion/nervhome/CellLayout;->c:Z

    if-eqz v6, :cond_18a

    move-object/from16 v0, p0

    iget v6, v0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    move-object/from16 v0, p0

    iget v7, v0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    invoke-virtual/range {v3 .. v9}, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a(IIIIII)V

    :goto_e8
    iget-boolean v6, v3, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->h:Z

    if-eqz v6, :cond_108

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getId()I

    move-result v6

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x10

    iget v7, v3, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    iget v7, v3, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    and-int/lit16 v7, v7, 0xff

    or-int/2addr v6, v7

    move-object/from16 v0, v21

    invoke-virtual {v0, v6}, Landroid/view/View;->setId(I)V

    const/4 v6, 0x0

    iput-boolean v6, v3, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->h:Z

    :cond_108
    iget v6, v3, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v6, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v6

    iget v3, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    const/high16 v7, 0x40000000    # 2.0f

    invoke-static {v3, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    move-object/from16 v0, v21

    invoke-virtual {v0, v6, v3}, Landroid/view/View;->measure(II)V

    add-int/lit8 v3, v17, 0x1

    move/from16 v17, v3

    goto :goto_c3

    :cond_122
    const/4 v3, 0x0

    goto/16 :goto_23

    :cond_125
    const/4 v3, 0x4

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    const/4 v3, 0x6

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->k:I

    add-int/lit8 v3, v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->i:I

    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->h:I

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->f:I

    goto/16 :goto_49

    :cond_143
    move-object/from16 v0, p0

    iget v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->m:I

    move-object/from16 v0, p0

    iget v4, v0, Ljp/co/evangelion/nervhome/CellLayout;->l:I

    filled-new-array {v3, v4}, [I

    move-result-object v3

    sget-object v4, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v4, v3}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [[Z

    move-object/from16 v0, p0

    iput-object v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->b:[[Z

    goto/16 :goto_6d

    :cond_15d
    const/4 v3, 0x0

    goto/16 :goto_94

    :cond_160
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    goto/16 :goto_bc

    :cond_167
    sub-int v13, v18, v9

    sub-int v10, v13, v10

    mul-int/2addr v7, v4

    sub-int v7, v10, v7

    div-int/2addr v7, v12

    move-object/from16 v0, p0

    iput v7, v0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    sub-int v7, v19, v8

    sub-int/2addr v7, v11

    mul-int/2addr v6, v5

    sub-int v6, v7, v6

    if-lez v3, :cond_183

    div-int v3, v6, v3

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    goto/16 :goto_bc

    :cond_183
    const/4 v3, 0x0

    move-object/from16 v0, p0

    iput v3, v0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    goto/16 :goto_bc

    :cond_18a
    move-object/from16 v0, p0

    iget v13, v0, Ljp/co/evangelion/nervhome/CellLayout;->n:I

    move-object/from16 v0, p0

    iget v14, v0, Ljp/co/evangelion/nervhome/CellLayout;->o:I

    move-object v10, v3

    move v11, v4

    move v12, v5

    move v15, v9

    move/from16 v16, v8

    invoke-virtual/range {v10 .. v16}, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a(IIIIII)V

    goto/16 :goto_e8

    :cond_19d
    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v19

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public requestChildFocus(Landroid/view/View;Landroid/view/View;)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->requestChildFocus(Landroid/view/View;Landroid/view/View;)V

    if-eqz p1, :cond_10

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/View;->getDrawingRect(Landroid/graphics/Rect;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->requestRectangleOnScreen(Landroid/graphics/Rect;)Z

    :cond_10
    return-void
.end method

.method protected setChildrenDrawnWithCacheEnabled(Z)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->setChildrenDrawnWithCacheEnabled(Z)V

    return-void
.end method
