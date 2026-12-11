.class public final Ljp/co/evangelion/nervhome/extended/a;
.super Landroid/widget/PopupWindow;

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Landroid/view/View$OnClickListener;

.field private c:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/View$OnClickListener;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/a;->b:Landroid/view/View$OnClickListener;

    return-void
.end method

.method public final a(Landroid/view/View;)V
    .registers 7

    const/4 v0, 0x1

    const/4 v4, 0x0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setTouchable(Z)V

    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setOutsideTouchable(Z)V

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v0, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    instance-of v2, v2, Ljp/co/evangelion/nervhome/ActionButton;

    if-eqz v2, :cond_26

    add-int/lit8 v0, v0, 0xa

    :cond_26
    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    invoke-virtual {p0, v0}, Landroid/widget/PopupWindow;->setHeight(I)V

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    new-instance v1, Ljp/co/evangelion/nervhome/extended/b;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/extended/a;->a:Landroid/content/Context;

    invoke-direct {v1, v3, p1, v4}, Ljp/co/evangelion/nervhome/extended/b;-><init>(Landroid/content/Context;Landroid/view/View;C)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    invoke-virtual {p0, v1}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    mul-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v1, v4, v0}, Landroid/widget/PopupWindow;->showAsDropDown(Landroid/view/View;II)V

    return-void
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/a;->b:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_13

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/a;->b:Landroid/view/View$OnClickListener;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/a;->c:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    const/4 v0, 0x1

    :goto_12
    return v0

    :cond_13
    const/4 v0, 0x0

    goto :goto_12
.end method
