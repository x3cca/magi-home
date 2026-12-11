.class public final Ljp/co/evangelion/nervagentapps/e/a;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# static fields
.field public static b:Ljava/lang/String;

.field public static c:Ljava/lang/String;

.field public static d:Ljava/lang/String;

.field public static e:Ljava/lang/String;

.field public static f:Ljava/lang/String;


# instance fields
.field private g:Ljp/co/evangelion/nervagentapps/e/b;

.field private h:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->b:Ljava/lang/String;

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->c:Ljava/lang/String;

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->d:Ljava/lang/String;

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->e:Ljava/lang/String;

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->f:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 5

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ljp/co/evangelion/nervagentapps/e/a;->h:J

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070131

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ListView;

    new-instance v1, Ljp/co/evangelion/nervagentapps/e/b;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v2}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Ljp/co/evangelion/nervagentapps/e/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->b:Ljava/lang/String;

    if-nez v0, :cond_3a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08003e

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->b:Ljava/lang/String;

    :cond_3a
    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->c:Ljava/lang/String;

    if-nez v0, :cond_4d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08003f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->c:Ljava/lang/String;

    :cond_4d
    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->d:Ljava/lang/String;

    if-nez v0, :cond_60

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080040

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->d:Ljava/lang/String;

    :cond_60
    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->e:Ljava/lang/String;

    if-nez v0, :cond_73

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080041

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->e:Ljava/lang/String;

    :cond_73
    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->f:Ljava/lang/String;

    if-nez v0, :cond_86

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f080042

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/e/a;->f:Ljava/lang/String;

    :cond_86
    return-void
.end method


# virtual methods
.method public final j()V
    .registers 7

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v1

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/h;->a()J

    move-result-wide v2

    iget-wide v4, p0, Ljp/co/evangelion/nervagentapps/e/a;->h:J

    cmp-long v0, v2, v4

    if-eqz v0, :cond_7e

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/h;->a()J

    move-result-wide v2

    iput-wide v2, p0, Ljp/co/evangelion/nervagentapps/e/a;->h:J

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->clear()V

    monitor-enter p0

    const/4 v0, 0x0

    :goto_1b
    :try_start_1b
    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/h;->b()I

    move-result v2

    if-lt v0, v2, :cond_32

    monitor-exit p0
    :try_end_22
    .catchall {:try_start_1b .. :try_end_22} :catchall_7b

    :goto_22
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    return-void

    :cond_32
    :try_start_32
    new-instance v2, Ljp/co/evangelion/nervagentapps/e/c;

    invoke-direct {v2}, Ljp/co/evangelion/nervagentapps/e/c;-><init>()V

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/h;->c(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/f;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v3}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f020079

    invoke-static {v3, v4}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/e/c;->a(Landroid/graphics/Bitmap;)V

    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v4}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f08003a

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/e/c;->a(Ljava/lang/String;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    invoke-virtual {v3, v2}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V
    :try_end_78
    .catchall {:try_start_32 .. :try_end_78} :catchall_7b

    add-int/lit8 v0, v0, 0x1

    goto :goto_1b

    :catchall_7b
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_7e
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

    goto :goto_22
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

.method public final m()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/e/a;->g:Ljp/co/evangelion/nervagentapps/e/b;

    invoke-virtual {v0}, Landroid/widget/ArrayAdapter;->notifyDataSetChanged()V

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

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/e;->b(Ljp/co/evangelion/nervagentapps/f/f;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->c:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    :cond_22
    return-void
.end method
