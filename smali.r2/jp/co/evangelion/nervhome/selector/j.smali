.class final Ljp/co/evangelion/nervhome/selector/j;
.super Landroid/os/AsyncTask;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/selector/j;-><init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/selector/j;[Ljava/lang/Object;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/os/AsyncTask;->publishProgress([Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method protected final synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    check-cast p1, [Ljava/lang/Integer;

    const/4 v0, 0x0

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_9
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)Z

    move-result v0

    if-eqz v0, :cond_2e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    add-int/lit8 v0, v1, -0x1

    invoke-static {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d(I)I

    move-result v2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    const/4 v3, 0x0

    sget-object v4, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    new-instance v5, Ljp/co/evangelion/nervhome/selector/k;

    invoke-direct {v5, p0}, Ljp/co/evangelion/nervhome/selector/k;-><init>(Ljp/co/evangelion/nervhome/selector/j;)V

    invoke-virtual/range {v0 .. v5}, Ljp/co/evangelion/nervhome/selector/a/d;->a(IIFLjp/co/evangelion/nervhome/selector/a/e;Ljp/co/evangelion/nervhome/selector/a/a;)V

    move v1, v2

    goto :goto_9

    :cond_2e
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method protected final onCancelled()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    const/4 v1, 0x0

    iput-object v1, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->j:Ljp/co/evangelion/nervhome/selector/j;

    return-void
.end method

.method protected final synthetic onPostExecute(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Ljava/lang/Integer;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/selector/j;->onCancelled()V

    return-void
.end method

.method protected final synthetic onProgressUpdate([Ljava/lang/Object;)V
    .registers 4

    check-cast p1, [Ljava/lang/Float;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_1d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/a/c;->a(F)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    :cond_1d
    return-void
.end method
