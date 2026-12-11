.class final Ljp/co/evangelion/storagecounter/c;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/storagecounter/EvaStorageCounterService;

.field private final b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/co/evangelion/storagecounter/EvaStorageCounterService;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/storagecounter/c;->a:Ljp/co/evangelion/storagecounter/EvaStorageCounterService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-string v0, "BroadcastReceiver"

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/c;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/storagecounter/c;->a:Ljp/co/evangelion/storagecounter/EvaStorageCounterService;

    invoke-static {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterService;->a(Ljp/co/evangelion/storagecounter/EvaStorageCounterService;)V

    :cond_11
    return-void
.end method
