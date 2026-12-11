.class final Lmobi/intuitit/android/widget/b;
.super Ljava/lang/Object;


# instance fields
.field final a:Ljava/util/ArrayList;

.field final b:Ljava/util/HashMap;

.field final synthetic c:Lmobi/intuitit/android/widget/BoundRemoteViews;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/BoundRemoteViews;Landroid/database/Cursor;Landroid/content/Context;)V
    .registers 10

    const/4 v2, 0x0

    iput-object p1, p0, Lmobi/intuitit/android/widget/b;->c:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p2, :cond_3d

    invoke-interface {p2}, Landroid/database/Cursor;->getCount()I

    move-result v0

    :goto_c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v1, p0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lmobi/intuitit/android/widget/b;->b:Ljava/util/HashMap;

    iget-object v4, p1, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a:Ljava/util/ArrayList;

    move v3, v2

    :goto_1d
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_4a

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    instance-of v1, v0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    if-eqz v1, :cond_3f

    iget-object v5, p0, Lmobi/intuitit/android/widget/b;->b:Ljava/util/HashMap;

    move-object v1, v0

    check-cast v1, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    invoke-virtual {v1, p3}, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->a(Landroid/content/Context;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v5, v0, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_39
    :goto_39
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1d

    :cond_3d
    move v0, v2

    goto :goto_c

    :cond_3f
    instance-of v1, v0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    if-eqz v1, :cond_39

    iget-object v1, p0, Lmobi/intuitit/android/widget/b;->b:Ljava/util/HashMap;

    const/4 v5, 0x0

    invoke-virtual {v1, v0, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_39

    :cond_4a
    if-eqz p2, :cond_91

    invoke-interface {p2}, Landroid/database/Cursor;->moveToFirst()Z

    :goto_4f
    invoke-interface {p2}, Landroid/database/Cursor;->isAfterLast()Z

    move-result v0

    if-nez v0, :cond_91

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    move v3, v2

    :goto_5b
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_88

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    instance-of v0, v1, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    if-eqz v0, :cond_79

    move-object v0, v1

    check-cast v0, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;

    invoke-virtual {v0, p2}, Lmobi/intuitit/android/widget/BoundRemoteViews$BindingAction;->a(Landroid/database/Cursor;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v5, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_75
    :goto_75
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_5b

    :cond_79
    instance-of v0, v1, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    if-eqz v0, :cond_75

    move-object v0, v1

    check-cast v0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-virtual {v0, p2}, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->a(Landroid/database/Cursor;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_75

    :cond_88
    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p2}, Landroid/database/Cursor;->moveToNext()Z

    goto :goto_4f

    :cond_91
    return-void
.end method

.method private static a(Ljava/util/HashMap;)V
    .registers 4

    invoke-virtual {p0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews$Action;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    instance-of v2, v0, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_8

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V

    goto :goto_8

    :cond_22
    invoke-virtual {p0}, Ljava/util/HashMap;->clear()V

    return-void
.end method


# virtual methods
.method public final a(ILmobi/intuitit/android/widget/SimpleRemoteViews$Action;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    const/4 v1, 0x0

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_13
    if-nez v0, :cond_1b

    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :cond_1b
    return-object v0

    :cond_1c
    move-object v0, v1

    goto :goto_13
.end method

.method public final a()V
    .registers 3

    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    invoke-static {v0}, Lmobi/intuitit/android/widget/b;->a(Ljava/util/HashMap;)V

    goto :goto_6

    :cond_16
    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/b;->b:Ljava/util/HashMap;

    invoke-static {v0}, Lmobi/intuitit/android/widget/b;->a(Ljava/util/HashMap;)V

    return-void
.end method
