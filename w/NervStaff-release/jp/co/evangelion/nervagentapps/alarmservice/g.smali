.class final Ljp/co/evangelion/nervagentapps/alarmservice/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/f;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/f;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/g;->a:Ljp/co/evangelion/nervagentapps/alarmservice/f;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/g;->a:Ljp/co/evangelion/nervagentapps/alarmservice/f;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/f;->a(Ljp/co/evangelion/nervagentapps/alarmservice/f;)Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->b(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    return-void
.end method
