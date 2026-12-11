.class final Ljp/co/evangelion/nervhome/af;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/ad;

.field final synthetic b:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/ad;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/af;->b:Ljp/co/evangelion/nervhome/Launcher;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/af;->a:Ljp/co/evangelion/nervhome/ad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 7

    iget-object v0, p0, Ljp/co/evangelion/nervhome/af;->a:Ljp/co/evangelion/nervhome/ad;

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    new-instance v2, Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervhome.icons.ACTION_PICK_ICON"

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "EXTRA_APPLICATIONINFO"

    iget-object v3, p0, Ljp/co/evangelion/nervhome/af;->a:Ljp/co/evangelion/nervhome/ad;

    iget-wide v3, v3, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-virtual {v2, v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "android.intent.extra.shortcut.NAME"

    iget-object v3, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v2, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    if-eqz v1, :cond_40

    const-string v3, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v3, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_40

    const-string v3, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/aw;->a(I)I

    move-result v1

    const-string v3, "launcher_action_icon_id"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    :cond_40
    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    instance-of v1, v1, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_5a

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    check-cast v1, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/graphics/drawable/BitmapDrawable;->getBitmap()Landroid/graphics/Bitmap;

    move-result-object v1

    const-string v3, "ICON"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v1, "origin_customed"

    iget-boolean v0, v0, Ljp/co/evangelion/nervhome/e;->h:Z

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    :cond_5a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/af;->b:Ljp/co/evangelion/nervhome/Launcher;

    const/16 v1, 0xd

    invoke-virtual {v0, v2, v1}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/af;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->r()V

    return-void
.end method
