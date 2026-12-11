.class final Ljp/co/evangelion/nervhome/extended/drawer/d;
.super Landroid/database/DataSetObserver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/extended/drawer/d;-><init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)V

    return-void
.end method


# virtual methods
.method public final onChanged()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Ljp/co/evangelion/nervhome/extended/drawer/a;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/drawer/a;->a(Ljava/util/List;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->c(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Ljp/co/evangelion/nervhome/extended/drawer/a;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/extended/drawer/a;->a()I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->d(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerIndicator;->b(I)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eqz v1, :cond_44

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Landroid/support/v4/view/ViewPager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/support/v4/view/ViewPager;->b()I

    move-result v1

    if-gt v0, v1, :cond_3f

    if-lez v1, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->e(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Landroid/support/v4/view/ViewPager;

    move-result-object v0

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->a(I)V

    :cond_3f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/d;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_44
    return-void
.end method
