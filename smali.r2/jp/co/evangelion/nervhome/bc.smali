.class final Ljp/co/evangelion/nervhome/bc;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/bb;

.field private b:I


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/bb;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/bb;->d(Ljp/co/evangelion/nervhome/bb;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/bc;->b:I

    return-void
.end method

.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget v0, p0, Ljp/co/evangelion/nervhome/bc;->b:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/bb;->a(Ljp/co/evangelion/nervhome/bb;)I

    move-result v1

    if-ne v0, v1, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/bb;->b(Ljp/co/evangelion/nervhome/bb;)Z

    move-result v0

    if-nez v0, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-virtual {v0}, Landroid/view/View;->performLongClick()Z

    move-result v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bc;->a:Ljp/co/evangelion/nervhome/bb;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/bb;->c(Ljp/co/evangelion/nervhome/bb;)Z

    :cond_2f
    return-void
.end method
