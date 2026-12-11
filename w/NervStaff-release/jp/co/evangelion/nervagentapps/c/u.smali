.class final Ljp/co/evangelion/nervagentapps/c/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/r;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/r;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/u;->a:Ljp/co/evangelion/nervagentapps/c/r;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
