.class public Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;
.super Landroid/content/BroadcastReceiver;


# static fields
.field private static a:Ljp/co/evangelion/nervagentapps/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervagentapps.receiver.main_resume"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    const/high16 v2, 0x10000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    :try_start_e
    invoke-virtual {v0}, Landroid/app/PendingIntent;->send()V
    :try_end_11
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_e .. :try_end_11} :catch_12

    :goto_11
    return-void

    :catch_12
    move-exception v0

    const-string v1, "IntentReceive"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Canceled : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_11
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)V
    .registers 8

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v2, Landroid/app/Notification;

    const v3, 0x7f0200e3

    const-wide/16 v4, 0x0

    invoke-direct {v2, v3, p1, v4, v5}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    new-instance v3, Landroid/content/Intent;

    const-class v4, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "FUNCTION"

    const-string v5, "ALARM_NOTIFY"

    invoke-virtual {v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/4 v4, 0x0

    const/high16 v5, 0x8000000

    invoke-static {p0, v4, v3, v5}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    const/high16 v4, 0x7f080000

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, p0, v1, p1, v3}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    iget v1, v2, Landroid/app/Notification;->flags:I

    or-int/lit8 v1, v1, 0x2

    iput v1, v2, Landroid/app/Notification;->flags:I

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public static a(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 1

    sput-object p0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .registers 3

    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    const/high16 v4, 0x10000000

    const/4 v3, -0x1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FUNCTION"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "jp.co.evangelion.nervagentapps.intent.change_screen"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_52

    const-string v0, "CAHNGE_SCREEN"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    sget-object v0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    if-eqz v0, :cond_36

    const-string v0, "alarm"

    const-string v1, "screen"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    sget-object v0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->j:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    :cond_36
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/co/evangelion/nervagentapps/NervStaffActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "FUNCTION"

    const-string v2, "CAHNGE_SCREEN"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "screen"

    const-string v2, "alarm"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :cond_51
    :goto_51
    return-void

    :cond_52
    const-string v0, "ALARM_ALERT"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9b

    const-string v0, "IntentReceive"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ALARM_ALERT:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/content/Intent;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/co/evangelion/nervagentapps/alarmservice/AlarmService;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ID"

    const-string v2, "ID"

    const/4 v3, 0x0

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "PACKAGE_NAME"

    const-string v2, "PACKAGE_NAME"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p2}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_51

    :cond_9b
    const-string v0, "MSG_NOTIFY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e8

    sget-object v0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    if-eqz v0, :cond_c7

    const-string v0, "CONTACT_ID"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-eq v0, v3, :cond_c7

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    if-eqz v0, :cond_c7

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->d()Ljp/co/evangelion/nervagentapps/f/e;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/e;->b(Ljp/co/evangelion/nervagentapps/f/f;)V

    sget-object v0, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->c:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    :cond_c7
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ljp/co/evangelion/nervagentapps/NervStaffActivity;

    invoke-direct {v0, p1, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "FUNCTION"

    const-string v2, "MSG_NOTIFY"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "CONTACT_ID"

    const-string v2, "CONTACT_ID"

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {v0, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_51

    :cond_e8
    const-string v0, "ALARM_NOTIFY"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_100

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarmservice/h;->a()Z

    move-result v0

    if-eqz v0, :cond_fb

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->a(Landroid/content/Context;)V

    goto/16 :goto_51

    :cond_fb
    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;->b(Landroid/content/Context;)V

    goto/16 :goto_51

    :cond_100
    const-string v0, "IntentReceive"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown param : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_51
.end method
