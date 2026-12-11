.class final Ljp/co/evangelion/nervhome/bh;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final a:Ljp/co/evangelion/nervhome/f;

.field private final b:Ljava/util/ArrayList;

.field private c:Z


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/f;Z)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/bh;->c:Z

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bh;->a:Ljp/co/evangelion/nervhome/f;

    iput-boolean p2, p0, Ljp/co/evangelion/nervhome/bh;->c:Z

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/bh;->b:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method final a(Ljp/co/evangelion/nervhome/e;)Z
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bh;->b:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_e

    const/4 v0, 0x1

    :goto_d
    return v0

    :cond_e
    const/4 v0, 0x0

    goto :goto_d
.end method

.method public final run()V
    .registers 7

    const/4 v2, 0x0

    iget-object v3, p0, Ljp/co/evangelion/nervhome/bh;->a:Ljp/co/evangelion/nervhome/f;

    if-nez v3, :cond_6

    :goto_5
    return-void

    :cond_6
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/bh;->c:Z

    if-eqz v0, :cond_12

    invoke-virtual {v3, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v3}, Landroid/widget/ArrayAdapter;->clear()V

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/bh;->c:Z

    :cond_12
    iget-object v4, p0, Ljp/co/evangelion/nervhome/bh;->b:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    move v1, v2

    :goto_19
    if-ge v1, v5, :cond_2b

    invoke-virtual {v3, v2}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervhome/f;->a(Ljp/co/evangelion/nervhome/e;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_19

    :cond_2b
    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v3}, Ljp/co/evangelion/nervhome/f;->c()V

    goto :goto_5
.end method
