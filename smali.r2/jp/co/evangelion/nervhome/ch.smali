.class final Ljp/co/evangelion/nervhome/ch;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ch;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ch;->a:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->s()V

    return-void
.end method
