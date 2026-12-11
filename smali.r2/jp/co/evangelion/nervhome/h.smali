.class final Ljp/co/evangelion/nervhome/h;
.super Landroid/widget/Filter;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervhome/f;


# direct methods
.method private constructor <init>(Ljp/co/evangelion/nervhome/f;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    invoke-direct {p0}, Landroid/widget/Filter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ljp/co/evangelion/nervhome/f;B)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/h;-><init>(Ljp/co/evangelion/nervhome/f;)V

    return-void
.end method


# virtual methods
.method protected final performFiltering(Ljava/lang/CharSequence;)Landroid/widget/Filter$FilterResults;
    .registers 6

    new-instance v0, Landroid/widget/Filter$FilterResults;

    invoke-direct {v0}, Landroid/widget/Filter$FilterResults;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v2, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_d
    iget-object v3, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    sget-object v3, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-static {v1, v3}, Ljp/co/evangelion/nervhome/f;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V

    monitor-exit v2
    :try_end_15
    .catchall {:try_start_d .. :try_end_15} :catchall_1e

    iput-object v1, v0, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    iput v1, v0, Landroid/widget/Filter$FilterResults;->count:I

    return-object v0

    :catchall_1e
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method protected final publishResults(Ljava/lang/CharSequence;Landroid/widget/Filter$FilterResults;)V
    .registers 7

    const/4 v1, 0x0

    iget-object v0, p2, Landroid/widget/Filter$FilterResults;->values:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v2, v1}, Landroid/widget/ArrayAdapter;->setNotifyOnChange(Z)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/f;->b()V

    move v2, v1

    :goto_10
    iget v1, p2, Landroid/widget/Filter$FilterResults;->count:I

    if-ge v2, v1, :cond_23

    iget-object v3, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v3, v1}, Ljp/co/evangelion/nervhome/f;->b(Ljp/co/evangelion/nervhome/e;)V

    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_10

    :cond_23
    iget-object v0, p0, Ljp/co/evangelion/nervhome/h;->a:Ljp/co/evangelion/nervhome/f;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    return-void
.end method
