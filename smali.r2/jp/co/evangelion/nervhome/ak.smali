.class final Ljp/co/evangelion/nervhome/ak;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/Launcher;

.field private b:Ljp/co/evangelion/nervhome/c;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/Launcher;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/ak;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    return-void
.end method

.method private b()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V

    :try_start_9
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->dismissDialog(I)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_f} :catch_10

    :goto_f
    return-void

    :catch_10
    move-exception v0

    goto :goto_f
.end method


# virtual methods
.method final a()Landroid/app/Dialog;
    .registers 5

    const/4 v3, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0, v3}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Z)Z

    new-instance v0, Ljp/co/evangelion/nervhome/c;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervhome/c;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/ak;->b:Ljp/co/evangelion/nervhome/c;

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v2, 0x7f080017

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->b:Ljp/co/evangelion/nervhome/c;

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setInverseBackgroundForced(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v0
.end method

.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;Z)Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ak;->b()V

    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/ak;->b()V

    packed-switch p2, :pswitch_data_8e

    :goto_6
    return-void

    :pswitch_7
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->e(Ljp/co/evangelion/nervhome/Launcher;)V

    goto :goto_6

    :pswitch_d
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080115

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    new-instance v1, Ljp/co/evangelion/nervhome/extended/c;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v3}, Ljp/co/evangelion/nervhome/Launcher;->f(Ljp/co/evangelion/nervhome/Launcher;)Landroid/appwidget/AppWidgetManager;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Ljp/co/evangelion/nervhome/extended/c;-><init>(Landroid/content/Context;Landroid/appwidget/AppWidgetManager;)V

    new-instance v2, Ljp/co/evangelion/nervhome/al;

    invoke-direct {v2, p0, v1}, Ljp/co/evangelion/nervhome/al;-><init>(Ljp/co/evangelion/nervhome/ak;Ljp/co/evangelion/nervhome/extended/c;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_6

    :pswitch_33
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->g(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ba;

    move-result-object v0

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->allocateAppWidgetId()I

    move-result v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.appwidget.action.APPWIDGET_PICK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "appWidgetId"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const/16 v2, 0x9

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_6

    :pswitch_51
    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Ljp/co/evangelion/nervhome/Launcher;)Z

    move-result v0

    if-nez v0, :cond_60

    const/4 v0, 0x1

    :goto_5c
    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Z)V

    goto :goto_6

    :cond_60
    const/4 v0, 0x0

    goto :goto_5c

    :pswitch_62
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    const v2, 0x7f08001a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljp/co/evangelion/nervhome/aw;->a()Ljp/co/evangelion/nervhome/aw;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/aw;->b()Landroid/widget/ListAdapter;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/nervhome/am;

    invoke-direct {v2, p0, v1}, Ljp/co/evangelion/nervhome/am;-><init>(Ljp/co/evangelion/nervhome/ak;Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto/16 :goto_6

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_62
        :pswitch_7
        :pswitch_d
        :pswitch_33
        :pswitch_51
    .end packed-switch
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V

    return-void
.end method

.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ak;->a:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->o()V

    return-void
.end method
