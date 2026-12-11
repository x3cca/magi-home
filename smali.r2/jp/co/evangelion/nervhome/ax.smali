.class final Ljp/co/evangelion/nervhome/ax;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/ListAdapter;


# instance fields
.field final synthetic a:Ljava/util/List;

.field final synthetic b:Ljp/co/evangelion/nervhome/aw;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/aw;Ljava/util/List;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ax;->b:Ljp/co/evangelion/nervhome/aw;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/ax;->a:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final areAllItemsEnabled()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final getCount()I
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ax;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ax;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getItemViewType(I)I
    .registers 3

    const/4 v0, 0x0

    return v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    const/4 v4, 0x0

    if-nez p2, :cond_3d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ax;->b:Ljp/co/evangelion/nervhome/aw;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/aw;->a(Ljp/co/evangelion/nervhome/aw;)Ljp/co/evangelion/nervhome/Launcher;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f030001

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    :goto_15
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ax;->a:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ay;

    move-object v1, v2

    check-cast v1, Landroid/widget/TextView;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/ay;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ax;->b:Ljp/co/evangelion/nervhome/aw;

    invoke-static {v3}, Ljp/co/evangelion/nervhome/aw;->a(Ljp/co/evangelion/nervhome/aw;)Ljp/co/evangelion/nervhome/Launcher;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/ay;->b()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {v1, v0, v4, v4, v4}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v2

    :cond_3d
    move-object v2, p2

    goto :goto_15
.end method

.method public final getViewTypeCount()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final hasStableIds()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final isEmpty()Z
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ax;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public final isEnabled(I)Z
    .registers 3

    const/4 v0, 0x1

    return v0
.end method

.method public final registerDataSetObserver(Landroid/database/DataSetObserver;)V
    .registers 2

    return-void
.end method

.method public final unregisterDataSetObserver(Landroid/database/DataSetObserver;)V
    .registers 2

    return-void
.end method
