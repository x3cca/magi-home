.class final Ljp/co/evangelion/nervhome/icons/a;
.super Landroid/os/AsyncTask;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

.field private b:Ljp/co/evangelion/nervhome/icons/b;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/icons/a;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected final synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    new-instance v0, Ljp/co/evangelion/nervhome/icons/b;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/icons/a;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/icons/a;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-direct {v0, v1, v2}, Ljp/co/evangelion/nervhome/icons/b;-><init>(Ljp/co/evangelion/nervhome/icons/DefaultIcons;Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/icons/a;->b:Ljp/co/evangelion/nervhome/icons/b;

    const/4 v0, 0x0

    return-object v0
.end method

.method protected final synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/icons/a;->a:Ljp/co/evangelion/nervhome/icons/DefaultIcons;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/icons/DefaultIcons;->a(Ljp/co/evangelion/nervhome/icons/DefaultIcons;)Landroid/widget/GridView;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/icons/a;->b:Ljp/co/evangelion/nervhome/icons/b;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    return-void
.end method
