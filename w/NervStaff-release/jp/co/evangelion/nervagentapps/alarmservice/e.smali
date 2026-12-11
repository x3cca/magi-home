.class final Ljp/co/evangelion/nervagentapps/alarmservice/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarmservice/e;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarmservice/e;->a:Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;->h(Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;)V

    return-void
.end method
