.class final Ljp/co/evangelion/nervhome/bz;
.super Landroid/widget/ArrayAdapter;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/UserFolder;

.field private final b:Landroid/view/LayoutInflater;

.field private c:Landroid/graphics/drawable/Drawable;

.field private final d:I

.field private final e:Z


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/UserFolder;Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 5

    const/4 v0, 0x0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bz;->a:Ljp/co/evangelion/nervhome/UserFolder;

    invoke-direct {p0, p2, v0, p3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput v0, p0, Ljp/co/evangelion/nervhome/bz;->d:I

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bz;->e:Z

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bz;->b:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 11

    const/16 v6, 0x60

    const/4 v5, 0x0

    const/4 v4, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    if-nez p2, :cond_53

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bz;->b:Landroid/view/LayoutInflater;

    const v2, 0x7f03000a

    invoke-virtual {v1, v2, p3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    :goto_15
    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    if-nez v1, :cond_28

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v1, v3}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    :cond_28
    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_39

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v4, v4, v6, v6}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_39
    move-object v1, v2

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v5, v3, v5, v5}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bz;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_52

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bz;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_52
    return-object v2

    :cond_53
    move-object v2, p2

    goto :goto_15
.end method
