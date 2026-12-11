.class public Ljp/co/evangelion/nervhome/DesktopIndicator;
.super Landroid/view/ViewGroup;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field private a:Landroid/view/View;

.field private b:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->b:Z

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->b:Z

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->b:Z

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(Landroid/content/Context;)V

    return-void
.end method

.method private a(Landroid/content/Context;)V
    .registers 3

    new-instance v0, Ljp/co/evangelion/nervhome/q;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervhome/q;-><init>(Ljp/co/evangelion/nervhome/DesktopIndicator;Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->b:Z

    if-nez v0, :cond_23

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0x51

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(Landroid/content/Context;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->b:Z

    :cond_23
    return-void
.end method

.method public final a(F)V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p1

    float-to-int v0, v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v1

    sub-int v1, v0, v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    check-cast v0, Ljp/co/evangelion/nervhome/q;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/q;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 2

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 11

    const/16 v4, 0xc

    const/4 v3, 0x0

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    invoke-virtual {v1, v2, v4}, Landroid/view/View;->measure(II)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0, v3, v3, v1, v4}, Landroid/view/View;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    const/16 v2, 0xc

    iget-object v0, p0, Ljp/co/evangelion/nervhome/DesktopIndicator;->a:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->measure(II)V

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-super {p0, p1, v0}, Landroid/view/View;->onMeasure(II)V

    return-void
.end method
