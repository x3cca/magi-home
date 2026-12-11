.class final Ljp/co/evangelion/nervhome/an;
.super Landroid/os/Handler;

# interfaces
.implements Landroid/os/MessageQueue$IdleHandler;


# instance fields
.field public a:Z

.field private final b:Ljava/util/ArrayList;

.field private final c:Ljava/util/LinkedList;

.field private final d:Ljp/co/evangelion/nervhome/f;

.field private final e:Ljava/lang/ref/WeakReference;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljp/co/evangelion/nervhome/f;)V
    .registers 10

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/an;->a:Z

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/an;->e:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/an;->b:Ljava/util/ArrayList;

    iput-object p4, p0, Ljp/co/evangelion/nervhome/an;->d:Ljp/co/evangelion/nervhome/f;

    invoke-static {p1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v3

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/an;->c:Ljava/util/LinkedList;

    move v1, v0

    :goto_25
    if-ge v1, v3, :cond_40

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/bd;

    iget v4, v0, Ljp/co/evangelion/nervhome/ad;->o:I

    if-ne v4, v2, :cond_3a

    iget-object v4, p0, Ljp/co/evangelion/nervhome/an;->c:Ljava/util/LinkedList;

    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->addFirst(Ljava/lang/Object;)V

    :goto_36
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_25

    :cond_3a
    iget-object v4, p0, Ljp/co/evangelion/nervhome/an;->c:Ljava/util/LinkedList;

    invoke-virtual {v4, v0}, Ljava/util/LinkedList;->addLast(Ljava/lang/Object;)V

    goto :goto_36

    :cond_40
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/an;->b:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {p0, v0, v1, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    return-void
.end method

.method public final c()V
    .registers 2

    invoke-static {}, Landroid/os/Looper;->myQueue()Landroid/os/MessageQueue;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/os/MessageQueue;->addIdleHandler(Landroid/os/MessageQueue$IdleHandler;)V

    return-void
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/an;->e:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/Launcher;

    if-eqz v0, :cond_e

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/an;->a:Z

    if-eqz v1, :cond_f

    :cond_e
    :goto_e
    return-void

    :cond_f
    iget v1, p1, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_2c

    goto :goto_e

    :pswitch_15
    iget-object v1, p0, Ljp/co/evangelion/nervhome/an;->b:Ljava/util/ArrayList;

    iget v2, p1, Landroid/os/Message;->arg1:I

    iget v3, p1, Landroid/os/Message;->arg2:I

    invoke-static {v0, p0, v1, v2, v3}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljava/util/ArrayList;II)V

    goto :goto_e

    :pswitch_1f
    iget-object v1, p0, Ljp/co/evangelion/nervhome/an;->d:Ljp/co/evangelion/nervhome/f;

    invoke-static {v0, p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljp/co/evangelion/nervhome/f;)V

    goto :goto_e

    :pswitch_25
    iget-object v1, p0, Ljp/co/evangelion/nervhome/an;->c:Ljava/util/LinkedList;

    invoke-static {v0, p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljava/util/LinkedList;)V

    goto :goto_e

    nop

    :pswitch_data_2c
    .packed-switch 0x1
        :pswitch_15
        :pswitch_25
        :pswitch_1f
    .end packed-switch
.end method

.method public final queueIdle()Z
    .registers 2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    const/4 v0, 0x0

    return v0
.end method
