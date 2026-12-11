.class final Ljp/co/evangelion/nervhome/ck;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:Ljp/co/evangelion/nervhome/Workspace;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/Workspace;I)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/ck;->b:Ljp/co/evangelion/nervhome/Workspace;

    iput p2, p0, Ljp/co/evangelion/nervhome/ck;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/ck;->b:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Workspace;)Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/ck;->a:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/ck;->b:Ljp/co/evangelion/nervhome/Workspace;

    iget v3, p0, Ljp/co/evangelion/nervhome/ck;->a:I

    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(ILandroid/view/View;)V

    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method
