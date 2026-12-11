.class final Ljp/co/evangelion/nervhome/ai;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/Launcher;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/ai;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 8

    const/4 v0, 0x0

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    const-string v2, "android.intent.action.PACKAGE_ADDED"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a5

    :cond_1d
    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v2

    const-string v3, "android.intent.extra.REPLACING"

    invoke-virtual {p2, v3, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v3, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6d

    const-string v3, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_52

    if-nez v0, :cond_4b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    :cond_4b
    :goto_4b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->removeDialog(I)V

    :cond_51
    :goto_51
    return-void

    :cond_52
    if-nez v0, :cond_5e

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    goto :goto_4b

    :cond_5e
    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    goto :goto_4b

    :cond_6d
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const/4 v1, 0x0

    :try_start_74
    invoke-virtual {v0, v2, v1}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :cond_9b

    iget-boolean v0, v0, Landroid/content/pm/ApplicationInfo;->enabled:Z

    if-nez v0, :cond_9b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    :try_end_8c
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_74 .. :try_end_8c} :catch_8d

    goto :goto_51

    :catch_8d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->d(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    goto :goto_51

    :cond_9b
    :try_start_9b
    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/be;->d(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    :try_end_a4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_9b .. :try_end_a4} :catch_8d

    goto :goto_51

    :cond_a5
    const-string v2, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d0

    const-string v1, "android.intent.extra.changed_package_list"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_51

    array-length v2, v1

    if-eqz v2, :cond_51

    :goto_b8
    array-length v2, v1

    if-ge v0, v2, :cond_51

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    aget-object v4, v1, v0

    invoke-virtual {v2, v3, v4}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    aget-object v3, v1, v0

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_b8

    :cond_d0
    const-string v2, "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_51

    const-string v1, "android.intent.extra.changed_package_list"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_51

    array-length v2, v1

    if-eqz v2, :cond_51

    :goto_e3
    array-length v2, v1

    if-ge v0, v2, :cond_51

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->s()Ljp/co/evangelion/nervhome/be;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    aget-object v4, v1, v0

    invoke-virtual {v2, v3, v4}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ai;->a:Ljp/co/evangelion/nervhome/Launcher;

    aget-object v3, v1, v0

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_e3
.end method
