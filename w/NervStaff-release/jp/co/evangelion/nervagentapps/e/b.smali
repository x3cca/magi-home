.class public final Ljp/co/evangelion/nervagentapps/e/b;
.super Landroid/widget/ArrayAdapter;


# instance fields
.field a:Ljp/co/evangelion/nervagentapps/f/h;

.field b:Ljp/co/evangelion/nervagentapps/a/e;

.field private c:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/e/b;->a:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/e/b;->b:Ljp/co/evangelion/nervagentapps/a/e;

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/e/b;->c:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 12

    const/16 v6, 0x3c

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/e/c;

    if-nez p2, :cond_14

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/e/b;->c:Landroid/view/LayoutInflater;

    const v2, 0x7f03000e

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_14
    const v1, 0x7f0700bd

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/e/b;->a:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v2

    if-eqz v2, :cond_86

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->g()Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_33
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v1, 0x7f0700be

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->i()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f070015

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/e/c;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const-string v2, ""

    const-string v1, ""

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/e/b;->a:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervagentapps/f/h;->b(I)Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v3, v0

    :goto_6b
    if-gez v3, :cond_8b

    :goto_6d
    const v0, 0x7f0700bf

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x7f0700c0

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2

    :cond_86
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/e/c;->a()Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_33

    :cond_8b
    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/j;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    const/high16 v5, -0x1000000

    and-int/2addr v0, v5

    if-nez v0, :cond_ea

    sget-object v1, Ljp/co/evangelion/nervagentapps/e/a;->f:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/j;

    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    new-instance v3, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/e/b;->b:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v4

    invoke-direct {v3, v4}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/j;->c:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {v0, v3}, Ljp/co/evangelion/nervagentapps/f/w;->c(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-lt v3, v6, :cond_ef

    div-int/lit8 v1, v0, 0x3c

    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->e:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-lt v3, v6, :cond_d3

    div-int/lit8 v1, v1, 0x3c

    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->d:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v3

    const/16 v4, 0x18

    if-lt v3, v4, :cond_d3

    div-int/lit8 v1, v1, 0x18

    sget-object v0, Ljp/co/evangelion/nervagentapps/e/a;->c:Ljava/lang/String;

    :cond_d3
    :goto_d3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object v1, v0

    goto :goto_6d

    :cond_ea
    add-int/lit8 v0, v3, -0x1

    move v3, v0

    goto/16 :goto_6b

    :cond_ef
    move-object v7, v1

    move v1, v0

    move-object v0, v7

    goto :goto_d3
.end method
