.class public Ljp/co/evangelion/nervagentapps/receiver/BootReceive;
.super Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/f/b;-><init>()V

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/f/b;->a(Landroid/content/Context;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljp/co/evangelion/nervagentapps/f/f;

    invoke-direct {v1}, Ljp/co/evangelion/nervagentapps/f/f;-><init>()V

    const-string v2, "contents.ini"

    const-string v4, "PROFILE"

    const-string v5, "CONTACT_NO"

    const-string v6, ""

    invoke-static {p1, v2, v4, v5, v6}, Ljp/co/evangelion/nervagentapps/a/d;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/f;->i(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/f;->f(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/b;->c()[Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v4

    const/4 v0, 0x0

    move v1, v0

    :goto_31
    array-length v0, v4

    if-lt v1, v0, :cond_35

    return-void

    :cond_35
    aget-object v5, v4, v1

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v6

    const/4 v2, 0x0

    if-eqz v6, :cond_4d

    const/4 v0, -0x1

    iget v7, v6, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    if-eq v0, v7, :cond_4d

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_47
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_55

    :cond_4d
    move-object v0, v2

    :goto_4e
    invoke-static {p1, v5, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;Ljava/lang/String;)Z

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_31

    :cond_55
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v8

    iget v9, v6, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    if-ne v8, v9, :cond_47

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    goto :goto_4e
.end method
