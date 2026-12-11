.class final Ljp/co/evangelion/nervagentapps/d/b;
.super Landroid/os/Handler;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/d/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/d/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 6

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_63

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/d/a;I)Z

    move-result v0

    if-eqz v0, :cond_10

    :goto_f
    return-void

    :cond_10
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/d/a;Ljp/co/evangelion/nervagentapps/f/h;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/d/a;)Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iget v1, p1, Landroid/os/Message;->arg1:I

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/f/h;I)I

    move-result v0

    iget v1, p1, Landroid/os/Message;->arg2:I

    if-eq v0, v1, :cond_4f

    const-string v1, "MsgScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Remark is done already: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", notify id:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v2, p1, Landroid/os/Message;->arg2:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_4b
    const/4 v0, 0x0

    iput-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    goto :goto_f

    :cond_4f
    invoke-static {}, Ljp/co/evangelion/nervagentapps/d/a;->q()Ljp/co/evangelion/nervagentapps/d/a;

    move-result-object v0

    if-eqz v0, :cond_5d

    invoke-static {}, Ljp/co/evangelion/nervagentapps/d/a;->q()Ljp/co/evangelion/nervagentapps/d/a;

    move-result-object v0

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/d/a;)V

    goto :goto_4b

    :cond_5d
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/b;->a:Ljp/co/evangelion/nervagentapps/d/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/d/a;)V

    goto :goto_4b

    :cond_63
    const-string v0, "MsgScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "unknown id : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_f
.end method
