.class public final Ljp/co/evangelion/nervhome/az;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/ay;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/aw;

.field private final b:I

.field private final c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/aw;ILjava/lang/String;)V
    .registers 4

    iput-object p1, p0, Ljp/co/evangelion/nervhome/az;->a:Ljp/co/evangelion/nervhome/aw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Ljp/co/evangelion/nervhome/az;->b:I

    iput-object p3, p0, Ljp/co/evangelion/nervhome/az;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/az;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    iget v1, p0, Ljp/co/evangelion/nervhome/az;->b:I

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-void
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/az;->b:I

    invoke-static {v0}, Ljp/co/evangelion/nervhome/aw;->a(I)I

    move-result v0

    return v0
.end method

.method public final b(Landroid/content/Intent;)Z
    .registers 5

    const/4 v0, 0x0

    const-string v1, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    const-string v1, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iget v2, p0, Ljp/co/evangelion/nervhome/az;->b:I

    if-ne v1, v2, :cond_1f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/az;->a:Ljp/co/evangelion/nervhome/aw;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/aw;->a(Ljp/co/evangelion/nervhome/aw;)Ljp/co/evangelion/nervhome/Launcher;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/az;->b:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->b(I)V

    const/4 v0, 0x1

    :cond_1f
    return v0
.end method
