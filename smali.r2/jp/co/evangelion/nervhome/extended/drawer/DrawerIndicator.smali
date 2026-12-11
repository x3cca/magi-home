.class public Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;
.super Landroid/view/View;


# instance fields
.field private final a:Landroid/graphics/drawable/Drawable;

.field private final b:Landroid/graphics/drawable/Drawable;

.field private c:I

.field private d:I

.field private e:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0200af

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->a:Landroid/graphics/drawable/Drawable;

    const v1, 0x7f0200b0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->b:Landroid/graphics/drawable/Drawable;

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->e:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(I)V
    .registers 3

    iput p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->c:I

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->c:I

    mul-int/lit8 v0, v0, 0x1a

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0xf

    rsub-int v0, v0, 0x168

    iput v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->d:I

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->d:I

    if-gez v0, :cond_15

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->d:I

    :cond_15
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    const/4 v1, 0x0

    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->d:I

    move v2, v0

    move v0, v1

    :goto_8
    iget v3, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->c:I

    if-ge v0, v3, :cond_24

    iget v3, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->e:I

    if-ne v0, v3, :cond_21

    iget-object v3, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->b:Landroid/graphics/drawable/Drawable;

    :goto_12
    add-int/lit8 v4, v2, 0x1a

    const/16 v5, 0x1a

    invoke-virtual {v3, v2, v1, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {v3, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v2, v2, 0x29

    add-int/lit8 v0, v0, 0x1

    goto :goto_8

    :cond_21
    iget-object v3, p0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->a:Landroid/graphics/drawable/Drawable;

    goto :goto_12

    :cond_24
    return-void
.end method
