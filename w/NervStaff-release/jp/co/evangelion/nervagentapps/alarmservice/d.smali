.class final Ljp/co/evangelion/nervagentapps/alarmservice/d;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/d;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/d;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "AlarmService"

    const-string v1, "AlarmMode Change event, now Talking . "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_f
    return-void

    :cond_10
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/d;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->g(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    goto :goto_f
.end method
