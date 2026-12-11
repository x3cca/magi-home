.class public final Lmobi/intuitit/android/widget/k;
.super Lmobi/intuitit/android/widget/e;


# static fields
.field static g:Lmobi/intuitit/android/widget/d;


# instance fields
.field final a:Landroid/view/LayoutInflater;

.field final b:I

.field final c:I

.field final d:I

.field e:[Lmobi/intuitit/android/widget/m;

.field f:Z

.field public h:Ljava/util/ArrayList;

.field public final i:Z

.field final j:I

.field k:Landroid/content/ComponentName;

.field final l:Landroid/os/Handler;

.field final m:Ljava/lang/Runnable;

.field private final n:Landroid/content/ContentResolver;

.field private final o:Landroid/content/Intent;

.field private final p:Lmobi/intuitit/android/widget/o;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v0

    sput-object v0, Lmobi/intuitit/android/widget/k;->g:Lmobi/intuitit/android/widget/d;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ComponentName;II)V
    .registers 9

    const/4 v2, 0x0

    const/4 v1, -0x1

    invoke-direct {p0}, Lmobi/intuitit/android/widget/e;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lmobi/intuitit/android/widget/k;->f:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->l:Landroid/os/Handler;

    new-instance v0, Lmobi/intuitit/android/widget/l;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/l;-><init>(Lmobi/intuitit/android/widget/k;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->m:Ljava/lang/Runnable;

    iput p4, p0, Lmobi/intuitit/android/widget/k;->c:I

    iput p5, p0, Lmobi/intuitit/android/widget/k;->d:I

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->n:Landroid/content/ContentResolver;

    iput-object p2, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    iput-object p3, p0, Lmobi/intuitit/android/widget/k;->k:Landroid/content/ComponentName;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->a:Landroid/view/LayoutInflater;

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_DATA_PROVIDER_ALLOW_REQUERY"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lmobi/intuitit/android/widget/k;->f:Z

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_LAYOUT_ID"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/k;->b:I

    iget v0, p0, Lmobi/intuitit/android/widget/k;->b:I

    if-gtz v0, :cond_4d

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "The passed layout id is illegal"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4d
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_CHILDREN_CLICKABLE"

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lmobi/intuitit/android/widget/k;->i:Z

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_ACTION_VIEW_URI_INDEX"

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lmobi/intuitit/android/widget/k;->j:I

    invoke-direct {p0, p2}, Lmobi/intuitit/android/widget/k;->a(Landroid/content/Intent;)V

    new-instance v0, Lmobi/intuitit/android/widget/o;

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->n:Landroid/content/ContentResolver;

    invoke-direct {v0, p0, v1}, Lmobi/intuitit/android/widget/o;-><init>(Lmobi/intuitit/android/widget/k;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->p:Lmobi/intuitit/android/widget/o;

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->l:Landroid/os/Handler;

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private a(Landroid/content/Intent;)V
    .registers 14

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_VIEW_TYPES"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v1

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_VIEW_IDS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v2

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_CURSOR_INDICES"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v3

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_DEFAULT_RESOURCES"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v4

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_VIEW_CLICKABLE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBooleanArrayExtra(Ljava/lang/String;)[Z

    move-result-object v5

    if-eqz v1, :cond_24

    if-eqz v2, :cond_24

    if-nez v3, :cond_2c

    :cond_24
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A mapping component is missing"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c
    array-length v0, v1

    array-length v6, v2

    if-ne v0, v6, :cond_34

    array-length v0, v1

    array-length v6, v3

    if-eq v0, v6, :cond_3c

    :cond_34
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Mapping inconsistent"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3c
    array-length v6, v1

    new-array v0, v6, [Lmobi/intuitit/android/widget/m;

    iput-object v0, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    add-int/lit8 v0, v6, -0x1

    :goto_43
    if-ltz v0, :cond_57

    iget-object v7, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    new-instance v8, Lmobi/intuitit/android/widget/m;

    aget v9, v1, v0

    aget v10, v2, v0

    aget v11, v3, v0

    invoke-direct {v8, p0, v9, v10, v11}, Lmobi/intuitit/android/widget/m;-><init>(Lmobi/intuitit/android/widget/k;III)V

    aput-object v8, v7, v0

    add-int/lit8 v0, v0, -0x1

    goto :goto_43

    :cond_57
    if-eqz v5, :cond_6b

    array-length v0, v5

    if-ne v0, v6, :cond_6b

    add-int/lit8 v0, v6, -0x1

    :goto_5e
    if-ltz v0, :cond_6b

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    aget-object v1, v1, v0

    aget-boolean v2, v5, v0

    iput-boolean v2, v1, Lmobi/intuitit/android/widget/m;->e:Z

    add-int/lit8 v0, v0, -0x1

    goto :goto_5e

    :cond_6b
    if-eqz v4, :cond_7f

    array-length v0, v4

    if-ne v0, v6, :cond_7f

    add-int/lit8 v0, v6, -0x1

    :goto_72
    if-ltz v0, :cond_7f

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    aget-object v1, v1, v0

    aget v2, v4, v0

    iput v2, v1, Lmobi/intuitit/android/widget/m;->c:I

    add-int/lit8 v0, v0, -0x1

    goto :goto_72

    :cond_7f
    return-void
.end method

.method static synthetic a(Lmobi/intuitit/android/widget/k;)V
    .registers 10

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    if-eqz v0, :cond_38

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->p:Lmobi/intuitit/android/widget/o;

    const/4 v1, 0x1

    const-string v2, "cookie"

    iget-object v3, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    const-string v4, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    const-string v5, "mobi.intuitit.android.hpp.EXTRA_PROJECTION"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    const-string v6, "mobi.intuitit.android.hpp.EXTRA_SELECTION"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    const-string v7, "mobi.intuitit.android.hpp.EXTRA_SELECTION_ARGUMENTS"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lmobi/intuitit/android/widget/k;->o:Landroid/content/Intent;

    const-string v8, "mobi.intuitit.android.hpp.EXTRA_SORT_ORDER"

    invoke-virtual {v7, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {v0 .. v7}, Landroid/content/AsyncQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    :cond_38
    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    const-string v0, "LauncherPP_WLA"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "notifyToRegenerate widgetId = "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p0, Lmobi/intuitit/android/widget/k;->c:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->l:Landroid/os/Handler;

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->m:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final b()V
    .registers 3

    sget-object v0, Lmobi/intuitit/android/widget/k;->g:Lmobi/intuitit/android/widget/d;

    iget v1, p0, Lmobi/intuitit/android/widget/k;->c:I

    invoke-virtual {v0, v1}, Lmobi/intuitit/android/widget/d;->a(I)Ljava/lang/String;

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final c()V
    .registers 3

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const-string v0, "LauncherPP_WLA"

    const-string v1, "clearDataCache"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final getCount()I
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getItemViewType(I)I
    .registers 3

    const/4 v0, 0x0

    return v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 17

    const-wide/16 v11, 0x3e8

    const/4 v3, 0x0

    if-nez p2, :cond_6a

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->a:Landroid/view/LayoutInflater;

    iget v2, p0, Lmobi/intuitit/android/widget/k;->b:I

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    new-instance v1, Lmobi/intuitit/android/widget/r;

    iget-object v2, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    array-length v2, v2

    invoke-direct {v1, v2}, Lmobi/intuitit/android/widget/r;-><init>(I)V

    invoke-virtual {p2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    move-object v4, v1

    :goto_19
    invoke-virtual {p0}, Lmobi/intuitit/android/widget/k;->getCount()I

    move-result v1

    if-ge p1, v1, :cond_c0

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    if-eqz v1, :cond_c0

    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    move v5, v1

    :goto_2d
    if-ltz v5, :cond_a7

    :try_start_2f
    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->e:[Lmobi/intuitit/android/widget/m;

    aget-object v7, v1, v5

    iget-object v1, v4, Lmobi/intuitit/android/widget/r;->a:[Landroid/view/View;

    aget-object v1, v1, v5

    if-eqz v1, :cond_72

    iget-object v1, v4, Lmobi/intuitit/android/widget/r;->a:[Landroid/view/View;

    aget-object v2, v1, v5

    :goto_3d
    iget-object v1, p0, Lmobi/intuitit/android/widget/k;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/intuitit/android/widget/q;

    iget-object v1, v1, Lmobi/intuitit/android/widget/q;->a:[Lmobi/intuitit/android/widget/p;

    aget-object v8, v1, v5

    iget v1, v7, Lmobi/intuitit/android/widget/m;->a:I

    packed-switch v1, :pswitch_data_1cc

    :cond_4e
    :goto_4e
    const/4 v1, 0x0

    iput-object v1, v4, Lmobi/intuitit/android/widget/r;->b:Ljava/lang/Object;

    iget-boolean v1, p0, Lmobi/intuitit/android/widget/k;->i:Z

    if-eqz v1, :cond_1c2

    iget-boolean v1, v7, Lmobi/intuitit/android/widget/m;->e:Z

    if-eqz v1, :cond_1c2

    iget-object v1, v8, Lmobi/intuitit/android/widget/p;->b:Ljava/lang/String;

    invoke-virtual {v2, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    new-instance v1, Lmobi/intuitit/android/widget/n;

    invoke-direct {v1, p0}, Lmobi/intuitit/android/widget/n;-><init>(Lmobi/intuitit/android/widget/k;)V

    invoke-virtual {v2, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :try_end_66
    .catch Ljava/lang/OutOfMemoryError; {:try_start_2f .. :try_end_66} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_66} :catch_d6

    :cond_66
    :goto_66
    add-int/lit8 v1, v5, -0x1

    move v5, v1

    goto :goto_2d

    :cond_6a
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/intuitit/android/widget/r;

    move-object v4, v1

    goto :goto_19

    :cond_72
    :try_start_72
    iget v1, v7, Lmobi/intuitit/android/widget/m;->b:I

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    iget-object v1, v4, Lmobi/intuitit/android/widget/r;->a:[Landroid/view/View;

    aput-object v2, v1, v5
    :try_end_7c
    .catch Ljava/lang/OutOfMemoryError; {:try_start_72 .. :try_end_7c} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_72 .. :try_end_7c} :catch_d6

    goto :goto_3d

    :catch_7d
    move-exception v1

    const-string v2, "LauncherPP_WLA"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "****** freeMemory = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v4

    div-long/2addr v4, v11

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Kb"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->gc()V

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    :cond_a7
    :goto_a7
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v1

    const-wide/32 v3, 0x7a120

    cmp-long v1, v1, v3

    if-gez v1, :cond_c0

    const-string v1, "LauncherPP_WLA"

    const-string v2, "force gargabe collecting below 500kb"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_c0
    return-object p2

    :pswitch_c1
    :try_start_c1
    instance-of v1, v2, Landroid/widget/TextView;

    if-eqz v1, :cond_4e

    iget-object v1, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    if-eqz v1, :cond_fe

    move-object v0, v2

    check-cast v0, Landroid/widget/TextView;

    move-object v1, v0

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_d4
    .catch Ljava/lang/OutOfMemoryError; {:try_start_c1 .. :try_end_d4} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_c1 .. :try_end_d4} :catch_d6

    goto/16 :goto_4e

    :catch_d6
    move-exception v1

    const-string v2, "LauncherPP_WLA"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "****** freeMemory = "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Runtime;->freeMemory()J

    move-result-wide v4

    div-long/2addr v4, v11

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Kb"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_a7

    :cond_fe
    :try_start_fe
    move-object v0, v2

    check-cast v0, Landroid/widget/TextView;

    move-object v1, v0

    iget v3, v7, Lmobi/intuitit/android/widget/m;->c:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_4e

    :pswitch_109
    instance-of v1, v2, Landroid/widget/TextView;

    if-eqz v1, :cond_4e

    iget-object v1, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    if-eqz v1, :cond_11e

    move-object v0, v2

    check-cast v0, Landroid/widget/TextView;

    move-object v1, v0

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, Landroid/text/Spanned;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_4e

    :cond_11e
    move-object v0, v2

    check-cast v0, Landroid/widget/TextView;

    move-object v1, v0

    iget v3, v7, Lmobi/intuitit/android/widget/m;->c:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    goto/16 :goto_4e

    :pswitch_129
    instance-of v1, v2, Landroid/widget/ImageView;

    if-eqz v1, :cond_4e

    move-object v0, v2

    check-cast v0, Landroid/widget/ImageView;

    move-object v1, v0

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    if-eqz v3, :cond_144

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, [B

    const/4 v9, 0x0

    array-length v10, v3

    invoke-static {v3, v9, v10}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto/16 :goto_4e

    :cond_144
    iget v3, v7, Lmobi/intuitit/android/widget/m;->c:I

    if-lez v3, :cond_14f

    iget v3, v7, Lmobi/intuitit/android/widget/m;->c:I

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    goto/16 :goto_4e

    :cond_14f
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :pswitch_155
    instance-of v1, v2, Landroid/widget/ImageView;

    if-eqz v1, :cond_4e

    move-object v0, v2

    check-cast v0, Landroid/widget/ImageView;

    move-object v1, v0

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    if-eqz v3, :cond_17c

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    const-string v9, ""

    invoke-virtual {v3, v9}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17c

    sget-object v9, Lmobi/intuitit/android/widget/k;->g:Lmobi/intuitit/android/widget/d;

    iget v10, p0, Lmobi/intuitit/android/widget/k;->c:I

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v9, v6, v10, v3}, Lmobi/intuitit/android/widget/d;->a(Landroid/content/Context;ILjava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :cond_17c
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :pswitch_182
    instance-of v1, v2, Landroid/widget/ImageView;

    if-eqz v1, :cond_4e

    move-object v0, v2

    check-cast v0, Landroid/widget/ImageView;

    move-object v1, v0

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-lez v3, :cond_1a9

    sget-object v9, Lmobi/intuitit/android/widget/k;->g:Lmobi/intuitit/android/widget/d;

    iget v10, p0, Lmobi/intuitit/android/widget/k;->c:I

    iget-object v3, v8, Lmobi/intuitit/android/widget/p;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v9, v6, v10, v3}, Lmobi/intuitit/android/widget/d;->a(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :cond_1a9
    iget v3, v7, Lmobi/intuitit/android/widget/m;->c:I

    if-lez v3, :cond_1bc

    sget-object v3, Lmobi/intuitit/android/widget/k;->g:Lmobi/intuitit/android/widget/d;

    iget v9, p0, Lmobi/intuitit/android/widget/k;->c:I

    iget v10, v7, Lmobi/intuitit/android/widget/m;->c:I

    invoke-virtual {v3, v6, v9, v10}, Lmobi/intuitit/android/widget/d;->a(Landroid/content/Context;II)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :cond_1bc
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_4e

    :cond_1c2
    iget v1, p0, Lmobi/intuitit/android/widget/k;->j:I

    if-ltz v1, :cond_66

    iget-object v1, v8, Lmobi/intuitit/android/widget/p;->b:Ljava/lang/String;

    iput-object v1, v4, Lmobi/intuitit/android/widget/r;->b:Ljava/lang/Object;
    :try_end_1ca
    .catch Ljava/lang/OutOfMemoryError; {:try_start_fe .. :try_end_1ca} :catch_7d
    .catch Ljava/lang/Exception; {:try_start_fe .. :try_end_1ca} :catch_d6

    goto/16 :goto_66

    :pswitch_data_1cc
    .packed-switch 0x64
        :pswitch_c1
        :pswitch_129
        :pswitch_182
        :pswitch_155
        :pswitch_109
    .end packed-switch
.end method

.method public final getViewTypeCount()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method
