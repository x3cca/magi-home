.class final Ljp/co/evangelion/nervhome/ah;
.super Landroid/database/ContentObserver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ah;->a:Ljp/co/evangelion/nervhome/Launcher;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ah;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->i(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method
