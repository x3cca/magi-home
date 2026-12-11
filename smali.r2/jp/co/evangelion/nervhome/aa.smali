.class public final Ljp/co/evangelion/nervhome/aa;
.super Ljava/lang/Object;


# instance fields
.field private final a:I

.field private b:Landroid/view/VelocityTracker;

.field private c:Ljp/co/evangelion/nervhome/ab;


# direct methods
.method public constructor <init>()V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/aa;->c:Ljp/co/evangelion/nervhome/ab;

    invoke-static {}, Landroid/view/ViewConfiguration;->getMaximumFlingVelocity()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/aa;->a:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/MotionEvent;)V
    .registers 6

    const/4 v0, 0x1

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    if-nez v1, :cond_b

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    :cond_b
    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_46

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    const/16 v2, 0x3e8

    iget v3, p0, Ljp/co/evangelion/nervhome/aa;->a:I

    int-to-float v3, v3

    invoke-virtual {v1, v2, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getXVelocity()F

    move-result v1

    float-to-int v2, v1

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    invoke-virtual {v1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result v1

    float-to-int v3, v1

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->c:Ljp/co/evangelion/nervhome/ab;

    if-eqz v1, :cond_3a

    const/4 v1, 0x0

    if-lez v2, :cond_47

    :goto_35
    iget-object v1, p0, Ljp/co/evangelion/nervhome/aa;->c:Ljp/co/evangelion/nervhome/ab;

    invoke-interface {v1, v0}, Ljp/co/evangelion/nervhome/ab;->a(I)V

    :cond_3a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_46

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/aa;->b:Landroid/view/VelocityTracker;

    :cond_46
    return-void

    :cond_47
    if-gez v2, :cond_4b

    const/4 v0, 0x2

    goto :goto_35

    :cond_4b
    if-lez v3, :cond_4f

    const/4 v0, 0x4

    goto :goto_35

    :cond_4f
    if-gez v3, :cond_53

    const/4 v0, 0x3

    goto :goto_35

    :cond_53
    move v0, v1

    goto :goto_35
.end method

.method public final a(Ljp/co/evangelion/nervhome/ab;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/aa;->c:Ljp/co/evangelion/nervhome/ab;

    return-void
.end method
