.class final Ljp/co/evangelion/nervhome/q;
.super Landroid/view/View;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/DesktopIndicator;

.field private final b:Landroid/graphics/drawable/Drawable;

.field private final c:Landroid/graphics/drawable/Drawable;

.field private final d:Landroid/graphics/drawable/Drawable;

.field private e:Z


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/DesktopIndicator;Landroid/content/Context;)V
    .registers 7

    const/4 v3, 0x0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/q;->a:Ljp/co/evangelion/nervhome/DesktopIndicator;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v0, 0x7f0200c3

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    new-instance v2, Ljp/co/evangelion/nervhome/z;

    invoke-direct {v2, v0}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/nervhome/q;->c:Landroid/graphics/drawable/Drawable;

    new-instance v2, Ljp/co/evangelion/nervhome/z;

    invoke-direct {v2, v0}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v2, p0, Ljp/co/evangelion/nervhome/q;->d:Landroid/graphics/drawable/Drawable;

    const v0, 0x7f0200c4

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    new-instance v1, Ljp/co/evangelion/nervhome/z;

    invoke-virtual {v0}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    invoke-direct {v1, v0}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/q;->b:Landroid/graphics/drawable/Drawable;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/q;->b:Landroid/graphics/drawable/Drawable;

    const/16 v1, 0x2b7

    const/16 v2, 0xc

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void
.end method


# virtual methods
.method public final a(I)V
    .registers 8

    const/16 v5, 0xb

    const/4 v4, 0x1

    add-int/lit8 v0, p1, -0x6

    const/16 v1, 0x253

    if-ge v1, v0, :cond_1c

    add-int/lit16 v1, v0, -0x2b7

    iput-boolean v4, p0, Ljp/co/evangelion/nervhome/q;->e:Z

    iget-object v2, p0, Ljp/co/evangelion/nervhome/q;->d:Landroid/graphics/drawable/Drawable;

    add-int/lit8 v3, v1, 0x71

    invoke-virtual {v2, v1, v4, v3, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :goto_14
    iget-object v1, p0, Ljp/co/evangelion/nervhome/q;->c:Landroid/graphics/drawable/Drawable;

    add-int/lit8 v2, v0, 0x71

    invoke-virtual {v1, v0, v4, v2, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-void

    :cond_1c
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/q;->e:Z

    goto :goto_14
.end method

.method public final draw(Landroid/graphics/Canvas;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/q;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/q;->e:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/q;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/q;->b:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
