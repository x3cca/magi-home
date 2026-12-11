.class final Ljp/co/evangelion/nervhome/extended/b;
.super Landroid/view/View;


# instance fields
.field private final a:Landroid/graphics/drawable/Drawable;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroid/view/View;)V
    .registers 8

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020021

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/extended/b;->a:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/b;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    instance-of v1, p2, Ljp/co/evangelion/nervhome/extended/ScreenItemView;

    if-eqz v1, :cond_29

    const/16 v1, 0x71

    const/16 v0, 0x24

    :goto_20
    add-int v3, v1, v2

    add-int/2addr v2, v0

    iget-object v4, p0, Ljp/co/evangelion/nervhome/extended/b;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v4, v1, v0, v3, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void

    :cond_29
    const/16 v1, 0x60

    goto :goto_20
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/view/View;B)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/extended/b;-><init>(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/view/View;C)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/extended/b;-><init>(Landroid/content/Context;Landroid/view/View;B)V

    return-void
.end method


# virtual methods
.method protected final onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/b;->a:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
