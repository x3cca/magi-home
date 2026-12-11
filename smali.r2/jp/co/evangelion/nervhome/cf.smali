.class final Ljp/co/evangelion/nervhome/cf;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/cf;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/cf;->a:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/cf;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljp/co/evangelion/nervhome/Workspace;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(I)V

    return-void
.end method
