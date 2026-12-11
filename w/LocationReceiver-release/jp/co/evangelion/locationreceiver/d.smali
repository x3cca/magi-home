.class final Ljp/co/evangelion/locationreceiver/d;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

.field private final b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-string v0, "BroadcastReceiver"

    iput-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V

    :cond_13
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.net.conn.CONNECTIVITY_CHANGE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    const-string v0, "networkInfo"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/NetworkInfo;

    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0, v2}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V

    :cond_3e
    :goto_3e
    return-void

    :cond_3f
    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0, v2}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->a(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0, v3}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;Z)Z

    iget-object v0, p0, Ljp/co/evangelion/locationreceiver/d;->a:Ljp/co/evangelion/locationreceiver/LocationReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/locationreceiver/LocationReceiverService;->b(Ljp/co/evangelion/locationreceiver/LocationReceiverService;)V

    goto :goto_3e
.end method
