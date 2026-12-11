.class final Ljp/co/evangelion/nervagentapps/c/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/f;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/f;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->a(Ljp/co/evangelion/nervagentapps/c/f;)Z

    move-result v0

    if-nez v0, :cond_9

    :goto_8
    return-void

    :cond_9
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->b(Ljp/co/evangelion/nervagentapps/c/f;)Z

    move-result v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->c(Ljp/co/evangelion/nervagentapps/c/f;)Z

    move-result v0

    if-eqz v0, :cond_35

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->d(Ljp/co/evangelion/nervagentapps/c/f;)V

    :goto_1e
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/c/f;->f(Ljp/co/evangelion/nervagentapps/c/f;)S

    move-result v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/f;->a(Ljp/co/evangelion/nervagentapps/c/f;I)V

    :goto_29
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->j(Ljp/co/evangelion/nervagentapps/c/f;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x32

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_8

    :cond_35
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->e(Ljp/co/evangelion/nervagentapps/c/f;)V

    goto :goto_1e

    :cond_3b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->c(Ljp/co/evangelion/nervagentapps/c/f;)Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->g(Ljp/co/evangelion/nervagentapps/c/f;)V

    :goto_48
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/c/f;->i(Ljp/co/evangelion/nervagentapps/c/f;)S

    move-result v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/c/f;->b(Ljp/co/evangelion/nervagentapps/c/f;I)V

    goto :goto_29

    :cond_54
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/g;->a:Ljp/co/evangelion/nervagentapps/c/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/c/f;->h(Ljp/co/evangelion/nervagentapps/c/f;)V

    goto :goto_48
.end method
