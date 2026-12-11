.class final Ljp/co/evangelion/nervagentapps/f/l;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljp/co/evangelion/nervagentapps/f/k;

.field public final b:Ljp/co/evangelion/nervagentapps/f/f;

.field private c:I

.field private d:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/f/k;Ljp/co/evangelion/nervagentapps/f/f;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->c:I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/l;->a:Ljp/co/evangelion/nervagentapps/f/k;

    iput-object p2, p0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    return-void
.end method


# virtual methods
.method public final a()Ljava/util/ArrayList;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    return-object v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/j;)V
    .registers 4

    const v0, 0xffffff

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    if-lt v0, v1, :cond_11

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->c:I

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    if-ge v0, v1, :cond_11

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->c:I

    :cond_11
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_14
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_14 .. :try_end_1a} :catchall_1b

    return-void

    :catchall_1b
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/j;Ljp/co/evangelion/nervagentapps/f/n;)V
    .registers 8

    const/4 v4, 0x0

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervagentapps/f/l;->a(Ljp/co/evangelion/nervagentapps/f/j;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->a:Ljp/co/evangelion/nervagentapps/f/k;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Ljp/co/evangelion/nervagentapps/f/k;->a(Ljp/co/evangelion/nervagentapps/f/j;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_36

    const-string v0, "ContactsDataStorage"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed insertHistory : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    iget v2, v2, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_36
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v1, v0

    :goto_3d
    const/16 v0, 0xc8

    if-gt v1, v0, :cond_42

    return-void

    :cond_42
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/j;

    if-eqz p2, :cond_4f

    invoke-interface {p2}, Ljp/co/evangelion/nervagentapps/f/n;->p()V

    :cond_4f
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/f/l;->a:Ljp/co/evangelion/nervagentapps/f/k;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/f/l;->b:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljp/co/evangelion/nervagentapps/f/k;->b(Ljp/co/evangelion/nervagentapps/f/j;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_3d
.end method

.method public final b()I
    .registers 3

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->c:I

    add-int/lit8 v0, v0, 0x1

    const v1, 0xffffff

    if-le v0, v1, :cond_c

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/l;->c:I

    :cond_c
    return v0
.end method
