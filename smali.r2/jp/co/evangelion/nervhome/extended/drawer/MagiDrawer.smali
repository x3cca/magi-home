.class public Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Landroid/support/v4/view/ac;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemLongClickListener;
.implements Ljp/co/evangelion/nervhome/v;
.implements Ljp/co/evangelion/nervhome/w;


# instance fields
.field private a:Ljp/co/evangelion/nervhome/r;

.field private b:Landroid/view/ViewGroup;

.field private c:Ljp/co/evangelion/nervhome/Launcher;

.field private d:Z

.field private e:Ljp/co/evangelion/nervhome/f;

.field private f:Ljp/co/evangelion/nervhome/extended/drawer/d;

.field private final g:Landroid/support/v4/view/ViewPager;

.field private final h:Ljp/co/evangelion/nervhome/extended/drawer/a;

.field private final i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v0, -0x1000000

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v0, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    invoke-direct {v0, p1}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/16 v2, 0x1a

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x6

    iput v1, v0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/support/v4/view/ViewPager;

    invoke-direct {v0, p1}, Landroid/support/v4/view/ViewPager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->c()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0, p0}, Landroid/support/v4/view/ViewPager;->a(Landroid/support/v4/view/ac;)V

    new-instance v0, Ljp/co/evangelion/nervhome/extended/drawer/a;

    invoke-direct {v0, p1, p0, p0}, Ljp/co/evangelion/nervhome/extended/drawer/a;-><init>(Landroid/content/Context;Landroid/widget/AdapterView$OnItemClickListener;Landroid/widget/AdapterView$OnItemLongClickListener;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->h:Ljp/co/evangelion/nervhome/extended/drawer/a;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->h:Ljp/co/evangelion/nervhome/extended/drawer/a;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->a(Landroid/support/v4/view/i;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->d:Z

    return v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Landroid/view/ViewGroup;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->b:Landroid/view/ViewGroup;

    return-object v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Ljp/co/evangelion/nervhome/extended/drawer/a;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->h:Ljp/co/evangelion/nervhome/extended/drawer/a;

    return-object v0
.end method

.method static synthetic d(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    return-object v0
.end method

.method static synthetic e(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Landroid/support/v4/view/ViewPager;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->g:Landroid/support/v4/view/ViewPager;

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 2

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->b:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->k()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->h:Ljp/co/evangelion/nervhome/extended/drawer/a;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/extended/drawer/a;->c()V

    return-void
.end method

.method public final a(I)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->a(I)V

    return-void
.end method

.method public final a(IF)V
    .registers 3

    return-void
.end method

.method public final a(Landroid/view/View;Z)V
    .registers 3

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c:Ljp/co/evangelion/nervhome/Launcher;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/f;)V
    .registers 5

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e:Ljp/co/evangelion/nervhome/f;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->f:Ljp/co/evangelion/nervhome/extended/drawer/d;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->unregisterDataSetObserver(Landroid/database/DataSetObserver;)V

    :cond_c
    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e:Ljp/co/evangelion/nervhome/f;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e:Ljp/co/evangelion/nervhome/f;

    if-eqz v0, :cond_37

    new-instance v0, Ljp/co/evangelion/nervhome/extended/drawer/d;

    invoke-direct {v0, p0, v2}, Ljp/co/evangelion/nervhome/extended/drawer/d;-><init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->f:Ljp/co/evangelion/nervhome/extended/drawer/d;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e:Ljp/co/evangelion/nervhome/f;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->f:Ljp/co/evangelion/nervhome/extended/drawer/d;

    invoke-virtual {v0, v1}, Landroid/widget/BaseAdapter;->registerDataSetObserver(Landroid/database/DataSetObserver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->h:Ljp/co/evangelion/nervhome/extended/drawer/a;

    sget-object v1, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/drawer/a;->a(Ljava/util/List;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    sget-object v1, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    div-int/lit8 v1, v1, 0x14

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->b(I)V

    :goto_36
    return-void

    :cond_37
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->i:Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->b(I)V

    goto :goto_36
.end method

.method public final a(Ljp/co/evangelion/nervhome/r;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->a:Ljp/co/evangelion/nervhome/r;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->a:Ljp/co/evangelion/nervhome/r;

    check-cast v0, Landroid/view/ViewGroup;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->b:Landroid/view/ViewGroup;

    return-void
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->b:Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public final b(I)V
    .registers 2

    return-void
.end method

.method protected onAnimationEnd()V
    .registers 2

    new-instance v0, Ljp/co/evangelion/nervhome/extended/drawer/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/extended/drawer/c;-><init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 8

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    invoke-interface {v0, p3}, Landroid/widget/Adapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Intent;)V

    return-void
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

    new-instance v2, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v2, v0}, Ljp/co/evangelion/nervhome/e;-><init>(Ljp/co/evangelion/nervhome/e;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->a:Ljp/co/evangelion/nervhome/r;

    invoke-interface {v0, p2, p0, v2, v1}, Ljp/co/evangelion/nervhome/r;->a(Landroid/view/View;Ljp/co/evangelion/nervhome/v;Ljava/lang/Object;I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->e()V

    move v0, v1

    goto :goto_8
.end method
