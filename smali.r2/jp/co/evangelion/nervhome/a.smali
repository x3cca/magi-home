.class final Ljp/co/evangelion/nervhome/a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/GestureDetector$OnGestureListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/ActionButton;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/ActionButton;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/a;->a:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDown(Landroid/view/MotionEvent;)Z
    .registers 4

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/a;->a:Ljp/co/evangelion/nervhome/ActionButton;

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/ActionButton;->a:Z

    return v1
.end method

.method public final onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 9

    const/4 v0, 0x1

    const/4 v2, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a;->a:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ActionButton;)I

    move-result v1

    if-eq v1, v0, :cond_2c

    cmpg-float v1, p3, v2

    if-gez v1, :cond_43

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v1, v1, v3

    if-gez v1, :cond_43

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v1

    :goto_1e
    cmpl-float v1, v1, v2

    if-lez v1, :cond_41

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a;->a:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/ActionButton;->b(Ljp/co/evangelion/nervhome/ActionButton;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/a;->a:Ljp/co/evangelion/nervhome/ActionButton;

    iput-boolean v0, v1, Ljp/co/evangelion/nervhome/ActionButton;->a:Z

    :goto_2b
    return v0

    :cond_2c
    cmpg-float v1, p4, v2

    if-gez v1, :cond_43

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpl-float v1, v1, v3

    if-lez v1, :cond_43

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result v1

    goto :goto_1e

    :cond_41
    const/4 v0, 0x0

    goto :goto_2b

    :cond_43
    move v1, v2

    goto :goto_1e
.end method

.method public final onLongPress(Landroid/view/MotionEvent;)V
    .registers 2

    return-void
.end method

.method public final onScroll(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .registers 6

    const/4 v0, 0x0

    return v0
.end method

.method public final onShowPress(Landroid/view/MotionEvent;)V
    .registers 2

    return-void
.end method

.method public final onSingleTapUp(Landroid/view/MotionEvent;)Z
    .registers 3

    const/4 v0, 0x0

    return v0
.end method
