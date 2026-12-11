.class final Ljp/co/evangelion/nervhome/selector/i;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/selector/a/a;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;I)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/i;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iput p2, p0, Ljp/co/evangelion/nervhome/selector/i;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/i;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/i;->a:I

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(I)V

    return-void
.end method

.method public final a(F)Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/i;->b:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    const/4 v0, 0x1

    return v0
.end method
