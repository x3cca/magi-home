.class final Ljp/co/evangelion/nervhome/selector/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/selector/c;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/c;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/d;->a:Ljp/co/evangelion/nervhome/selector/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/d;->a:Ljp/co/evangelion/nervhome/selector/c;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    new-instance v1, Ljp/co/evangelion/nervhome/selector/a/c;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/d;->a:Ljp/co/evangelion/nervhome/selector/c;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervhome/selector/a/c;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/d;->a:Ljp/co/evangelion/nervhome/selector/c;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/d;->a:Ljp/co/evangelion/nervhome/selector/c;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/selector/c;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method
