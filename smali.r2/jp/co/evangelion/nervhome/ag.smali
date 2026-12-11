.class final Ljp/co/evangelion/nervhome/ag;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ag;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ag;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->j(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ag;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b(I)V

    return-void
.end method
