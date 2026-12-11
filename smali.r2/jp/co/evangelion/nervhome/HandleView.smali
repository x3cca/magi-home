.class public Ljp/co/evangelion/nervhome/HandleView;
.super Landroid/widget/ImageView;


# instance fields
.field private a:Ljp/co/evangelion/nervhome/Launcher;

.field private b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/HandleView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 7

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput v2, p0, Ljp/co/evangelion/nervhome/HandleView;->b:I

    sget-object v0, Ljp/co/evangelion/nervhome/by;->h:[I

    invoke-virtual {p1, p2, v0, p3, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v1

    iput v1, p0, Ljp/co/evangelion/nervhome/HandleView;->b:I

    invoke-virtual {v0}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method

.method private static a(I)Z
    .registers 2

    const/16 v0, 0x14

    if-eq p0, v0, :cond_10

    const/16 v0, 0x15

    if-eq p0, v0, :cond_10

    const/16 v0, 0x16

    if-eq p0, v0, :cond_10

    const/16 v0, 0x13

    if-ne p0, v0, :cond_12

    :cond_10
    const/4 v0, 0x1

    :goto_11
    return v0

    :cond_12
    const/4 v0, 0x0

    goto :goto_11
.end method


# virtual methods
.method public focusSearch(I)Landroid/view/View;
    .registers 5

    invoke-super {p0, p1}, Landroid/view/View;->focusSearch(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_24

    iget-object v1, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v1

    if-nez v1, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljp/co/evangelion/nervhome/Workspace;->dispatchUnhandledMove(Landroid/view/View;I)Z

    iget v1, p0, Ljp/co/evangelion/nervhome/HandleView;->b:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_22

    const/16 v1, 0x82

    if-ne p1, v1, :cond_22

    :goto_21
    return-object p0

    :cond_22
    move-object p0, v0

    goto :goto_21

    :cond_24
    move-object p0, v0

    goto :goto_21
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v1, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {p1}, Ljp/co/evangelion/nervhome/HandleView;->a(I)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->h()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    :cond_1e
    return v0
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 5

    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    if-nez v0, :cond_1e

    iget-object v1, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-static {p1}, Ljp/co/evangelion/nervhome/HandleView;->a(I)Z

    move-result v1

    if-nez v1, :cond_1e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/HandleView;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->h()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    :cond_1e
    return v0
.end method
