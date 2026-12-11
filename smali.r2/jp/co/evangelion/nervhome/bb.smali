.class public final Ljp/co/evangelion/nervhome/bb;
.super Landroid/appwidget/AppWidgetHostView;


# instance fields
.field private a:Z

.field private b:Ljp/co/evangelion/nervhome/bc;

.field private final c:Landroid/view/LayoutInflater;

.field private d:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/appwidget/AppWidgetHostView;-><init>(Landroid/content/Context;)V

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bb;->c:Landroid/view/LayoutInflater;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/bb;)I
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getWindowAttachCount()I

    move-result v0

    return v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/bb;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    return v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervhome/bb;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    return v0
.end method

.method static synthetic d(Ljp/co/evangelion/nervhome/bb;)I
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getWindowAttachCount()I

    move-result v0

    return v0
.end method


# virtual methods
.method public final cancelLongPress()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->cancelLongPress()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method

.method protected final dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    .registers 3

    :try_start_0
    invoke-super {p0, p1}, Landroid/appwidget/AppWidgetHostView;->dispatchRestoreInstanceState(Landroid/util/SparseArray;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    :goto_3
    return-void

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3
.end method

.method protected final getErrorView()Landroid/view/View;
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bb;->c:Landroid/view/LayoutInflater;

    const v1, 0x7f030007

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v0, 0x0

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    if-eqz v1, :cond_9

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    const/4 v0, 0x1

    :cond_8
    :goto_8
    return v0

    :cond_9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v1

    packed-switch v1, :pswitch_data_52

    goto :goto_8

    :pswitch_11
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/bb;->d:F

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    if-nez v1, :cond_24

    new-instance v1, Ljp/co/evangelion/nervhome/bc;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/bc;-><init>(Ljp/co/evangelion/nervhome/bb;)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    :cond_24
    iget-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/bc;->a()V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v2

    int-to-long v2, v2

    invoke-virtual {p0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    :pswitch_34
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    iget v2, p0, Ljp/co/evangelion/nervhome/bb;->d:F

    sub-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    cmpg-float v1, v1, v2

    if-ltz v1, :cond_8

    :pswitch_45
    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bb;->a:Z

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    if-eqz v1, :cond_8

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bb;->b:Ljp/co/evangelion/nervhome/bc;

    invoke-virtual {p0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    goto :goto_8

    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_11
        :pswitch_45
        :pswitch_34
        :pswitch_45
    .end packed-switch
.end method
