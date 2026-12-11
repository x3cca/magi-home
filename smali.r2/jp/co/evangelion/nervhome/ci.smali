.class final Ljp/co/evangelion/nervhome/ci;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Z

.field final synthetic b:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;Z)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    iput-boolean p2, p0, Ljp/co/evangelion/nervhome/ci;->a:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x7

    if-ge v0, v1, :cond_16

    iget-object v1, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;)Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(ILandroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    invoke-static {}, Ljava/lang/System;->gc()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ci;->a:Z

    if-eqz v0, :cond_22

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->d(Ljp/co/evangelion/nervhome/Workspace;)V

    :cond_22
    iget-object v0, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;)Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    move-result-object v0

    invoke-virtual {v0}, Landroid/opengl/GLSurfaceView;->requestRender()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ci;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->e(Ljp/co/evangelion/nervhome/Workspace;)Z

    return-void
.end method
