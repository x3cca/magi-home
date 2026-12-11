.class final Ljp/co/evangelion/nervagentapps/alarmservice/c;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/c;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "jp.co.evangelion.nervagentapps.receiver.main_resume"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/c;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/c;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->d(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/c;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->e(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I

    move-result v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarmservice/c;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v2}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->f(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v1, v2}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljava/lang/Integer;ILjava/lang/String;)Z

    :cond_2d
    return-void
.end method
