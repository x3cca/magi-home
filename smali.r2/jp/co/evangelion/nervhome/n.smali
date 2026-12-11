.class public final Ljp/co/evangelion/nervhome/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;
.implements Landroid/content/DialogInterface$OnClickListener;
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

.field private b:Landroid/widget/ArrayAdapter;


# direct methods
.method protected constructor <init>(Ljp/co/evangelion/nervhome/CustomShirtcutActivity;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method final a()Landroid/app/Dialog;
    .registers 4

    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v2, 0x7f030001

    invoke-direct {v0, v1, v2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/n;->b:Landroid/widget/ArrayAdapter;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/n;->b:Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v2, 0x7f0800e4

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/n;->b:Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v2, 0x7f0800e5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/n;->b:Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v2, 0x7f0800e6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v2, 0x7f0800e7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->b:Landroid/widget/ArrayAdapter;

    invoke-virtual {v0, v1, p0}, Landroid/app/AlertDialog$Builder;->setAdapter(Landroid/widget/ListAdapter;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setInverseBackgroundForced(Z)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object v0
.end method

.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    return-void
.end method

.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 8

    const/4 v4, 0x1

    packed-switch p2, :pswitch_data_76

    :goto_4
    return-void

    :pswitch_5
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.PICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const-string v2, "Select icon"

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0, v4}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4

    :pswitch_1d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;->a(Ljp/co/evangelion/nervhome/CustomShirtcutActivity;)I

    move-result v1

    const-string v2, "crop"

    const-string v3, "true"

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "outputX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "outputY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "aspectX"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "aspectY"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "noFaceDetection"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string v1, "return-data"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const/4 v2, 0x5

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4

    :pswitch_5b
    new-instance v0, Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervhome.icons.ACTION_PICK_ICON"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/n;->a:Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    const v3, 0x7f0800e8

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v1, v0, v2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_4

    :pswitch_data_76
    .packed-switch 0x0
        :pswitch_5
        :pswitch_1d
        :pswitch_5b
    .end packed-switch
.end method

.method public final onDismiss(Landroid/content/DialogInterface;)V
    .registers 2

    return-void
.end method

.method public final onShow(Landroid/content/DialogInterface;)V
    .registers 2

    return-void
.end method
