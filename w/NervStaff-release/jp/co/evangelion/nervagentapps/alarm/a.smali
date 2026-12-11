.class final Ljp/co/evangelion/nervagentapps/alarm/a;
.super Ljava/util/TimerTask;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/a;->a:Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/a;->a:Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    return-object v0
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/a;->a:Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/b;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarm/b;-><init>(Ljp/co/evangelion/nervagentapps/alarm/a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
