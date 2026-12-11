.class final Ljp/co/evangelion/nervhome/i;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/ContextMenu$ContextMenuInfo;


# instance fields
.field a:Landroid/view/View;

.field b:I

.field c:I

.field d:I

.field e:I

.field f:I

.field g:Z

.field final h:Ljava/util/ArrayList;

.field i:I

.field j:I

.field k:I

.field l:I

.field final m:Landroid/graphics/Rect;


# direct methods
.method constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x64

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/i;->m:Landroid/graphics/Rect;

    return-void
.end method


# virtual methods
.method final a()V
    .registers 5

    iget-object v2, p0, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    :goto_8
    if-ge v1, v3, :cond_17

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/j;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/j;->b()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_8

    :cond_17
    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method final a([ZII)V
    .registers 10

    const/4 v1, 0x0

    const/high16 v2, -0x80000000

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->b:I

    if-ltz v0, :cond_b

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->c:I

    if-gez v0, :cond_17

    :cond_b
    iput v2, p0, Ljp/co/evangelion/nervhome/i;->j:I

    iput v2, p0, Ljp/co/evangelion/nervhome/i;->i:I

    iput v2, p0, Ljp/co/evangelion/nervhome/i;->l:I

    iput v2, p0, Ljp/co/evangelion/nervhome/i;->k:I

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/i;->a()V

    :goto_16
    return-void

    :cond_17
    filled-new-array {p2, p3}, [I

    move-result-object v0

    sget-object v2, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v2, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [[Z

    move v2, v1

    :goto_24
    if-ge v2, p3, :cond_39

    move v0, v1

    :goto_27
    if-ge v0, p2, :cond_35

    aget-object v3, v5, v0

    mul-int v4, v2, p2

    add-int/2addr v4, v0

    aget-boolean v4, p1, v4

    aput-boolean v4, v3, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_35
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_24

    :cond_39
    iget v1, p0, Ljp/co/evangelion/nervhome/i;->b:I

    iget v2, p0, Ljp/co/evangelion/nervhome/i;->c:I

    move-object v0, p0

    move v3, p2

    move v4, p3

    invoke-static/range {v0 .. v5}, Ljp/co/evangelion/nervhome/CellLayout;->a(Ljp/co/evangelion/nervhome/i;IIII[[Z)V

    goto :goto_16
.end method

.method final a([III)Z
    .registers 5

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Ljp/co/evangelion/nervhome/i;->a([IIIZ)Z

    move-result v0

    return v0
.end method

.method final a([IIIZ)Z
    .registers 13

    const/4 v2, 0x1

    const/4 v3, 0x0

    iget-object v5, p0, Ljp/co/evangelion/nervhome/i;->h:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->d:I

    if-lt v0, p2, :cond_5c

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->e:I

    if-lt v0, p3, :cond_5c

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->b:I

    aput v0, p1, v3

    iget v0, p0, Ljp/co/evangelion/nervhome/i;->c:I

    aput v0, p1, v2

    move v1, v2

    :goto_19
    move v4, v3

    :goto_1a
    if-ge v4, v6, :cond_33

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/j;

    iget v7, v0, Ljp/co/evangelion/nervhome/j;->c:I

    if-ne v7, p2, :cond_52

    iget v7, v0, Ljp/co/evangelion/nervhome/j;->d:I

    if-ne v7, p3, :cond_52

    iget v1, v0, Ljp/co/evangelion/nervhome/j;->a:I

    aput v1, p1, v3

    iget v0, v0, Ljp/co/evangelion/nervhome/j;->b:I

    aput v0, p1, v2

    move v1, v2

    :cond_33
    move v4, v3

    :goto_34
    if-ge v4, v6, :cond_5a

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/j;

    iget v7, v0, Ljp/co/evangelion/nervhome/j;->c:I

    if-lt v7, p2, :cond_56

    iget v7, v0, Ljp/co/evangelion/nervhome/j;->d:I

    if-lt v7, p3, :cond_56

    iget v1, v0, Ljp/co/evangelion/nervhome/j;->a:I

    aput v1, p1, v3

    iget v0, v0, Ljp/co/evangelion/nervhome/j;->b:I

    aput v0, p1, v2

    :goto_4c
    if-eqz p4, :cond_51

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/i;->a()V

    :cond_51
    return v2

    :cond_52
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1a

    :cond_56
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_34

    :cond_5a
    move v2, v1

    goto :goto_4c

    :cond_5c
    move v1, v3

    goto :goto_19
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v0, "Cell[view="

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    if-nez v0, :cond_34

    const-string v0, "null"

    :goto_d
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", x="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/i;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", y="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervhome/i;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_34
    iget-object v0, p0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_d
.end method
