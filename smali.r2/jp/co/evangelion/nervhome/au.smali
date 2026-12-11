.class final Ljp/co/evangelion/nervhome/au;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/aq;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/aq;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/au;->a:Ljp/co/evangelion/nervhome/aq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/au;->a:Ljp/co/evangelion/nervhome/aq;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/aq;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->o()V

    return-void
.end method
