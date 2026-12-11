.class final Ljp/co/evangelion/nervagentapps/alarmservice/f;
.super Ljava/util/TimerTask;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/f;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarmservice/f;)Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/f;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    return-object v0
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/f;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->i(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarmservice/g;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarmservice/g;-><init>(Ljp/co/evangelion/nervagentapps/alarmservice/f;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
