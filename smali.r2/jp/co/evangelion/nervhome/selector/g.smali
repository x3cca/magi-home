.class final Ljp/co/evangelion/nervhome/selector/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/selector/a/a;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iput p2, p0, Ljp/co/evangelion/nervhome/selector/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    const/4 v1, 0x0

    iput v1, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->g:F

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->a:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_22

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d:Ljp/co/evangelion/nervhome/selector/b;

    if-eqz v0, :cond_22

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d:Ljp/co/evangelion/nervhome/selector/b;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/g;->a:I

    invoke-static {v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->d(I)I

    move-result v1

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervhome/selector/b;->e(I)V

    :cond_22
    return-void
.end method

.method public final a(F)Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/selector/a/c;->a(F)V

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/g;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    const/4 v0, 0x1

    return v0
.end method
