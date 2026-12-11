.class final Ljp/co/evangelion/nervhome/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/DragLayer;

.field private b:I


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/DragLayer;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/t;->a:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method final a(I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervhome/t;->b:I

    return-void
.end method

.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/t;->a:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/DragLayer;)Ljp/co/evangelion/nervhome/u;

    move-result-object v0

    if-eqz v0, :cond_1a

    iget v0, p0, Ljp/co/evangelion/nervhome/t;->b:I

    if-nez v0, :cond_1b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/t;->a:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/DragLayer;)Ljp/co/evangelion/nervhome/u;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/u;->d()V

    :goto_15
    iget-object v0, p0, Ljp/co/evangelion/nervhome/t;->a:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/DragLayer;->b(Ljp/co/evangelion/nervhome/DragLayer;)I

    :cond_1a
    return-void

    :cond_1b
    iget-object v0, p0, Ljp/co/evangelion/nervhome/t;->a:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-static {v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/DragLayer;)Ljp/co/evangelion/nervhome/u;

    move-result-object v0

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/u;->e()V

    goto :goto_15
.end method
