.class final Ljp/co/evangelion/cpucounter/c;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/cpucounter/EvaCPUService;

.field private final b:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljp/co/evangelion/cpucounter/EvaCPUService;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/cpucounter/c;->a:Ljp/co/evangelion/cpucounter/EvaCPUService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const-string v0, "BroadcastReceiver"

    iput-object v0, p0, Ljp/co/evangelion/cpucounter/c;->b:Ljava/lang/String;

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

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/c;->a:Ljp/co/evangelion/cpucounter/EvaCPUService;

    invoke-static {v0}, Ljp/co/evangelion/cpucounter/EvaCPUService;->a(Ljp/co/evangelion/cpucounter/EvaCPUService;)V

    :cond_11
    return-void
.end method
