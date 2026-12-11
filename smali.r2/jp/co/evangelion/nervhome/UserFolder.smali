.class public Ljp/co/evangelion/nervhome/UserFolder;
.super Ljp/co/evangelion/nervhome/Folder;

# interfaces
.implements Ljp/co/evangelion/nervhome/x;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/Folder;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static a(Landroid/content/Context;)Ljp/co/evangelion/nervhome/UserFolder;
    .registers 4

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f03001a

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/UserFolder;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/view/View;Z)V
    .registers 5

    if-eqz p2, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    check-cast v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->f:Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->remove(Ljava/lang/Object;)V

    :cond_f
    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/ac;)V
    .registers 5

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/ac;)V

    new-instance v0, Ljp/co/evangelion/nervhome/bz;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    check-cast p1, Ljp/co/evangelion/nervhome/ca;

    iget-object v2, p1, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    invoke-direct {v0, p0, v1, v2}, Ljp/co/evangelion/nervhome/bz;-><init>(Ljp/co/evangelion/nervhome/UserFolder;Landroid/content/Context;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Folder;->a(Landroid/widget/BaseAdapter;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 14

    const/4 v4, 0x0

    move-object v1, p6

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    check-cast v0, Landroid/widget/ArrayAdapter;

    check-cast p6, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v0, p6}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    iget-wide v2, v2, Ljp/co/evangelion/nervhome/ad;->l:J

    move v5, v4

    move v6, v4

    invoke-static/range {v0 .. v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    return-void
.end method

.method public final a(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    check-cast p1, Ljp/co/evangelion/nervhome/ad;

    iget v1, p1, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v1, :cond_9

    if-ne v1, v0, :cond_14

    :cond_9
    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    iget-wide v3, v3, Ljp/co/evangelion/nervhome/ad;->l:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_14

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method

.method final e()V
    .registers 1

    invoke-super {p0}, Ljp/co/evangelion/nervhome/Folder;->e()V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method
