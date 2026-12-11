.class public final Ljp/co/evangelion/nervagentapps/b/b;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private b:Ljp/co/evangelion/nervagentapps/b/c;

.field private c:J


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 7

    const v4, 0x7f060004

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/b/b;->c:J

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060007

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    const v3, 0x7f060002

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Ljp/co/evangelion/nervagentapps/b/d;->a(IIII)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070128

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    new-instance v1, Ljp/co/evangelion/nervagentapps/b/c;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v2}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/b/c;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 8

    const/4 v1, 0x0

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/h;->a()J

    move-result-wide v3

    iget-wide v5, p0, Ljp/co/evangelion/nervagentapps/b/b;->c:J

    cmp-long v0, v3, v5

    if-eqz v0, :cond_e1

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/h;->a()J

    move-result-wide v3

    iput-wide v3, p0, Ljp/co/evangelion/nervagentapps/b/b;->c:J

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    monitor-enter p0

    const/16 v0, 0xa

    :goto_23
    :try_start_23
    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/h;->b()I

    move-result v4

    if-lt v1, v4, :cond_3c

    :goto_29
    if-gtz v0, :cond_7e

    monitor-exit p0
    :try_end_2c
    .catchall {:try_start_23 .. :try_end_2c} :catchall_de

    :goto_2c
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_3c
    :try_start_3c
    new-instance v4, Ljp/co/evangelion/nervagentapps/b/d;

    invoke-direct {v4}, Ljp/co/evangelion/nervagentapps/b/d;-><init>()V

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/h;->c(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/f;)V

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/b/d;->b()V

    const v5, 0x7f020079

    invoke-static {v3, v5}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljp/co/evangelion/nervagentapps/b/d;->a(Landroid/graphics/Bitmap;)V

    new-instance v5, Ljava/lang/StringBuilder;

    const v6, 0x7f08003a

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljp/co/evangelion/nervagentapps/b/d;->a(Ljava/lang/String;)V

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    invoke-virtual {v5, v4}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, -0x1

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :cond_7e
    const v1, 0x7f020079

    invoke-static {v3, v1}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Ljp/co/evangelion/nervagentapps/b/d;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/b/d;-><init>()V

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->b(Landroid/graphics/Bitmap;)V

    const v1, 0x7f08000f

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->b(Ljava/lang/String;)V

    const v1, 0x7f08000f

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->c(Ljava/lang/String;)V

    const v1, 0x7f080010

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->d(Ljava/lang/String;)V

    const v1, 0x7f080011

    invoke-virtual {v3, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/f/f;->e(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const v4, 0x7f08003a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v4, 0x0

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/f/f;->b(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervagentapps/b/d;->a(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    invoke-virtual {v1, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V
    :try_end_da
    .catchall {:try_start_3c .. :try_end_da} :catchall_de

    add-int/lit8 v0, v0, -0x1

    goto/16 :goto_29

    :catchall_de
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_e1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/b/b;->b:Ljp/co/evangelion/nervagentapps/b/c;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    goto/16 :goto_2c
.end method

.method public final l()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 9

    check-cast p1, Landroid/widget/ListView;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->d()Ljp/co/evangelion/nervagentapps/f/e;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/e;->a(Ljp/co/evangelion/nervagentapps/f/f;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    :cond_22
    return-void
.end method
