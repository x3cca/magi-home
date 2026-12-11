.class final Ljp/co/evangelion/nervhome/selector/k;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervhome/selector/a/a;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/selector/j;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/selector/j;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/selector/k;->a:Ljp/co/evangelion/nervhome/selector/j;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    const-wide/16 v0, 0xa

    invoke-static {v0, v1}, Landroid/os/SystemClock;->sleep(J)V

    return-void
.end method

.method public final a(F)Z
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/k;->a:Ljp/co/evangelion/nervhome/selector/j;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v3, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v2, v3, :cond_19

    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/k;->a:Ljp/co/evangelion/nervhome/selector/j;

    new-array v3, v0, [Ljava/lang/Float;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    aput-object v4, v3, v1

    invoke-static {v2, v3}, Ljp/co/evangelion/nervhome/selector/j;->a(Ljp/co/evangelion/nervhome/selector/j;[Ljava/lang/Object;)V

    :cond_19
    iget-object v2, p0, Ljp/co/evangelion/nervhome/selector/k;->a:Ljp/co/evangelion/nervhome/selector/j;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/selector/j;->a:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v2, v2, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    sget-object v3, Ljp/co/evangelion/nervhome/selector/a/e;->b:Ljp/co/evangelion/nervhome/selector/a/e;

    if-ne v2, v3, :cond_24

    :goto_23
    return v0

    :cond_24
    move v0, v1

    goto :goto_23
.end method
