.class public final Ljp/co/evangelion/nervagentapps/alarmservice/a;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljp/co/evangelion/nervagentapps/alarmservice/a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a:Ljp/co/evangelion/nervagentapps/alarmservice/a;

    return-void
.end method

.method private static a(Ljp/co/evangelion/nervagentapps/f/a;)Ljava/util/Calendar;
    .registers 11

    const/4 v0, 0x0

    const/4 v1, 0x5

    const/4 v9, 0x1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->a()S

    move-result v4

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->b()S

    move-result v3

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/a;->i()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v5

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v6

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v7

    new-instance v8, Ljava/util/Date;

    invoke-direct {v8}, Ljava/util/Date;-><init>()V

    invoke-virtual {v8, v4}, Ljava/util/Date;->setHours(I)V

    invoke-virtual {v8, v3}, Ljava/util/Date;->setMinutes(I)V

    invoke-virtual {v8, v0}, Ljava/util/Date;->setSeconds(I)V

    invoke-virtual {v7, v8}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    invoke-virtual {v7, v2}, Ljava/util/Calendar;->after(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40

    invoke-virtual {v7, v1, v9}, Ljava/util/Calendar;->add(II)V

    :cond_40
    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/f/a/g;->b()Z

    move-result v2

    if-nez v2, :cond_4f

    move v2, v0

    :goto_47
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/e;->h:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/e;->a()I

    move-result v0

    if-lt v2, v0, :cond_50

    :cond_4f
    return-object v7

    :cond_50
    const/4 v0, 0x7

    invoke-virtual {v7, v0}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-eq v3, v9, :cond_68

    const/4 v0, -0x2

    :goto_58
    add-int/2addr v0, v3

    aget-object v0, v6, v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a/f;->a()Z

    move-result v0

    if-nez v0, :cond_4f

    invoke-virtual {v7, v1, v9}, Ljava/util/Calendar;->add(II)V

    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_47

    :cond_68
    move v0, v1

    goto :goto_58
.end method

.method public static a(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v1, 0x0

    const/high16 v2, 0x10000000

    invoke-static {p0, v1, p1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Landroid/content/Intent;I)Z
    .registers 8

    const/4 v4, 0x0

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/high16 v1, 0x10000000

    invoke-static {p0, v4, p1, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 v2, 0xd

    invoke-virtual {v3, v2, p2}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/Integer;ILjava/lang/String;)Z
    .registers 10

    const/4 v5, 0x0

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/nervagentapps/alarm/AlarmAlertScreen;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "ID"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v2, "SNOOZE"

    invoke-virtual {v1, v2, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "PACKAGE_NAME"

    invoke-virtual {v1, v2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x20000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v5, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v5}, Ljava/util/Date;->setMinutes(I)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/util/Calendar;->setTime(Ljava/util/Date;)V

    const/16 v2, 0xc

    const/4 v4, -0x1

    invoke-virtual {v3, v2, v4}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v0, v5, v2, v3, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;)Z
    .registers 6

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "FUNCTION"

    const-string v3, "ALARM_ALERT"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ID"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    invoke-virtual {v2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/4 v2, 0x0

    const/high16 v3, 0x10000000

    invoke-static {p0, v2, v1, v3}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    const/4 v0, 0x1

    return v0
.end method

.method public static a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;Ljava/lang/String;)Z
    .registers 8

    const/4 v4, 0x0

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->g()Z

    move-result v0

    if-eqz v0, :cond_49

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;

    invoke-direct {v1, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "FUNCTION"

    const-string v3, "ALARM_ALERT"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "ID"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    const-string v3, "PACKAGE_NAME"

    invoke-virtual {v1, v3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v2}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    invoke-static {p0, v4, v1, v2}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {p1}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Ljp/co/evangelion/nervagentapps/f/a;)Ljava/util/Calendar;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v0, v4, v2, v3, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    :goto_47
    const/4 v0, 0x1

    return v0

    :cond_49
    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;)Z

    goto :goto_47
.end method
