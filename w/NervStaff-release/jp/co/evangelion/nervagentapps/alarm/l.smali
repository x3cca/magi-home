.class public final Ljp/co/evangelion/nervagentapps/alarm/l;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private b:Landroid/widget/ListView;

.field private c:Ljp/co/evangelion/nervagentapps/alarm/i;

.field private d:Ljp/co/evangelion/nervagentapps/alarm/n;

.field private e:Ljp/co/evangelion/nervagentapps/f/b;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 5

    const/4 v0, 0x0

    const/4 v2, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->c:Ljp/co/evangelion/nervagentapps/alarm/i;

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarm/n;->a:Ljp/co/evangelion/nervagentapps/alarm/n;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->d:Ljp/co/evangelion/nervagentapps/alarm/n;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->e()Ljp/co/evangelion/nervagentapps/f/b;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->e:Ljp/co/evangelion/nervagentapps/f/b;

    new-instance v0, Landroid/widget/ListView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    invoke-static {v2, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setCacheColorHint(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setDividerHeight(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07010b

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/alarm/m;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/alarm/m;-><init>(Ljp/co/evangelion/nervagentapps/alarm/l;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07010c

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/alarm/i;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/alarm/i;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->c:Ljp/co/evangelion/nervagentapps/alarm/i;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->c:Ljp/co/evangelion/nervagentapps/alarm/i;

    invoke-virtual {v0, v1}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    invoke-virtual {v0, p0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/l;)Ljp/co/evangelion/nervagentapps/f/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->e:Ljp/co/evangelion/nervagentapps/f/b;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/l;Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V

    return-void
.end method

.method private a(Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->d:Ljp/co/evangelion/nervagentapps/alarm/n;

    if-ne p1, v0, :cond_5

    :goto_4
    return-void

    :cond_5
    sget-object v0, Ljp/co/evangelion/nervagentapps/alarm/n;->b:Ljp/co/evangelion/nervagentapps/alarm/n;

    if-ne p1, v0, :cond_10

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->h:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1, p2}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;Ljava/lang/Object;)V

    :cond_10
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->d:Ljp/co/evangelion/nervagentapps/alarm/n;

    goto :goto_4
.end method

.method private q()Landroid/widget/ListView;
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    if-nez v2, :cond_13

    new-instance v2, Landroid/widget/ListView;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v3}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    :cond_13
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->c:Ljp/co/evangelion/nervagentapps/alarm/i;

    invoke-virtual {v2}, Landroid/widget/ArrayAdapter;->clear()V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->e:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/b;->a()V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v3, 0x7f07010b

    invoke-interface {v2, v3}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->e:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/b;->b()I

    move-result v3

    if-gtz v3, :cond_3d

    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    :goto_31
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->e:Ljp/co/evangelion/nervagentapps/f/b;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/b;->c()[Ljp/co/evangelion/nervagentapps/f/a;

    move-result-object v3

    :goto_37
    array-length v2, v3

    if-lt v0, v2, :cond_41

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->b:Landroid/widget/ListView;

    return-object v0

    :cond_3d
    invoke-virtual {v2, v1}, Landroid/view/View;->setEnabled(Z)V

    goto :goto_31

    :cond_41
    aget-object v2, v3, v0

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/a;->e()Z

    move-result v2

    if-nez v2, :cond_85

    new-instance v4, Ljp/co/evangelion/nervagentapps/alarm/k;

    invoke-direct {v4}, Ljp/co/evangelion/nervagentapps/alarm/k;-><init>()V

    aget-object v2, v3, v0

    invoke-virtual {v4, v2}, Ljp/co/evangelion/nervagentapps/f/a;->b(Ljp/co/evangelion/nervagentapps/f/a;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v2}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v5, 0x7f08003c

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/16 v5, 0xa

    if-ge v1, v5, :cond_88

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "00"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_7b
    invoke-virtual {v4, v2}, Ljp/co/evangelion/nervagentapps/alarm/k;->a(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->c:Ljp/co/evangelion/nervagentapps/alarm/i;

    invoke-virtual {v2, v4}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    :cond_85
    add-int/lit8 v0, v0, 0x1

    goto :goto_37

    :cond_88
    const/16 v5, 0x64

    if-ge v1, v5, :cond_a4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v2, "0"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7b

    :cond_a4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7b
.end method


# virtual methods
.method public final a(I)Z
    .registers 5

    const/4 v0, 0x0

    const/4 v1, 0x4

    if-eq p1, v1, :cond_5

    :cond_4
    :goto_4
    return v0

    :cond_5
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->d:Ljp/co/evangelion/nervagentapps/alarm/n;

    sget-object v2, Ljp/co/evangelion/nervagentapps/alarm/n;->b:Ljp/co/evangelion/nervagentapps/alarm/n;

    if-eq v1, v2, :cond_4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->a:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    const/4 v0, 0x1

    goto :goto_4
.end method

.method public final k()V
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarm/n;->a:Ljp/co/evangelion/nervagentapps/alarm/n;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f0700a9

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/l;->q()Landroid/widget/ListView;

    return-void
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
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/alarm/l;->q()Landroid/widget/ListView;

    return-void
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 8

    check-cast p1, Landroid/widget/ListView;

    invoke-virtual {p1, p3}, Landroid/widget/AdapterView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/alarm/k;

    sget-object v1, Ljp/co/evangelion/nervagentapps/alarm/n;->b:Ljp/co/evangelion/nervagentapps/alarm/n;

    invoke-direct {p0, v1, v0}, Ljp/co/evangelion/nervagentapps/alarm/l;->a(Ljp/co/evangelion/nervagentapps/alarm/n;Ljp/co/evangelion/nervagentapps/f/a;)V

    return-void
.end method

.method public final p()Z
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/l;->d:Ljp/co/evangelion/nervagentapps/alarm/n;

    sget-object v1, Ljp/co/evangelion/nervagentapps/alarm/n;->a:Ljp/co/evangelion/nervagentapps/alarm/n;

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method
