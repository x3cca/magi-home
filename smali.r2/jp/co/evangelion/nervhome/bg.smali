.class final Ljp/co/evangelion/nervhome/bg;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/be;

.field private final b:Ljava/lang/ref/WeakReference;

.field private volatile c:Z

.field private volatile d:Z

.field private final e:Z

.field private final f:I


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/be;Ljp/co/evangelion/nervhome/Launcher;Z)V
    .registers 5

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bg;->a:Ljp/co/evangelion/nervhome/be;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p3, p0, Ljp/co/evangelion/nervhome/bg;->e:Z

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bg;->b:Ljava/lang/ref/WeakReference;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->d:Z

    invoke-static {}, Ljp/co/evangelion/nervhome/be;->e()Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->getAndIncrement()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/bg;->f:I

    return-void
.end method


# virtual methods
.method final a()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    return-void
.end method

.method final b()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->d:Z

    return v0
.end method

.method public final run()V
    .registers 12

    const/4 v4, 0x1

    const/4 v2, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->e:Z

    if-eqz v0, :cond_66

    move v0, v2

    :goto_7
    invoke-static {v0}, Landroid/os/Process;->setThreadPriority(I)V

    new-instance v1, Landroid/content/Intent;

    const-string v0, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bg;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    invoke-virtual {v6, v1, v2}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_6c

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    if-nez v1, :cond_6c

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v8

    sget-object v9, Ljp/co/evangelion/nervhome/be;->b:Ljp/co/evangelion/nervhome/f;

    new-instance v3, Ljp/co/evangelion/nervhome/bh;

    invoke-direct {v3, v9, v4}, Ljp/co/evangelion/nervhome/bh;-><init>(Ljp/co/evangelion/nervhome/f;Z)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bg;->a:Ljp/co/evangelion/nervhome/be;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/be;)Ljava/util/HashMap;

    move-result-object v10

    move v5, v2

    :goto_3f
    if-ge v5, v8, :cond_69

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    if-nez v1, :cond_69

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ResolveInfo;

    invoke-static {v6, v10, v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljava/util/HashMap;Landroid/content/pm/ResolveInfo;Landroid/content/Context;)Ljp/co/evangelion/nervhome/e;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljp/co/evangelion/nervhome/bh;->a(Ljp/co/evangelion/nervhome/e;)Z

    move-result v1

    if-eqz v1, :cond_7d

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    if-nez v1, :cond_7d

    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    new-instance v1, Ljp/co/evangelion/nervhome/bh;

    invoke-direct {v1, v9, v2}, Ljp/co/evangelion/nervhome/bh;-><init>(Ljp/co/evangelion/nervhome/f;Z)V

    :goto_61
    add-int/lit8 v3, v5, 0x1

    move v5, v3

    move-object v3, v1

    goto :goto_3f

    :cond_66
    const/16 v0, 0xa

    goto :goto_7

    :cond_69
    invoke-virtual {v0, v3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_6c
    iget-object v1, p0, Ljp/co/evangelion/nervhome/bg;->a:Ljp/co/evangelion/nervhome/be;

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    if-nez v0, :cond_7b

    move v0, v4

    :goto_73
    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/be;Z)Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bg;->c:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/bg;->d:Z

    return-void

    :cond_7b
    move v0, v2

    goto :goto_73

    :cond_7d
    move-object v1, v3

    goto :goto_61
.end method
