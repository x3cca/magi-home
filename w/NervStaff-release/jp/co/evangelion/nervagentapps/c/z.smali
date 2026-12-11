.class final Ljp/co/evangelion/nervagentapps/c/z;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/w;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/w;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/z;->a:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .registers 2

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
