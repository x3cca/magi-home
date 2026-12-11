.class final Ljp/co/evangelion/nervhome/am;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic a:Landroid/widget/ListAdapter;

.field final synthetic b:Ljp/co/evangelion/nervhome/ak;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/ak;Landroid/widget/ListAdapter;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/am;->b:Ljp/co/evangelion/nervhome/ak;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/am;->a:Landroid/widget/ListAdapter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    iget-object v0, p0, Ljp/co/evangelion/nervhome/am;->a:Landroid/widget/ListAdapter;

    invoke-interface {v0, p2}, Landroid/widget/ListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ay;

    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v2, "android.intent.extra.shortcut.NAME"

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/ay;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.shortcut.INTENT"

    invoke-static {}, Ljp/co/evangelion/nervhome/aw;->a()Ljp/co/evangelion/nervhome/aw;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervhome/aw;->a(Ljp/co/evangelion/nervhome/ay;)Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    new-instance v2, Landroid/content/Intent$ShortcutIconResource;

    invoke-direct {v2}, Landroid/content/Intent$ShortcutIconResource;-><init>()V

    iget-object v3, p0, Ljp/co/evangelion/nervhome/am;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v3, v3, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v3}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/am;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v3, v3, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v3}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/ay;->b()I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const-string v0, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/am;->b:Ljp/co/evangelion/nervhome/ak;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v2, 0x1

    const/4 v3, -0x1

    invoke-virtual {v0, v2, v3, v1}, Ljp/co/evangelion/nervhome/Launcher;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method
