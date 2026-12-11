.class public final Ljp/co/evangelion/nervhome/extended/drawer/a;
.super Landroid/support/v4/view/i;


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Ljava/util/List;

.field private final c:Landroid/widget/AdapterView$OnItemClickListener;

.field private final d:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private e:I

.field private final f:Ljava/util/List;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/widget/AdapterView$OnItemClickListener;Landroid/widget/AdapterView$OnItemLongClickListener;)V
    .registers 5

    invoke-direct {p0}, Landroid/support/v4/view/i;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->a:Landroid/content/Context;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->c:Landroid/widget/AdapterView$OnItemClickListener;

    iput-object p3, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->d:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->e:I

    return v0
.end method

.method public final a(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .registers 10

    const/4 v6, 0x0

    check-cast p1, Landroid/support/v4/view/ViewPager;

    new-instance v1, Landroid/widget/GridView;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->a:Landroid/content/Context;

    invoke-direct {v1, v0}, Landroid/widget/GridView;-><init>(Landroid/content/Context;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->c:Landroid/widget/AdapterView$OnItemClickListener;

    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->d:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v1, v0}, Landroid/widget/AdapterView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setNumColumns(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    mul-int/lit8 v2, p2, 0x14

    sub-int/2addr v0, v2

    const/16 v3, 0x14

    if-ge v3, v0, :cond_48

    add-int/lit8 v0, v2, 0x14

    :goto_27
    new-instance v3, Ljp/co/evangelion/nervhome/extended/drawer/b;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->a:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    invoke-interface {v5, v2, v0}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    new-array v2, v6, [Ljp/co/evangelion/nervhome/e;

    invoke-interface {v0, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljp/co/evangelion/nervhome/e;

    invoke-direct {v3, v4, v0}, Ljp/co/evangelion/nervhome/extended/drawer/b;-><init>(Landroid/content/Context;[Ljp/co/evangelion/nervhome/e;)V

    invoke-virtual {v1, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-object v1

    :cond_48
    add-int/2addr v0, v2

    goto :goto_27
.end method

.method public final a(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .registers 5

    check-cast p1, Landroid/support/v4/view/ViewPager;

    check-cast p3, Landroid/view/View;

    invoke-virtual {p1, p3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-void
.end method

.method public final a(Ljava/util/List;)V
    .registers 10

    const/4 v3, 0x0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    if-nez v0, :cond_3d

    iput v3, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->e:I

    move v2, v3

    :goto_a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    move v4, v3

    :goto_11
    if-ge v4, v5, :cond_58

    mul-int/lit8 v6, v4, 0x14

    sub-int v0, v2, v6

    if-ltz v0, :cond_58

    const/16 v1, 0x14

    if-ge v1, v0, :cond_55

    add-int/lit8 v0, v6, 0x14

    move v1, v0

    :goto_20
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/extended/drawer/b;

    iget-object v7, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    invoke-interface {v7, v6, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    new-array v6, v3, [Ljp/co/evangelion/nervhome/e;

    invoke-interface {v1, v6}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/drawer/b;->a([Ljp/co/evangelion/nervhome/e;)V

    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_11

    :cond_3d
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/lit8 v1, v0, 0x14

    if-nez v1, :cond_4d

    div-int/lit8 v1, v0, 0x14

    iput v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->e:I

    move v2, v0

    goto :goto_a

    :cond_4d
    div-int/lit8 v1, v0, 0x14

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->e:I

    move v2, v0

    goto :goto_a

    :cond_55
    add-int/2addr v0, v6

    move v1, v0

    goto :goto_20

    :cond_58
    invoke-virtual {p0}, Landroid/support/v4/view/i;->b()V

    return-void
.end method

.method public final a(Landroid/view/View;Ljava/lang/Object;)Z
    .registers 4

    if-ne p1, p2, :cond_4

    const/4 v0, 0x1

    :goto_3
    return v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_3
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, v2, :cond_1d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/a;->f:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/extended/drawer/b;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c

    :cond_1d
    return-void
.end method
