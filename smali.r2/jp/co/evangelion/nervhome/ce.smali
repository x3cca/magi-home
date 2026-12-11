.class final Ljp/co/evangelion/nervhome/ce;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;I)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    iput p2, p0, Ljp/co/evangelion/nervhome/ce;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v2, 0x2

    const/4 v1, 0x1

    iget v0, p0, Ljp/co/evangelion/nervhome/ce;->a:I

    if-ne v0, v1, :cond_19

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;I)I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljp/co/evangelion/nervhome/Workspace;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(I)V

    :goto_18
    return-void

    :cond_19
    iget v0, p0, Ljp/co/evangelion/nervhome/ce;->a:I

    if-ne v0, v2, :cond_30

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;I)I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljp/co/evangelion/nervhome/Workspace;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(I)V

    goto :goto_18

    :cond_30
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ce;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljp/co/evangelion/nervhome/Workspace;)I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(I)V

    goto :goto_18
.end method
