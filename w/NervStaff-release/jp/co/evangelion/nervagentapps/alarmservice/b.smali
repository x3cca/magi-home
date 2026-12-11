.class final Ljp/co/evangelion/nervagentapps/alarmservice/b;
.super Landroid/telephony/PhoneStateListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCallStateChanged(ILjava/lang/String;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I

    move-result v0

    if-ne v0, p1, :cond_9

    :goto_8
    return-void

    :cond_9
    const/4 v0, 0x2

    if-eq p1, v0, :cond_f

    const/4 v0, 0x1

    if-ne p1, v0, :cond_22

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)I

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    :cond_1c
    :goto_1c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0, p1}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->a(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;I)V

    goto :goto_8

    :cond_22
    if-nez p1, :cond_1c

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/b;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->c(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    goto :goto_1c
.end method
