.class final Ljp/co/evangelion/nervagentapps/alarm/j;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/alarm/i;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/alarm/i;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/j;->a:Ljp/co/evangelion/nervagentapps/alarm/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 6

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/alarm/k;

    move-object v1, p1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-virtual {v1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->f()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->e()Ljp/co/evangelion/nervagentapps/f/b;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/b;->a(I)Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v2

    check-cast p1, Landroid/widget/CheckBox;

    invoke-virtual {p1}, Landroid/widget/CompoundButton;->isChecked()Z

    move-result v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervagentapps/f/a;->a(Z)V

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/b;->b(Ljp/co/evangelion/nervagentapps/f/a;)Z

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/j;->a:Ljp/co/evangelion/nervagentapps/alarm/i;

    iget-object v1, v1, Ljp/co/evangelion/nervagentapps/alarm/i;->a:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a;->j()Ljp/co/evangelion/nervagentapps/f/a/a;

    move-result-object v3

    iget v3, v3, Ljp/co/evangelion/nervagentapps/f/a/a;->a:I

    invoke-virtual {v1, v3}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v1

    if-eqz v1, :cond_45

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    :cond_45
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/j;->a:Ljp/co/evangelion/nervagentapps/alarm/i;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/alarm/i;->a(Ljp/co/evangelion/nervagentapps/alarm/i;)Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v2, v0}, Ljp/co/evangelion/nervagentapps/alarmservice/a;->a(Landroid/content/Context;Ljp/co/evangelion/nervagentapps/f/a;Ljava/lang/String;)Z

    return-void
.end method
