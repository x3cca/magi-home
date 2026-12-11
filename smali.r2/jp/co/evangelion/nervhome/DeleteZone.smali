.class public Ljp/co/evangelion/nervhome/DeleteZone;
.super Landroid/widget/ImageView;

# interfaces
.implements Ljp/co/evangelion/nervhome/s;
.implements Ljp/co/evangelion/nervhome/x;


# instance fields
.field private final a:[I

.field private b:Ljp/co/evangelion/nervhome/Launcher;

.field private c:Z

.field private d:Landroid/view/animation/AnimationSet;

.field private e:Landroid/view/animation/AnimationSet;

.field private f:Ljp/co/evangelion/nervhome/DragLayer;

.field private final g:Landroid/graphics/RectF;

.field private h:Landroid/graphics/drawable/TransitionDrawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->a:[I

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->g:Landroid/graphics/RectF;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/DeleteZone;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->a:[I

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->g:Landroid/graphics/RectF;

    sget-object v0, Ljp/co/evangelion/nervhome/by;->e:[I

    const/4 v1, 0x0

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method final a(Ljp/co/evangelion/nervhome/DragLayer;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DeleteZone;->f:Ljp/co/evangelion/nervhome/DragLayer;

    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->r()V

    check-cast p6, Ljp/co/evangelion/nervhome/ad;

    iget-wide v0, p6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_10

    :goto_f
    return-void

    :cond_10
    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v1

    iget-wide v2, p6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v4, -0x64

    cmp-long v0, v2, v4

    if-nez v0, :cond_44

    instance-of v0, p6, Ljp/co/evangelion/nervhome/bd;

    if-eqz v0, :cond_40

    move-object v0, p6

    check-cast v0, Ljp/co/evangelion/nervhome/bd;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/bd;)V

    :cond_26
    :goto_26
    instance-of v0, p6, Ljp/co/evangelion/nervhome/ca;

    if-eqz v0, :cond_54

    move-object v0, p6

    check-cast v0, Ljp/co/evangelion/nervhome/ca;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v2, v0}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ca;)V

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ca;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ca;)V

    :cond_3a
    :goto_3a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, p6}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_f

    :cond_40
    invoke-virtual {v1, p6}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_26

    :cond_44
    instance-of v0, p1, Ljp/co/evangelion/nervhome/UserFolder;

    if-eqz v0, :cond_26

    check-cast p1, Ljp/co/evangelion/nervhome/UserFolder;

    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/Folder;->d()Ljp/co/evangelion/nervhome/ac;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ca;

    invoke-static {v0, p6}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ca;Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_26

    :cond_54
    instance-of v0, p6, Ljp/co/evangelion/nervhome/bd;

    if-eqz v0, :cond_3a

    move-object v0, p6

    check-cast v0, Ljp/co/evangelion/nervhome/bd;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Launcher;->b()Ljp/co/evangelion/nervhome/ba;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v2

    iget v3, v0, Ljp/co/evangelion/nervhome/bd;->a:I

    invoke-virtual {v2, v3}, Lmobi/intuitit/android/widget/WidgetSpace;->h(I)Z

    if-eqz v1, :cond_3a

    iget v0, v0, Ljp/co/evangelion/nervhome/bd;->a:I

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    goto :goto_3a
.end method

.method public final a(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x1

    return v0
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->h:Landroid/graphics/drawable/TransitionDrawable;

    const/16 v1, 0xfa

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/TransitionDrawable;->reverseTransition(I)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)V
    .registers 13

    const/4 v4, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v5, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x31

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    iput-object v4, p0, Ljp/co/evangelion/nervhome/DeleteZone;->d:Landroid/view/animation/AnimationSet;

    iput-object v4, p0, Ljp/co/evangelion/nervhome/DeleteZone;->e:Landroid/view/animation/AnimationSet;

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    check-cast p1, Ljp/co/evangelion/nervhome/ad;

    if-eqz p1, :cond_be

    iput-boolean v5, p0, Ljp/co/evangelion/nervhome/DeleteZone;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->d:Landroid/view/animation/AnimationSet;

    if-nez v0, :cond_4d

    new-instance v0, Ljp/co/evangelion/nervhome/o;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/o;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->d:Landroid/view/animation/AnimationSet;

    iget-object v9, p0, Ljp/co/evangelion/nervhome/DeleteZone;->d:Landroid/view/animation/AnimationSet;

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v9, v0}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    new-instance v0, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v0, v2, v10}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v0, Landroid/view/animation/TranslateAnimation;

    const/high16 v6, -0x40800000    # -1.0f

    move v3, v1

    move v4, v2

    move v7, v5

    move v8, v2

    invoke-direct/range {v0 .. v8}, Landroid/view/animation/TranslateAnimation;-><init>(IFIFIFIF)V

    invoke-virtual {v9, v0}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const-wide/16 v3, 0xc8

    invoke-virtual {v9, v3, v4}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    :cond_4d
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->e:Landroid/view/animation/AnimationSet;

    if-nez v0, :cond_77

    new-instance v0, Ljp/co/evangelion/nervhome/o;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/o;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->e:Landroid/view/animation/AnimationSet;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->e:Landroid/view/animation/AnimationSet;

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {v0, v3}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    new-instance v3, Landroid/view/animation/AlphaAnimation;

    invoke-direct {v3, v10, v2}, Landroid/view/animation/AlphaAnimation;-><init>(FF)V

    invoke-virtual {v0, v3}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    new-instance v2, Ljp/co/evangelion/nervhome/p;

    invoke-direct {v2}, Ljp/co/evangelion/nervhome/p;-><init>()V

    invoke-virtual {v0, v2}, Landroid/view/animation/AnimationSet;->addAnimation(Landroid/view/animation/Animation;)V

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/animation/AnimationSet;->setDuration(J)V

    :cond_77
    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->a:[I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->g:Landroid/graphics/RectF;

    aget v3, v0, v1

    int-to-float v3, v3

    aget v4, v0, v5

    int-to-float v4, v4

    aget v6, v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    aget v0, v0, v5

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v5

    add-int/2addr v0, v5

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int/2addr v0, v5

    int-to-float v0, v0

    invoke-virtual {v2, v3, v4, v6, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->f:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->g:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/DragLayer;->a(Landroid/graphics/RectF;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->h:Landroid/graphics/drawable/TransitionDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/TransitionDrawable;->resetTransition()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->d:Landroid/view/animation/AnimationSet;

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    invoke-virtual {p0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :cond_be
    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->h:Landroid/graphics/drawable/TransitionDrawable;

    const/16 v1, 0xfa

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/TransitionDrawable;->reverseTransition(I)V

    return-void
.end method

.method public final d()V
    .registers 4

    const/4 v2, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->c:Z

    if-eqz v0, :cond_2d

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/DeleteZone;->c:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->f:Ljp/co/evangelion/nervhome/DragLayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/DragLayer;->a(Landroid/graphics/RectF;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->e:Landroid/view/animation/AnimationSet;

    invoke-virtual {p0, v0}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0, v2, v2, v2, v2}, Landroid/view/ViewGroup;->setPadding(IIII)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->o()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DeleteZone;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    :cond_2d
    return-void
.end method

.method public setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    .registers 2

    invoke-super {p0, p1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    check-cast p1, Landroid/graphics/drawable/TransitionDrawable;

    iput-object p1, p0, Ljp/co/evangelion/nervhome/DeleteZone;->h:Landroid/graphics/drawable/TransitionDrawable;

    return-void
.end method
