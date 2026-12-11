.class final Ljp/co/evangelion/nervagentapps/alarm/m;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/l;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/l;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/m;->a:Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/m;->a:Ljp/co/evangelion/nervagentapps/alarm/l;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(Ljp/co/evangelion/nervagentapps/alarm/l;)Ljp/co/evangelion/nervagentapps/f/b;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/b;->b()I

    move-result v0

    if-gtz v0, :cond_14

    const-string v0, "AlarmSettingScreen"

    const-string v1, "no Alarm free Space."

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :goto_13
    return-void

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/m;->a:Ljp/co/evangelion/nervagentapps/alarm/l;

    sget-object v1, Ljp/co/evangelion/nervagentapps/alarm/n;->b:Ljp/co/evangelion/nervagentapps/alarm/n;

    new-instance v2, Ljp/co/evangelion/nervagentapps/alarm/k;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/alarm/k;-><init>()V

    invoke-static {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(Ljp/co/evangelion/nervagentapps/alarm/l;Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V

    goto :goto_13
.end method
