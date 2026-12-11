.class final Ljp/co/evangelion/nervhome/aj;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/aj;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/Launcher;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/aj;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aj;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->c()V

    return-void
.end method
