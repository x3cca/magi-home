.class public final Ljp/co/evangelion/nervhome/f;
.super Landroid/widget/ArrayAdapter;


# static fields
.field public static a:Ljava/util/ArrayList;

.field private static g:Ljava/util/HashMap;

.field private static final i:Ljava/text/Collator;


# instance fields
.field private final b:Landroid/view/LayoutInflater;

.field private c:Landroid/graphics/drawable/Drawable;

.field private final d:I

.field private final e:Z

.field private final f:Landroid/graphics/Typeface;

.field private h:Ljp/co/evangelion/nervhome/h;

.field private j:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/f;->i:Ljava/text/Collator;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .registers 5

    const/4 v1, 0x0

    invoke-direct {p0, p1, v1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput v1, p0, Ljp/co/evangelion/nervhome/f;->d:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/f;->e:Z

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/f;->f:Landroid/graphics/Typeface;

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/f;->j:Z

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/f;->b:Landroid/view/LayoutInflater;

    return-void
.end method

.method public static a()V
    .registers 2

    sget-object v1, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    sget-object v0, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    monitor-exit v1
    :try_end_e
    .catchall {:try_start_3 .. :try_end_e} :catchall_f

    return-void

    :catchall_f
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)V
    .registers 7

    const/4 v3, 0x0

    iget-boolean v0, p2, Ljp/co/evangelion/nervhome/e;->g:Z

    if-nez v0, :cond_14

    iget-object v0, p2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v0, 0x1

    iput-boolean v0, p2, Ljp/co/evangelion/nervhome/e;->g:Z

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervhome/f;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f030005

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/f;->j:Z

    invoke-virtual {v1, v0}, Landroid/view/View;->setDrawingCacheEnabled(Z)V

    sget-object v0, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v0, p2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v0, v1

    check-cast v0, Landroid/widget/TextView;

    iget-object v2, p2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v3, v2, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    iget-object v2, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/f;->f:Landroid/graphics/Typeface;

    if-eqz v2, :cond_41

    iget-object v2, p0, Ljp/co/evangelion/nervhome/f;->f:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_41
    iget-object v0, p0, Ljp/co/evangelion/nervhome/f;->c:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_4a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/f;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_4a
    return-void
.end method

.method static synthetic a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 7

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/util/ArrayList;->clear()V

    if-eqz p1, :cond_33

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v0, 0x0

    move v3, v0

    :goto_c
    if-ge v3, v4, :cond_33

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_1a

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    if-nez v1, :cond_24

    :cond_1a
    move-object v1, v2

    :goto_1b
    if-eqz v1, :cond_20

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_20
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_c

    :cond_24
    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v1

    if-nez v1, :cond_2e

    move-object v1, v2

    goto :goto_1b

    :cond_2e
    invoke-virtual {v1}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1b

    :cond_33
    return-void
.end method

.method static synthetic d()Ljava/text/Collator;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/f;->i:Ljava/text/Collator;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/view/ViewGroup;)V
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    :goto_2
    invoke-virtual {p0}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    if-ge v1, v0, :cond_15

    invoke-virtual {p0, v1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/f;->a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_15
    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/e;)V
    .registers 9

    const/4 v1, 0x0

    sget-object v3, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_4
    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    iget-object v0, p1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljp/co/evangelion/nervhome/e;->a(Ljava/lang/String;)I

    move-result v0

    iput v0, p1, Ljp/co/evangelion/nervhome/e;->j:I

    move v2, v1

    :goto_1b
    if-ge v2, v4, :cond_5b

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v6, p1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v6

    if-eqz v6, :cond_54

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    const/4 v0, 0x1

    :goto_3e
    if-nez v0, :cond_52

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    new-instance v1, Ljp/co/evangelion/nervhome/g;

    invoke-direct {v1}, Ljp/co/evangelion/nervhome/g;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/f;->c()V

    :cond_52
    monitor-exit v3
    :try_end_53
    .catchall {:try_start_4 .. :try_end_53} :catchall_58

    return-void

    :cond_54
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1b

    :catchall_58
    move-exception v0

    monitor-exit v3

    throw v0

    :cond_5b
    move v0, v1

    goto :goto_3e
.end method

.method public final synthetic add(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervhome/f;->a(Ljp/co/evangelion/nervhome/e;)V

    return-void
.end method

.method final b()V
    .registers 1

    invoke-super {p0}, Landroid/widget/ArrayAdapter;->clear()V

    return-void
.end method

.method final b(Ljp/co/evangelion/nervhome/e;)V
    .registers 2

    if-eqz p1, :cond_5

    invoke-super {p0, p1}, Landroid/widget/ArrayAdapter;->add(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public final c()V
    .registers 3

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/f;->getFilter()Landroid/widget/Filter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Filter;->filter(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final c(Ljp/co/evangelion/nervhome/e;)V
    .registers 8

    sget-object v2, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    monitor-enter v2

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v0, 0x0

    move v1, v0

    :goto_b
    if-ge v1, v3, :cond_4e

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v4, p1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    if-eqz v4, :cond_50

    iget-object v4, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v5}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/ComponentName;->flattenToString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_50

    sget-object v3, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    sget-object v0, Ljp/co/evangelion/nervhome/f;->a:Ljava/util/ArrayList;

    new-instance v1, Ljp/co/evangelion/nervhome/g;

    invoke-direct {v1}, Ljp/co/evangelion/nervhome/g;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/f;->c()V

    :cond_4e
    monitor-exit v2
    :try_end_4f
    .catchall {:try_start_3 .. :try_end_4f} :catchall_54

    return-void

    :cond_50
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_b

    :catchall_54
    move-exception v0

    monitor-exit v2

    throw v0
.end method

.method public final getFilter()Landroid/widget/Filter;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/f;->h:Ljp/co/evangelion/nervhome/h;

    if-nez v0, :cond_c

    new-instance v0, Ljp/co/evangelion/nervhome/h;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/h;-><init>(Ljp/co/evangelion/nervhome/f;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/f;->h:Ljp/co/evangelion/nervhome/h;

    :cond_c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/f;->h:Ljp/co/evangelion/nervhome/h;

    return-object v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 8

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    sget-object v1, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-virtual {p0, p3}, Ljp/co/evangelion/nervhome/f;->a(Landroid/view/ViewGroup;)V

    :cond_11
    sget-object v1, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-direct {p0, p3, v0}, Ljp/co/evangelion/nervhome/f;->a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)V

    :cond_1c
    sget-object v1, Ljp/co/evangelion/nervhome/f;->g:Ljava/util/HashMap;

    invoke-virtual {v1, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    move-object v2, v1

    check-cast v2, Ljp/co/evangelion/nervhome/CounterTextView;

    iget v3, v0, Ljp/co/evangelion/nervhome/e;->b:I

    iget v0, v0, Ljp/co/evangelion/nervhome/e;->c:I

    invoke-virtual {v2, v3, v0}, Ljp/co/evangelion/nervhome/CounterTextView;->a(II)V

    return-object v1
.end method

.method public final synthetic remove(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervhome/f;->c(Ljp/co/evangelion/nervhome/e;)V

    return-void
.end method
