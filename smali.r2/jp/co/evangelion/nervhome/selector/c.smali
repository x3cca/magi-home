.class final Ljp/co/evangelion/nervhome/selector/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/a/j;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    const/4 v0, -0x8

    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/selector/a/d;->a(Landroid/content/res/Resources;)Ljp/co/evangelion/nervhome/selector/a/d;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    return-void
.end method

.method public final a(II)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    invoke-virtual {v0, p1, p2}, Ljp/co/evangelion/nervhome/selector/a/d;->a(II)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d:Ljp/co/evangelion/nervhome/selector/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/selector/b;->z()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    if-nez v0, :cond_22

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    new-instance v1, Ljp/co/evangelion/nervhome/selector/d;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/selector/d;-><init>(Ljp/co/evangelion/nervhome/selector/c;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_22
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)Z

    return-void
.end method
