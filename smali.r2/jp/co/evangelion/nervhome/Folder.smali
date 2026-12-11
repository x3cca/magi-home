.class public Ljp/co/evangelion/nervhome/Folder;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
.implements Ljp/co/evangelion/nervhome/v;


# instance fields
.field protected a:Landroid/widget/AbsListView;

.field protected b:Ljp/co/evangelion/nervhome/r;

.field protected c:Ljp/co/evangelion/nervhome/Launcher;

.field protected d:Landroid/widget/Button;

.field protected e:Ljp/co/evangelion/nervhome/ac;

.field protected f:Ljp/co/evangelion/nervhome/e;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->setAlwaysDrawnWithCacheEnabled(Z)V

    return-void
.end method

.method private a(Ljp/co/evangelion/nervhome/Workspace;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    iget v0, v0, Ljp/co/evangelion/nervhome/ad;->o:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    :goto_b
    return-void

    :cond_c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    iget v0, v0, Ljp/co/evangelion/nervhome/ad;->o:I

    invoke-virtual {p1, v0}, Ljp/co/evangelion/nervhome/Workspace;->d(I)V

    goto :goto_b
.end method


# virtual methods
.method final a()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    check-cast v0, Landroid/widget/BaseAdapter;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public a(Landroid/view/View;Z)V
    .registers 3

    return-void
.end method

.method final a(Landroid/widget/BaseAdapter;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0, p1}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    return-void
.end method

.method a(Ljp/co/evangelion/nervhome/ac;)V
    .registers 4

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->d:Landroid/widget/Button;

    iget-object v1, p1, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/r;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Folder;->b:Ljp/co/evangelion/nervhome/r;

    return-void
.end method

.method final d()Ljp/co/evangelion/nervhome/ac;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    return-object v0
.end method

.method e()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AbsListView;->requestLayout()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/Workspace;)V

    return-void
.end method

.method f()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->g()Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/Workspace;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    return-void
.end method

.method protected onFinishInflate()V
    .registers 2

    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    const v0, 0x7f09002b

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/AbsListView;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    const v0, 0x7f09002a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->d:Landroid/widget/Button;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->d:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->d:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    if-eqz p2, :cond_15

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :try_start_10
    iget-object v2, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V
    :try_end_15
    .catch Ljava/lang/NoSuchMethodError; {:try_start_10 .. :try_end_15} :catch_1d

    :cond_15
    :goto_15
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Intent;)V

    return-void

    :catch_1d
    move-exception v1

    goto :goto_15
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 9

    const/4 v1, 0x1

    invoke-virtual {p2}, Landroid/view/View;->isInTouchMode()Z

    move-result v0

    if-nez v0, :cond_9

    const/4 v0, 0x0

    :goto_8
    return v0

    :cond_9
    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Folder;->b:Ljp/co/evangelion/nervhome/r;

    invoke-interface {v2, p2, p0, v0, v1}, Ljp/co/evangelion/nervhome/r;->a(Landroid/view/View;Ljp/co/evangelion/nervhome/v;Ljava/lang/Object;I)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2, p0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->f:Ljp/co/evangelion/nervhome/e;

    move v0, v1

    goto :goto_8
.end method

.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ac;)V

    const/4 v0, 0x1

    return v0
.end method
