.class final Ljp/co/evangelion/nervhome/selector/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:Landroid/graphics/Bitmap;

.field final synthetic c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;ILandroid/graphics/Bitmap;)V
    .registers 4

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/e;->c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iput p2, p0, Ljp/co/evangelion/nervhome/selector/e;->a:I

    iput-object p3, p0, Ljp/co/evangelion/nervhome/selector/e;->b:Landroid/graphics/Bitmap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/e;->c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c:Ljp/co/evangelion/nervhome/a/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/a/i;->p:Ljp/co/evangelion/nervhome/a/h;

    check-cast v0, Ljp/co/evangelion/nervhome/selector/a/d;

    if-eqz v0, :cond_11

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/e;->a:I

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/e;->b:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/a/d;->a(ILandroid/graphics/Bitmap;)V

    :cond_11
    return-void
.end method
