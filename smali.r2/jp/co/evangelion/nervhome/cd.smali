.class final Ljp/co/evangelion/nervhome/cd;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/cd;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/cd;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;)Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/cd;->a:Ljp/co/evangelion/nervhome/Workspace;

    iget v1, v1, Ljp/co/evangelion/nervhome/Workspace;->c:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/cd;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->b(Ljp/co/evangelion/nervhome/Workspace;)Z

    return-void
.end method
