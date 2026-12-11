.class final Ljp/co/evangelion/nervhome/extended/drawer/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/c;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/c;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->a(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/c;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_e
    return-void

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/c;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;->b(Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;)Landroid/view/ViewGroup;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/drawer/c;->a:Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    goto :goto_e
.end method
