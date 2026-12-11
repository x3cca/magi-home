.class public abstract Lmobi/intuitit/android/widget/WidgetSpace;
.super Landroid/view/ViewGroup;


# static fields
.field static h:Ljava/util/HashMap;


# instance fields
.field protected e:Z

.field f:Landroid/content/BroadcastReceiver;

.field g:Lmobi/intuitit/android/widget/aa;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;)V

    new-instance v0, Lmobi/intuitit/android/widget/v;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/v;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->f:Landroid/content/BroadcastReceiver;

    new-instance v0, Lmobi/intuitit/android/widget/aa;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/aa;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->g:Lmobi/intuitit/android/widget/aa;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance v0, Lmobi/intuitit/android/widget/v;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/v;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->f:Landroid/content/BroadcastReceiver;

    new-instance v0, Lmobi/intuitit/android/widget/aa;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/aa;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->g:Lmobi/intuitit/android/widget/aa;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Landroid/view/ViewGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v0, Lmobi/intuitit/android/widget/v;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/v;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->f:Landroid/content/BroadcastReceiver;

    new-instance v0, Lmobi/intuitit/android/widget/aa;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/aa;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->g:Lmobi/intuitit/android/widget/aa;

    return-void
.end method

.method private static a(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V
    .registers 3

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_4

    :goto_3
    return-void

    :catch_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3
.end method


# virtual methods
.method public final declared-synchronized C()Z
    .registers 5

    monitor-enter p0

    :try_start_1
    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_b
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    iget-object v1, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    if-eqz v1, :cond_34

    iget-object v1, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    invoke-virtual {v1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v1

    check-cast v1, Landroid/widget/ListAdapter;

    if-eqz v1, :cond_2e

    instance-of v3, v1, Lmobi/intuitit/android/widget/k;

    if-eqz v3, :cond_3b

    check-cast v1, Lmobi/intuitit/android/widget/k;

    invoke-virtual {v1}, Lmobi/intuitit/android/widget/k;->c()V

    :cond_2e
    :goto_2e
    iget-object v1, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    :cond_34
    const/4 v1, 0x0

    iput-object v1, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;
    :try_end_37
    .catchall {:try_start_1 .. :try_end_37} :catchall_38

    goto :goto_b

    :catchall_38
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_3b
    :try_start_3b
    instance-of v3, v1, Lmobi/intuitit/android/widget/s;

    if-eqz v3, :cond_2e

    check-cast v1, Lmobi/intuitit/android/widget/s;

    invoke-virtual {v1}, Lmobi/intuitit/android/widget/s;->c()V

    goto :goto_2e

    :cond_45
    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v0

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/d;->b()V

    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v0

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/d;->c()V

    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_56
    .catchall {:try_start_3b .. :try_end_56} :catchall_38

    const/4 v0, 0x0

    monitor-exit p0

    return v0
.end method

.method public final D()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_START_FRAME_ANIMATION"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_STOP_FRAME_ANIMATION"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_START_TWEEN_ANIMATION"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/intuitit/android/widget/WidgetSpace;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v1, Landroid/content/IntentFilter;

    invoke-direct {v1}, Landroid/content/IntentFilter;-><init>()V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_START"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_CLOSE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_CLEAR_IMAGE_CACHE"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v2, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_SELECT_ITEM"

    invoke-virtual {v1, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v2, p0, Lmobi/intuitit/android/widget/WidgetSpace;->g:Lmobi/intuitit/android/widget/aa;

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method public final E()V
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/WidgetSpace;->f:Landroid/content/BroadcastReceiver;

    invoke-static {v0, v1}, Lmobi/intuitit/android/widget/WidgetSpace;->a(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    iget-object v1, p0, Lmobi/intuitit/android/widget/WidgetSpace;->g:Lmobi/intuitit/android/widget/aa;

    invoke-static {v0, v1}, Lmobi/intuitit/android/widget/WidgetSpace;->a(Landroid/content/Context;Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method final a(II)Landroid/appwidget/AppWidgetHostView;
    .registers 8

    const/4 v3, 0x0

    if-gez p2, :cond_5

    move-object v0, v3

    :cond_4
    :goto_4
    return-object v0

    :cond_5
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_d

    move-object v0, v3

    goto :goto_4

    :cond_d
    instance-of v1, v0, Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_1b

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    if-eq v1, p2, :cond_4

    :cond_19
    move-object v0, v3

    goto :goto_4

    :cond_1b
    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_19

    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    move v4, v1

    :goto_2c
    if-ltz v4, :cond_19

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v1, v2, Landroid/appwidget/AppWidgetHostView;

    if-eqz v1, :cond_43

    move-object v1, v2

    check-cast v1, Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v1

    if-ne v1, p2, :cond_43

    check-cast v2, Landroid/appwidget/AppWidgetHostView;

    move-object v0, v2

    goto :goto_4

    :cond_43
    add-int/lit8 v1, v4, -0x1

    move v4, v1

    goto :goto_2c
.end method

.method final f(I)Landroid/appwidget/AppWidgetHostView;
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v1, v0

    :goto_7
    if-ltz v1, :cond_14

    invoke-virtual {p0, v1, p1}, Lmobi/intuitit/android/widget/WidgetSpace;->a(II)Landroid/appwidget/AppWidgetHostView;

    move-result-object v0

    if-eqz v0, :cond_10

    :goto_f
    return-object v0

    :cond_10
    add-int/lit8 v0, v1, -0x1

    move v1, v0

    goto :goto_7

    :cond_14
    const/4 v0, 0x0

    goto :goto_f
.end method

.method public final declared-synchronized g(I)Z
    .registers 4

    monitor-enter p0

    :try_start_1
    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    iget v0, v0, Lmobi/intuitit/android/widget/z;->b:I
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_20

    if-ne v0, p1, :cond_b

    const/4 v0, 0x1

    :goto_1c
    monitor-exit p0

    return v0

    :cond_1e
    const/4 v0, 0x0

    goto :goto_1c

    :catchall_20
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized h(I)Z
    .registers 8

    const/4 v2, 0x0

    monitor-enter p0

    :try_start_2
    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v1, v2

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    iget v4, v0, Lmobi/intuitit/android/widget/z;->b:I

    if-ne v4, p1, :cond_a7

    invoke-virtual {p0, p1}, Lmobi/intuitit/android/widget/WidgetSpace;->f(I)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1

    if-eqz v1, :cond_a5

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    if-eqz v1, :cond_8c

    iget-object v4, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    if-eqz v4, :cond_8c

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;
    :try_end_32
    .catchall {:try_start_2 .. :try_end_32} :catchall_a2

    move-result-object v1

    :try_start_33
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v4, v1, v5}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;
    :try_end_3b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_33 .. :try_end_3b} :catch_75
    .catchall {:try_start_33 .. :try_end_3b} :catchall_a2

    move-result-object v1

    :goto_3c
    if-nez v1, :cond_42

    :try_start_3e
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    :cond_42
    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    if-eqz v4, :cond_58

    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    if-eqz v4, :cond_4f

    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    invoke-virtual {v4}, Lmobi/intuitit/android/widget/e;->b()V

    :cond_4f
    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    const/4 v4, 0x0

    iput-object v4, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    :cond_58
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    invoke-virtual {v1, v4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v1, 0x0

    iput-object v1, v0, Lmobi/intuitit/android/widget/z;->d:Landroid/os/Handler;

    const/4 v1, 0x0

    iput-object v1, v0, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    iget-object v0, v0, Lmobi/intuitit/android/widget/z;->f:Ljava/lang/CharSequence;

    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    invoke-virtual {v1, p1}, Lmobi/intuitit/android/widget/d;->a(I)Ljava/lang/String;

    :goto_73
    move-object v1, v0

    goto :goto_d

    :catch_75
    move-exception v1

    const-string v1, "WidgetSpace"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "couldn\'t find widget id:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v2

    goto :goto_3c

    :cond_8c
    move-object v1, v2

    goto :goto_3c

    :cond_8e
    if-eqz v1, :cond_95

    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_95
    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v0

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/d;->b()V

    invoke-static {}, Ljava/lang/System;->gc()V
    :try_end_9f
    .catchall {:try_start_3e .. :try_end_9f} :catchall_a2

    const/4 v0, 0x0

    monitor-exit p0

    return v0

    :catchall_a2
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_a5
    move-object v1, v2

    goto :goto_3c

    :cond_a7
    move-object v0, v1

    goto :goto_73
.end method

.method public abstract l()I
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    return-void
.end method
