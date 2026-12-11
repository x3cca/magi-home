.class final Ljp/co/evangelion/uniquenumber/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Landroid/os/Handler;

.field final synthetic b:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;Landroid/os/Handler;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/uniquenumber/b;->b:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;

    iput-object p2, p0, Ljp/co/evangelion/uniquenumber/b;->a:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    const-wide/16 v5, 0x1b58

    iget-object v0, p0, Ljp/co/evangelion/uniquenumber/b;->a:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    const-string v4, "uptimeMillis"

    invoke-virtual {v3, v4, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    const-string v4, "delayMillis"

    invoke-virtual {v3, v4, v5, v6}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    invoke-virtual {v0, v3}, Landroid/os/Message;->setData(Landroid/os/Bundle;)V

    iget-object v3, p0, Ljp/co/evangelion/uniquenumber/b;->a:Landroid/os/Handler;

    add-long/2addr v1, v5

    invoke-virtual {v3, v0, v1, v2}, Landroid/os/Handler;->sendMessageAtTime(Landroid/os/Message;J)Z

    const/4 v0, 0x1

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;

    return-void
.end method
