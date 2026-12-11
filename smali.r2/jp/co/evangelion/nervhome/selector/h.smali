.class final Ljp/co/evangelion/nervhome/selector/h;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/selector/a/a;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->i:Ljp/co/evangelion/nervhome/selector/a/c;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/a/c;->a(F)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget v1, v1, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->h:I

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    sget-object v1, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    iput-object v1, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    return-void
.end method

.method public final a(F)Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/h;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    const/4 v0, 0x1

    return v0
.end method
