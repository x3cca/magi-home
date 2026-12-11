.class final Ljp/co/evangelion/nervhome/br;
.super Landroid/os/AsyncTask;


# instance fields
.field private final a:Ljava/lang/ref/WeakReference;

.field private b:Ljp/co/evangelion/nervhome/bu;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/LiveFolder;)V
    .registers 3

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/br;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method protected final synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    check-cast p1, [Ljp/co/evangelion/nervhome/bu;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/br;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/LiveFolder;

    if-eqz v0, :cond_1a

    const/4 v1, 0x0

    aget-object v1, p1, v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/br;->b:Ljp/co/evangelion/nervhome/bu;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/br;->b:Ljp/co/evangelion/nervhome/bu;

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/bs;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/bu;)Landroid/database/Cursor;

    move-result-object v0

    :goto_19
    return-object v0

    :cond_1a
    const/4 v0, 0x0

    goto :goto_19
.end method

.method protected final synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroid/database/Cursor;

    invoke-virtual {p0}, Landroid/os/AsyncTask;->isCancelled()Z

    move-result v0

    if-nez v0, :cond_21

    if-eqz p1, :cond_20

    iget-object v0, p0, Ljp/co/evangelion/nervhome/br;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/LiveFolder;

    if-eqz v0, :cond_20

    iget-object v1, v0, Ljp/co/evangelion/nervhome/Folder;->c:Ljp/co/evangelion/nervhome/Launcher;

    new-instance v2, Ljp/co/evangelion/nervhome/bs;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/br;->b:Ljp/co/evangelion/nervhome/bu;

    invoke-direct {v2, v1, v3, p1}, Ljp/co/evangelion/nervhome/bs;-><init>(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/bu;Landroid/database/Cursor;)V

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Folder;->a(Landroid/widget/BaseAdapter;)V

    :cond_20
    :goto_20
    return-void

    :cond_21
    if-eqz p1, :cond_20

    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_20
.end method
