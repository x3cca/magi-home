.class final Ljp/co/evangelion/nervhome/av;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/av;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/Launcher;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/av;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/av;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    return-void
.end method
