.class final Ljp/co/evangelion/nervhome/selector/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:I

.field final synthetic b:I

.field final synthetic c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/ScreenSelector;II)V
    .registers 4

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/f;->c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iput p2, p0, Ljp/co/evangelion/nervhome/selector/f;->a:I

    iput p3, p0, Ljp/co/evangelion/nervhome/selector/f;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/selector/f;->c:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget v1, p0, Ljp/co/evangelion/nervhome/selector/f;->a:I

    iget v2, p0, Ljp/co/evangelion/nervhome/selector/f;->b:I

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(II)V

    return-void
.end method
