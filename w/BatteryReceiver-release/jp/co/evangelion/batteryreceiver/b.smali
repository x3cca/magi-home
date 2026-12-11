.class final Ljp/co/evangelion/batteryreceiver/b;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

.field private final b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/batteryreceiver/b;->a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-string v0, "BroadcastReceiver"

    iput-object v0, p0, Ljp/co/evangelion/batteryreceiver/b;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    const/16 v0, 0x64

    const/4 v1, 0x0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_14

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/b;->a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

    invoke-static {v3}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V

    :cond_14
    const-string v3, "android.intent.action.USER_PRESENT"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/b;->a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

    invoke-static {v3}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->b(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)V

    :cond_21
    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3e

    const-string v2, "level"

    invoke-virtual {p2, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iget-object v3, p0, Ljp/co/evangelion/batteryreceiver/b;->a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

    invoke-static {v3}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->c(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;)I

    move-result v3

    if-eq v3, v2, :cond_3e

    if-le v2, v0, :cond_3f

    :goto_39
    iget-object v1, p0, Ljp/co/evangelion/batteryreceiver/b;->a:Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;

    invoke-static {v1, v0}, Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;->a(Ljp/co/evangelion/batteryreceiver/BatteryReceiverService;I)V

    :cond_3e
    return-void

    :cond_3f
    if-gez v2, :cond_43

    move v0, v1

    goto :goto_39

    :cond_43
    move v0, v2

    goto :goto_39
.end method
