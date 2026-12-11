.class public Ljp/co/evangelion/nervhome/BubbleTextView;
.super Ljp/co/evangelion/nervhome/CounterTextView;


# instance fields
.field private final a:Landroid/graphics/RectF;

.field private b:Landroid/graphics/Paint;

.field private c:Z

.field private d:Landroid/graphics/drawable/Drawable;

.field private e:F

.field private f:F

.field private g:F

.field private final h:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/CounterTextView;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->a:Landroid/graphics/RectF;

    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->h:F

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/BubbleTextView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/CounterTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->a:Landroid/graphics/RectF;

    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->h:F

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/BubbleTextView;->a()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Ljp/co/evangelion/nervhome/CounterTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->a:Landroid/graphics/RectF;

    const/high16 v0, 0x41000000    # 8.0f

    iput v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->h:F

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/BubbleTextView;->a()V

    return-void
.end method

.method private a()V
    .registers 5

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200bf

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const v1, -0x9a00

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->d:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a0002

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->b:Landroid/graphics/Paint;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->b:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, v0

    iput v1, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->e:F

    const/high16 v1, 0x40a00000    # 5.0f

    mul-float/2addr v1, v0

    iput v1, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->f:F

    const/high16 v1, 0x3f800000    # 1.0f

    mul-float/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->g:F

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 11

    const/4 v8, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_2f

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v2

    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->c:Z

    if-eqz v3, :cond_28

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-virtual {v0, v8, v8, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    iput-boolean v8, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->c:Z

    :cond_28
    or-int v3, v1, v2

    if-nez v3, :cond_8e

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_2f
    :goto_2f
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_8a

    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->a:Landroid/graphics/RectF;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundPaddingLeft()I

    move-result v2

    invoke-virtual {p0}, Landroid/widget/TextView;->getExtendedPaddingTop()I

    move-result v3

    int-to-float v4, v2

    invoke-virtual {v0, v8}, Landroid/text/Layout;->getLineLeft(I)F

    move-result v5

    add-float/2addr v4, v5

    iget v5, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->f:F

    sub-float/2addr v4, v5

    invoke-virtual {v0, v8}, Landroid/text/Layout;->getLineTop(I)I

    move-result v5

    add-int/2addr v5, v3

    int-to-float v5, v5

    iget v6, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->g:F

    sub-float/2addr v5, v6

    int-to-float v2, v2

    invoke-virtual {v0, v8}, Landroid/text/Layout;->getLineRight(I)F

    move-result v6

    add-float/2addr v2, v6

    iget v6, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->f:F

    add-float/2addr v2, v6

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v6

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v7

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v0, v8}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v0

    add-int/2addr v0, v3

    int-to-float v0, v0

    iget v3, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->g:F

    add-float/2addr v0, v3

    invoke-virtual {v1, v4, v5, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->e:F

    iget v2, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->e:F

    iget-object v3, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_8a
    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/CounterTextView;->draw(Landroid/graphics/Canvas;)V

    return-void

    :cond_8e
    int-to-float v3, v1

    int-to-float v4, v2

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    neg-int v0, v1

    int-to-float v0, v0

    neg-int v1, v2

    int-to-float v1, v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    goto :goto_2f
.end method

.method protected drawableStateChanged()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->d:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_11

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->isStateful()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p0}, Landroid/view/View;->getDrawableState()[I

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_11
    invoke-super {p0}, Landroid/widget/TextView;->drawableStateChanged()V

    return-void
.end method

.method protected setFrame(IIII)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getLeft()I

    move-result v0

    if-ne v0, p1, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getRight()I

    move-result v0

    if-ne v0, p3, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getTop()I

    move-result v0

    if-ne v0, p2, :cond_18

    invoke-virtual {p0}, Landroid/view/View;->getBottom()I

    move-result v0

    if-eq v0, p4, :cond_1b

    :cond_18
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->c:Z

    :cond_1b
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->setFrame(IIII)Z

    move-result v0

    return v0
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/BubbleTextView;->d:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_a

    invoke-super {p0, p1}, Landroid/widget/TextView;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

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
