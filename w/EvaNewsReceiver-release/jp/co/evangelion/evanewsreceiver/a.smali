.class final Ljp/co/evangelion/evanewsreceiver/a;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "news"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "jp.co.evangelion.evanewsreceiver.EVA_NEWS_NEXT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_62

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)Ljp/co/evangelion/evanewsreceiver/b;

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->b()Z

    move-result v0

    if-nez v0, :cond_42

    :cond_24
    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    new-instance v1, Ljp/co/evangelion/evanewsreceiver/b;

    iget-object v2, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-virtual {v2}, Landroid/content/ContextWrapper;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/co/evangelion/evanewsreceiver/b;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;Ljp/co/evangelion/evanewsreceiver/b;)Ljp/co/evangelion/evanewsreceiver/b;

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)Ljp/co/evangelion/evanewsreceiver/b;

    invoke-static {}, Ljp/co/evangelion/evanewsreceiver/b;->a()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(I)I

    :cond_42
    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)I

    move-result v0

    if-lez v0, :cond_61

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    iget-object v1, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v1}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->b(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)I

    move-result v1

    add-int/lit8 v1, v1, -0xa

    invoke-static {v0, v1}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->a(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;I)I

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->c(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->d(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V

    :cond_61
    :goto_61
    return-void

    :cond_62
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->e(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-static {v0}, Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;->f(Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;)V

    iget-object v0, p0, Ljp/co/evangelion/evanewsreceiver/a;->a:Ljp/co/evangelion/evanewsreceiver/EvaNewsReceiverService;

    invoke-virtual {v0}, Landroid/app/Service;->stopSelf()V

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    goto :goto_61
.end method
