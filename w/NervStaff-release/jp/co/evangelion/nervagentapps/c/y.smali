.class final Ljp/co/evangelion/nervagentapps/c/y;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/c/w;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/c/w;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/y;->a:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/y;->a:Ljp/co/evangelion/nervagentapps/c/w;

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method
