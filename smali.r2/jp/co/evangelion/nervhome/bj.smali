.class final Ljp/co/evangelion/nervhome/bj;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;

.field final synthetic b:Ljava/util/ArrayList;

.field final synthetic c:Ljava/util/ArrayList;

.field final synthetic d:Ljp/co/evangelion/nervhome/bi;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/bi;Ljp/co/evangelion/nervhome/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 5

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bj;->d:Ljp/co/evangelion/nervhome/bi;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/bj;->a:Ljp/co/evangelion/nervhome/Launcher;

    iput-object p3, p0, Ljp/co/evangelion/nervhome/bj;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Ljp/co/evangelion/nervhome/bj;->c:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bj;->a:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bj;->b:Ljava/util/ArrayList;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/bj;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    return-void
.end method
