.class public Ljp/co/evangelion/nervhome/DragLayer;
.super Landroid/widget/FrameLayout;

# interfaces
.implements Ljp/co/evangelion/nervhome/r;


# instance fields
.field private A:F

.field private B:I

.field private C:J

.field private D:I

.field private E:I

.field private F:Landroid/view/inputmethod/InputMethodManager;

.field private G:I

.field private H:I

.field private final I:Landroid/graphics/Paint;

.field private J:Z

.field private K:Ljava/lang/Object;

.field private L:F

.field private M:F

.field private a:Z

.field private b:Z

.field private c:F

.field private d:F

.field private e:Landroid/graphics/Bitmap;

.field private f:Landroid/view/View;

.field private g:I

.field private h:I

.field private i:F

.field private j:F

.field private final k:Landroid/graphics/Rect;

.field private l:Ljp/co/evangelion/nervhome/v;

.field private m:Ljava/lang/Object;

.field private final n:Landroid/graphics/Rect;

.field private final o:[I

.field private final p:Ljava/util/ArrayList;

.field private q:Ljp/co/evangelion/nervhome/u;

.field private r:I

.field private final s:Ljp/co/evangelion/nervhome/t;

.field private t:Landroid/view/View;

.field private u:Landroid/graphics/RectF;

.field private v:Z

.field private w:Ljp/co/evangelion/nervhome/x;

.field private final x:Landroid/graphics/Paint;

.field private y:Landroid/graphics/Paint;

.field private z:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 8

    const/4 v4, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->k:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->n:Landroid/graphics/Rect;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->o:[I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->p:Ljava/util/ArrayList;

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    new-instance v0, Ljp/co/evangelion/nervhome/t;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/t;-><init>(Ljp/co/evangelion/nervhome/DragLayer;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->x:Landroid/graphics/Paint;

    const/4 v0, 0x3

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    iput-boolean v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0003

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->x:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffColorFilter;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v0, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0005

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1}, Landroid/graphics/Paint;-><init>()V

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    const/high16 v1, 0x66ff0000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/DragLayer;)Ljp/co/evangelion/nervhome/u;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->q:Ljp/co/evangelion/nervhome/u;

    return-object v0
.end method

.method private a(II[I)Ljp/co/evangelion/nervhome/x;
    .registers 5

    invoke-direct {p0, p0, p1, p2, p3}, Ljp/co/evangelion/nervhome/DragLayer;->a(Landroid/view/ViewGroup;II[I)Ljp/co/evangelion/nervhome/x;

    move-result-object v0

    return-object v0
.end method

.method private a(Landroid/view/ViewGroup;II[I)Ljp/co/evangelion/nervhome/x;
    .registers 15

    const/4 v4, 0x0

    iget-object v6, p0, Ljp/co/evangelion/nervhome/DragLayer;->k:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    add-int v7, p2, v1

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v1

    add-int v8, p3, v1

    iget-object v9, p0, Ljp/co/evangelion/nervhome/DragLayer;->t:Landroid/view/View;

    add-int/lit8 v0, v0, -0x1

    move v5, v0

    move v2, p2

    move v0, p3

    :goto_1a
    if-ltz v5, :cond_6f

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_75

    if-eq v1, v9, :cond_75

    invoke-virtual {v1, v6}, Landroid/view/View;->getHitRect(Landroid/graphics/Rect;)V

    invoke-virtual {v6, v7, v8}, Landroid/graphics/Rect;->contains(II)Z

    move-result v3

    if-eqz v3, :cond_75

    instance-of v3, v1, Landroid/view/ViewGroup;

    if-eqz v3, :cond_71

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v0

    sub-int v3, v7, v0

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v0

    sub-int v2, v8, v0

    move-object v0, v1

    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, v0, v3, v2, p4}, Ljp/co/evangelion/nervhome/DragLayer;->a(Landroid/view/ViewGroup;II[I)Ljp/co/evangelion/nervhome/x;

    move-result-object v0

    :goto_48
    if-nez v0, :cond_66

    instance-of v0, v1, Ljp/co/evangelion/nervhome/x;

    if-eqz v0, :cond_68

    move-object v0, v1

    check-cast v0, Ljp/co/evangelion/nervhome/x;

    iget-object v5, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget-object v5, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v0, v5}, Ljp/co/evangelion/nervhome/x;->a(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_64

    const/4 v0, 0x0

    aput v3, p4, v0

    const/4 v0, 0x1

    aput v2, p4, v0

    check-cast v1, Ljp/co/evangelion/nervhome/x;

    :goto_63
    return-object v1

    :cond_64
    move-object v1, v4

    goto :goto_63

    :cond_66
    move-object v1, v0

    goto :goto_63

    :cond_68
    move v0, v2

    move v1, v3

    :goto_6a
    add-int/lit8 v2, v5, -0x1

    move v5, v2

    move v2, v1

    goto :goto_1a

    :cond_6f
    move-object v1, v4

    goto :goto_63

    :cond_71
    move v3, v2

    move v2, v0

    move-object v0, v4

    goto :goto_48

    :cond_75
    move v1, v2

    goto :goto_6a
.end method

.method private a()V
    .registers 3

    const/4 v1, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    if-eqz v0, :cond_2f

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    :cond_10
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->f:Landroid/view/View;

    if-eqz v0, :cond_19

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_19
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/s;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/s;->d()V

    goto :goto_1f

    :cond_2f
    return-void
.end method

.method private a(FF)Z
    .registers 12

    const/4 v8, 0x0

    const/4 v7, 0x1

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->o:[I

    float-to-int v0, p1

    float-to-int v1, p2

    invoke-direct {p0, v0, v1, v3}, Ljp/co/evangelion/nervhome/DragLayer;->a(II[I)Ljp/co/evangelion/nervhome/x;

    move-result-object v0

    if-eqz v0, :cond_8b

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/x;->c()V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervhome/x;->a(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_82

    instance-of v1, v0, Ljp/co/evangelion/nervhome/ActionButton;

    if-eqz v1, :cond_68

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    instance-of v1, v1, Ljp/co/evangelion/nervhome/bd;

    if-eqz v1, :cond_42

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f080086

    invoke-static {v0, v1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move v0, v7

    :goto_41
    return v0

    :cond_42
    move-object v1, v0

    check-cast v1, Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/ActionButton;->a()Z

    move-result v1

    if-nez v1, :cond_68

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    instance-of v0, v0, Ljp/co/evangelion/nervhome/ActionButton;

    if-eqz v0, :cond_66

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    check-cast v0, Ljp/co/evangelion/nervhome/x;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    aget v2, v3, v8

    aget v3, v3, v7

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    float-to-int v4, v4

    iget v5, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    float-to-int v5, v5

    iget-object v6, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface/range {v0 .. v6}, Ljp/co/evangelion/nervhome/x;->a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V

    :cond_66
    move v0, v7

    goto :goto_41

    :cond_68
    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    aget v2, v3, v8

    aget v3, v3, v7

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    float-to-int v4, v4

    iget v5, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    float-to-int v5, v5

    iget-object v6, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface/range {v0 .. v6}, Ljp/co/evangelion/nervhome/x;->a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    check-cast v0, Landroid/view/View;

    invoke-interface {v1, v0, v7}, Ljp/co/evangelion/nervhome/v;->a(Landroid/view/View;Z)V

    move v0, v7

    goto :goto_41

    :cond_82
    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    check-cast v0, Landroid/view/View;

    invoke-interface {v1, v0, v8}, Ljp/co/evangelion/nervhome/v;->a(Landroid/view/View;Z)V

    move v0, v7

    goto :goto_41

    :cond_8b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    instance-of v0, v0, Ljp/co/evangelion/nervhome/ActionButton;

    if-eqz v0, :cond_a8

    :try_start_91
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    check-cast v0, Ljp/co/evangelion/nervhome/x;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    const/4 v2, 0x0

    aget v2, v3, v2

    const/4 v4, 0x1

    aget v3, v3, v4

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    float-to-int v4, v4

    iget v5, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    float-to-int v5, v5

    iget-object v6, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface/range {v0 .. v6}, Ljp/co/evangelion/nervhome/x;->a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    :try_end_a8
    .catch Ljava/lang/ClassCastException; {:try_start_91 .. :try_end_a8} :catch_aa

    :cond_a8
    :goto_a8
    move v0, v8

    goto :goto_41

    :catch_aa
    move-exception v0

    goto :goto_a8
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/DragLayer;)I
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    return v0
.end method


# virtual methods
.method final a(Landroid/graphics/RectF;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DragLayer;->u:Landroid/graphics/RectF;

    return-void
.end method

.method final a(Landroid/view/View;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DragLayer;->t:Landroid/view/View;

    return-void
.end method

.method public final a(Landroid/view/View;Ljp/co/evangelion/nervhome/v;Ljava/lang/Object;I)V
    .registers 14

    const v0, 0x7f09000d

    invoke-virtual {p1, v0}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->K:Ljava/lang/Object;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->F:Landroid/view/inputmethod/InputMethodManager;

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->F:Landroid/view/inputmethod/InputMethodManager;

    :cond_1b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->F:Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->p:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/s;

    invoke-interface {v0, p3}, Ljp/co/evangelion/nervhome/s;->b(Ljava/lang/Object;)V

    goto :goto_2b

    :cond_3b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->k:Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getScrollY()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;->set(IIII)V

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->L:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->M:F

    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    iget v2, v0, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    iget v0, v0, Landroid/graphics/Rect;->top:I

    int-to-float v0, v0

    sub-float v0, v1, v0

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    invoke-virtual {p1}, Landroid/view/View;->clearFocus()V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p1}, Landroid/view/View;->willNotCacheDrawing()Z

    move-result v7

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setWillNotCacheDrawing(Z)V

    invoke-virtual {p1}, Landroid/view/View;->getDrawingCacheBackgroundColor()I

    move-result v8

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    if-eqz v8, :cond_82

    invoke-virtual {p1}, Landroid/view/View;->destroyDrawingCache()V

    :cond_82
    invoke-virtual {p1}, Landroid/view/View;->buildDrawingCache()V

    invoke-virtual {p1}, Landroid/view/View;->getDrawingCache()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_150

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    new-instance v5, Landroid/graphics/Matrix;

    invoke-direct {v5}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c00000    # 24.0f

    add-float/2addr v2, v1

    div-float v1, v2, v1

    invoke-virtual {v5, v1, v1}, Landroid/graphics/Matrix;->setScale(FF)V

    const/high16 v2, 0x3f800000    # 1.0f

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->A:F

    const/high16 v2, 0x3f800000    # 1.0f

    div-float v1, v2, v1

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->z:F

    const/16 v1, 0x6e

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->B:I

    const/4 v1, 0x1

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    const/4 v1, 0x1

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->D:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v6, 0x1

    :try_start_bf
    invoke-static/range {v0 .. v6}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    sub-int/2addr v1, v3

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    sub-int/2addr v0, v4

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I
    :try_end_d9
    .catch Ljava/lang/OutOfMemoryError; {:try_start_bf .. :try_end_d9} :catch_104

    :goto_d9
    invoke-virtual {p1}, Landroid/view/View;->destroyDrawingCache()V

    invoke-virtual {p1, v7}, Landroid/view/View;->setWillNotCacheDrawing(Z)V

    invoke-virtual {p1, v8}, Landroid/view/View;->setDrawingCacheBackgroundColor(I)V

    :goto_e2
    if-nez p4, :cond_e9

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_e9
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->y:Landroid/graphics/Paint;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->b:Z

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DragLayer;->f:Landroid/view/View;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iput-object p3, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->v:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :catch_104
    move-exception v0

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v3, v2

    div-float v2, v3, v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->A:F

    const/high16 v3, 0x3f800000    # 1.0f

    div-float v2, v3, v2

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->z:F

    const/16 v2, 0x6e

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->B:I

    const/4 v2, 0x1

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    const/4 v2, 0x1

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->D:I

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    sub-int v0, v2, v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    goto :goto_d9

    :cond_150
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x41c00000    # 24.0f

    add-float/2addr v3, v2

    div-float v2, v3, v2

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    const/high16 v3, 0x3f800000    # 1.0f

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->A:F

    const/high16 v3, 0x3f800000    # 1.0f

    div-float v2, v3, v2

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->z:F

    const/16 v2, 0x6e

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->B:I

    const/4 v2, 0x1

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    const/4 v2, 0x1

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->D:I

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    sub-int v0, v2, v0

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    goto/16 :goto_e2
.end method

.method public final a(Ljp/co/evangelion/nervhome/s;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->p:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/u;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DragLayer;->q:Ljp/co/evangelion/nervhome/u;

    return-void
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 10

    const/4 v2, 0x2

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    if-eqz v0, :cond_45

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1c

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->C:J

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    :cond_1c
    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    if-ne v0, v2, :cond_df

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->C:J

    sub-long/2addr v0, v2

    long-to-float v0, v0

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->B:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    cmpl-float v1, v0, v6

    if-ltz v1, :cond_33

    const/4 v1, 0x3

    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->E:I

    :cond_33
    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->z:F

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->A:F

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->z:F

    sub-float/2addr v2, v3

    mul-float/2addr v0, v2

    add-float/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->D:I

    packed-switch v1, :pswitch_data_148

    :cond_45
    :goto_45
    return-void

    :pswitch_46
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    if-eqz v1, :cond_95

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_95

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    add-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    sub-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    add-float/2addr v3, v4

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    sub-float/2addr v3, v4

    iget v4, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    int-to-float v4, v4

    sub-float/2addr v3, v4

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float v3, v6, v0

    mul-float/2addr v2, v3

    div-float/2addr v2, v7

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float v4, v6, v0

    mul-float/2addr v3, v4

    div-float/2addr v3, v7

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {p1, v0, v0}, Landroid/graphics/Canvas;->scale(FF)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->y:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v5, v5, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_45

    :cond_95
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    add-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    sub-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    add-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    sub-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    int-to-float v1, v1

    sub-float v2, v6, v0

    mul-float/2addr v1, v2

    div-float/2addr v1, v7

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    int-to-float v2, v2

    sub-float v0, v6, v0

    mul-float/2addr v0, v2

    div-float/2addr v0, v7

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    int-to-float v1, v1

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    int-to-float v2, v2

    invoke-direct {v0, v5, v5, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_45

    :cond_df
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    if-eqz v0, :cond_10e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_10e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    add-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    sub-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    add-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    sub-float/2addr v2, v3

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->y:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto/16 :goto_45

    :cond_10e
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    add-float/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    sub-float/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    add-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    sub-float/2addr v1, v2

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    int-to-float v1, v1

    iget v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    int-to-float v2, v2

    invoke-direct {v0, v5, v5, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v4, v4, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_45

    nop

    :pswitch_data_148
    .packed-switch 0x1
        :pswitch_46
    .end packed-switch
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    if-nez v0, :cond_a

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_c

    :cond_a
    const/4 v0, 0x1

    :goto_b
    return v0

    :cond_c
    const/4 v0, 0x0

    goto :goto_b
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    packed-switch v0, :pswitch_data_2c

    :goto_f
    :pswitch_f
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    return v0

    :pswitch_12
    iput v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    goto :goto_f

    :pswitch_1a
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->b:Z

    if-eqz v0, :cond_27

    invoke-direct {p0, v1, v2}, Ljp/co/evangelion/nervhome/DragLayer;->a(FF)Z

    move-result v0

    if-eqz v0, :cond_27

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->b:Z

    :cond_27
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/DragLayer;->a()V

    goto :goto_f

    nop

    :pswitch_data_2c
    .packed-switch 0x0
        :pswitch_12
        :pswitch_1a
        :pswitch_f
        :pswitch_1a
    .end packed-switch
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 17

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->a:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    packed-switch v0, :pswitch_data_1c2

    :cond_15
    :goto_15
    const/4 v0, 0x1

    goto :goto_5

    :pswitch_17
    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    const/high16 v0, 0x41a00000    # 20.0f

    cmpg-float v0, v2, v0

    if-ltz v0, :cond_2c

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x14

    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_37

    :cond_2c
    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_15

    :cond_37
    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    goto :goto_15

    :pswitch_3b
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v5

    iget v6, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v7, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget v8, p0, Ljp/co/evangelion/nervhome/DragLayer;->g:I

    iget v9, p0, Ljp/co/evangelion/nervhome/DragLayer;->h:I

    int-to-float v0, v4

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    add-float/2addr v0, v1

    sub-float/2addr v0, v6

    int-to-float v1, v8

    sub-float/2addr v0, v1

    float-to-int v10, v0

    int-to-float v0, v5

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    add-float/2addr v0, v1

    sub-float/2addr v0, v7

    int-to-float v1, v9

    sub-float/2addr v0, v1

    float-to-int v11, v0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->J:Z

    if-eqz v0, :cond_126

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_126

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->e:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    :goto_6d
    iget-object v12, p0, Ljp/co/evangelion/nervhome/DragLayer;->n:Landroid/graphics/Rect;

    add-int/lit8 v13, v10, -0x1

    add-int/lit8 v14, v11, -0x1

    add-int/2addr v10, v1

    add-int/lit8 v10, v10, 0x1

    add-int/2addr v11, v0

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v12, v13, v14, v10, v11}, Landroid/graphics/Rect;->set(IIII)V

    iput v2, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    iput v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    int-to-float v4, v4

    add-float/2addr v4, v2

    sub-float/2addr v4, v6

    int-to-float v6, v8

    sub-float/2addr v4, v6

    float-to-int v4, v4

    int-to-float v5, v5

    add-float/2addr v5, v3

    sub-float/2addr v5, v7

    int-to-float v6, v9

    sub-float/2addr v5, v6

    float-to-int v5, v5

    add-int/lit8 v6, v4, -0x1

    add-int/lit8 v7, v5, -0x1

    add-int/2addr v1, v4

    add-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v5

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v12, v6, v7, v1, v0}, Landroid/graphics/Rect;->union(IIII)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->o:[I

    float-to-int v1, v2

    float-to-int v3, v3

    invoke-direct {p0, v1, v3, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(II[I)Ljp/co/evangelion/nervhome/x;

    move-result-object v0

    if-eqz v0, :cond_14a

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    if-ne v1, v0, :cond_12c

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    :cond_af
    :goto_af
    invoke-virtual {p0, v12}, Landroid/view/View;->invalidate(Landroid/graphics/Rect;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->K:Ljava/lang/Object;

    if-eqz v0, :cond_e0

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->L:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->c:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_d6

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->M:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->d:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x41a00000    # 20.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_e0

    :cond_d6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->K:Ljava/lang/Object;

    check-cast v0, Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->K:Ljava/lang/Object;

    :cond_e0
    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->u:Landroid/graphics/RectF;

    if-eqz v1, :cond_108

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->u:Landroid/graphics/RectF;

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v3

    invoke-virtual/range {p1 .. p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v4

    invoke-virtual {v1, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->v:Z

    if-nez v3, :cond_15d

    if-eqz v1, :cond_15d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->x:Landroid/graphics/Paint;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->y:Landroid/graphics/Paint;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    const/high16 v1, -0x55010000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->v:Z

    const/4 v0, 0x1

    :cond_108
    :goto_108
    if-nez v0, :cond_171

    const/high16 v1, 0x41a00000    # 20.0f

    cmpg-float v1, v2, v1

    if-gez v1, :cond_171

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    if-nez v0, :cond_15

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/t;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_15

    :cond_126
    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->G:I

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->H:I

    goto/16 :goto_6d

    :cond_12c
    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    if-eqz v1, :cond_13d

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v1}, Ljp/co/evangelion/nervhome/x;->c()V

    :cond_13d
    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/x;->b()V

    goto/16 :goto_af

    :cond_14a
    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    if-eqz v1, :cond_af

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->w:Ljp/co/evangelion/nervhome/x;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->l:Ljp/co/evangelion/nervhome/v;

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->i:F

    iget v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->j:F

    iget-object v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->m:Ljava/lang/Object;

    invoke-interface {v1}, Ljp/co/evangelion/nervhome/x;->c()V

    goto/16 :goto_af

    :cond_15d
    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/DragLayer;->v:Z

    if-eqz v3, :cond_108

    if-nez v1, :cond_108

    const/4 v1, 0x0

    iput-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->y:Landroid/graphics/Paint;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->I:Landroid/graphics/Paint;

    const/high16 v3, 0x66ff0000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/DragLayer;->v:Z

    goto :goto_108

    :cond_171
    if-nez v0, :cond_194

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    add-int/lit8 v0, v0, -0x14

    int-to-float v0, v0

    cmpl-float v0, v2, v0

    if-lez v0, :cond_194

    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    if-nez v0, :cond_15

    const/4 v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/t;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const-wide/16 v1, 0x258

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_15

    :cond_194
    iget v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->r:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/t;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto/16 :goto_15

    :pswitch_1a9
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->s:Ljp/co/evangelion/nervhome/t;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->b:Z

    if-eqz v0, :cond_1b8

    invoke-direct {p0, v2, v3}, Ljp/co/evangelion/nervhome/DragLayer;->a(FF)Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DragLayer;->b:Z

    :cond_1b8
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/DragLayer;->a()V

    goto/16 :goto_15

    :pswitch_1bd
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/DragLayer;->a()V

    goto/16 :goto_15

    :pswitch_data_1c2
    .packed-switch 0x0
        :pswitch_17
        :pswitch_1a9
        :pswitch_3b
        :pswitch_1bd
    .end packed-switch
.end method
