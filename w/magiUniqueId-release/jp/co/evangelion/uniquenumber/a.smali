.class final Ljp/co/evangelion/uniquenumber/a;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/uniquenumber/a;->a:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 5

    invoke-virtual {p1}, Landroid/os/Message;->getData()Landroid/os/Bundle;

    sget-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_22

    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/uniquenumber/a;->a:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;

    invoke-virtual {v1}, Landroid/app/Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    const-class v2, Ljp/co/evangelion/uniquenumber/EvandroidActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x10000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/uniquenumber/a;->a:Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider$MyService;

    invoke-virtual {v1, v0}, Landroid/content/ContextWrapper;->startActivity(Landroid/content/Intent;)V

    :cond_22
    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/uniquenumber/MagiUniqueIdProvider;->b:Ljava/lang/Boolean;

    return-void
.end method
