.class final Ljp/co/evangelion/nervagentapps/alarm/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v1

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->b(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)I

    move-result v1

    int-to-long v1, v1

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->c(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Ljava/util/Date;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Date;->getTime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    sub-long v0, v1, v3

    long-to-int v0, v0

    if-ltz v0, :cond_35

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v1

    invoke-static {v1, v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->a(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;I)V

    :cond_34
    :goto_34
    return-void

    :cond_35
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Ljava/util/Timer;

    move-result-object v0

    if-eqz v0, :cond_34

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->d(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)Ljava/util/Timer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/b;->a:Ljp/co/evangelion/nervagentapps/alarm/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/a;->a(Ljp/co/evangelion/nervagentapps/alarm/a;)Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;->e(Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;)V

    goto :goto_34
.end method
