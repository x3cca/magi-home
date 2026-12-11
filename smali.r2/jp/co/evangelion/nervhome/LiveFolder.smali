.class public Ljp/co/evangelion/nervhome/LiveFolder;
.super Ljp/co/evangelion/nervhome/Folder;


# instance fields
.field private g:Landroid/os/AsyncTask;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/Folder;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ac;)Ljp/co/evangelion/nervhome/LiveFolder;
    .registers 5

    check-cast p1, Ljp/co/evangelion/nervhome/bu;

    iget v0, p1, Ljp/co/evangelion/nervhome/bu;->e:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_19

    const/4 v0, 0x1

    :goto_8
    if-eqz v0, :cond_1b

    const v0, 0x7f030013

    :goto_d
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/LiveFolder;

    return-object v0

    :cond_19
    const/4 v0, 0x0

    goto :goto_8

    :cond_1b
    const v0, 0x7f030011

    goto :goto_d
.end method


# virtual methods
.method final a(Ljp/co/evangelion/nervhome/ac;)V
    .registers 5

    const/4 v2, 0x1

    invoke-super {p0, p1}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/ac;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    invoke-virtual {v0}, Landroid/os/AsyncTask;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    invoke-virtual {v0, v2}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_17
    new-instance v0, Ljp/co/evangelion/nervhome/br;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/br;-><init>(Ljp/co/evangelion/nervhome/LiveFolder;)V

    new-array v1, v2, [Ljp/co/evangelion/nervhome/bu;

    const/4 v2, 0x0

    check-cast p1, Ljp/co/evangelion/nervhome/bu;

    aput-object p1, v1, v2

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    return-void
.end method

.method final e()V
    .registers 1

    invoke-super {p0}, Ljp/co/evangelion/nervhome/Folder;->e()V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method final f()V
    .registers 3

    invoke-super {p0}, Ljp/co/evangelion/nervhome/Folder;->f()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    if-eqz v0, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    invoke-virtual {v0}, Landroid/os/AsyncTask;->getStatus()Landroid/os/AsyncTask$Status;

    move-result-object v0

    sget-object v1, Landroid/os/AsyncTask$Status;->RUNNING:Landroid/os/AsyncTask$Status;

    if-ne v0, v1, :cond_17

    iget-object v0, p0, Ljp/co/evangelion/nervhome/LiveFolder;->g:Landroid/os/AsyncTask;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/os/AsyncTask;->cancel(Z)Z

    :cond_17
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/bs;

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/bs;->a()V

    :cond_24
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 11

    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/bt;

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/bt;->f:Z

    if-eqz v1, :cond_43

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    check-cast v1, Ljp/co/evangelion/nervhome/bu;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/bu;->c:Landroid/content/Intent;

    if-eqz v1, :cond_42

    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v1

    iget-wide v3, v0, Ljp/co/evangelion/nervhome/bt;->e:J

    invoke-static {v3, v4}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/net/Uri$Builder;->appendPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    if-eqz p2, :cond_3d

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :try_start_3a
    invoke-virtual {v2, v0}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V
    :try_end_3d
    .catch Ljava/lang/NoSuchMethodError; {:try_start_3a .. :try_end_3d} :catch_5e

    :cond_3d
    :goto_3d
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Intent;)V

    :cond_42
    :goto_42
    return-void

    :cond_43
    iget-object v1, v0, Ljp/co/evangelion/nervhome/bt;->d:Landroid/content/Intent;

    if-eqz v1, :cond_42

    if-eqz p2, :cond_56

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2, v1}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    :try_start_51
    iget-object v2, v0, Ljp/co/evangelion/nervhome/bt;->d:Landroid/content/Intent;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V
    :try_end_56
    .catch Ljava/lang/NoSuchMethodError; {:try_start_51 .. :try_end_56} :catch_60

    :cond_56
    :goto_56
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/bt;->d:Landroid/content/Intent;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Intent;)V

    goto :goto_42

    :catch_5e
    move-exception v0

    goto :goto_3d

    :catch_60
    move-exception v1

    goto :goto_56
.end method

.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .registers 7

    const/4 v0, 0x0

    return v0
.end method
