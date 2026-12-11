.class final Lmobi/intuitit/android/widget/aa;
.super Landroid/content/BroadcastReceiver;

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/WidgetSpace;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/WidgetSpace;)V
    .registers 2

    iput-object p1, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private declared-synchronized a(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;
    .registers 8

    const/4 v1, 0x0

    monitor-enter p0

    :try_start_2
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    if-eqz v0, :cond_32

    const/4 v3, 0x0

    iput-object v3, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    iget-object v4, v0, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    invoke-virtual {v3, v4}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    const/4 v3, 0x0

    iput-object v3, v0, Lmobi/intuitit/android/widget/z;->d:Landroid/os/Handler;

    const/4 v3, 0x0

    iput-object v3, v0, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    iget-object v3, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    if-eqz v3, :cond_2d

    iget-object v0, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/e;->b()V

    :cond_2d
    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_32} :catch_35
    .catchall {:try_start_2 .. :try_end_32} :catchall_3e

    :cond_32
    move-object v0, v1

    :goto_33
    monitor-exit p0

    return-object v0

    :catch_35
    move-exception v0

    :try_start_36
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    :try_end_3c
    .catchall {:try_start_36 .. :try_end_3c} :catchall_3e

    move-result-object v0

    goto :goto_33

    :catchall_3e
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private declared-synchronized a(Landroid/content/Context;Landroid/content/Intent;Landroid/appwidget/AppWidgetHostView;)Ljava/lang/String;
    .registers 16

    monitor-enter p0

    :try_start_1
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_VIEW_ID"

    const/4 v1, -0x1

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    if-gtz v5, :cond_e

    const-string v0, "Dummy view id needed."
    :try_end_c
    .catchall {:try_start_1 .. :try_end_c} :catchall_18f

    :goto_c
    monitor-exit p0

    return-object v0

    :cond_e
    :try_start_e
    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    iget-object v3, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I
    :try_end_17
    .catchall {:try_start_e .. :try_end_17} :catchall_18f

    move-result v4

    :try_start_18
    iget-object v0, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_36

    const-string v0, "Dummy view needed."

    goto :goto_c

    :cond_36
    instance-of v2, v0, Landroid/widget/AbsListView;

    if-eqz v2, :cond_f7

    check-cast v0, Landroid/widget/AbsListView;

    move-object v8, v0

    :goto_3d
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    if-nez v0, :cond_165

    const/4 v2, 0x1

    move v7, v2

    :goto_4f
    if-eqz v7, :cond_178

    new-instance v6, Lmobi/intuitit/android/widget/z;

    iget-object v0, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-direct {v6, v0}, Lmobi/intuitit/android/widget/z;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;)V

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_LAYOUT_REMOTEVIEWS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_169

    new-instance v0, Lmobi/intuitit/android/widget/s;

    invoke-direct {v0, v1, p2, v3}, Lmobi/intuitit/android/widget/s;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ComponentName;)V

    :goto_65
    new-instance v1, Lmobi/intuitit/android/widget/ab;

    invoke-direct {v1, p0, v0}, Lmobi/intuitit/android/widget/ab;-><init>(Lmobi/intuitit/android/widget/aa;Lmobi/intuitit/android/widget/e;)V

    new-instance v2, Lmobi/intuitit/android/widget/i;

    iget-object v10, v6, Lmobi/intuitit/android/widget/z;->d:Landroid/os/Handler;

    invoke-direct {v2, v10, v1}, Lmobi/intuitit/android/widget/i;-><init>(Landroid/os/Handler;Lmobi/intuitit/android/widget/j;)V

    iput-object v2, v6, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const/4 v10, 0x1

    iget-object v11, v6, Lmobi/intuitit/android/widget/z;->c:Landroid/database/ContentObserver;

    invoke-virtual {v2, v1, v10, v11}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iput-object v0, v6, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    const-string v0, "WidgetSpace"

    const-string v1, "makeScrollable : recreate listview adapter"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-object v1, v6

    :goto_91
    iget-object v0, v1, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    invoke-virtual {v8, v0}, Landroid/widget/AbsListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, v1, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    instance-of v0, v0, Lmobi/intuitit/android/widget/k;

    if-eqz v0, :cond_ac

    iget-object v0, v1, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    check-cast v0, Lmobi/intuitit/android/widget/k;

    iget-boolean v0, v0, Lmobi/intuitit/android/widget/k;->i:Z

    if-nez v0, :cond_ac

    new-instance v0, Lmobi/intuitit/android/widget/ac;

    invoke-direct {v0, p0, v3, v4, v5}, Lmobi/intuitit/android/widget/ac;-><init>(Lmobi/intuitit/android/widget/aa;Landroid/content/ComponentName;II)V

    invoke-virtual {v8, v0}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    :cond_ac
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/AdapterView;->setFocusableInTouchMode(Z)V

    invoke-virtual {v8, p0}, Landroid/widget/AbsListView;->setOnScrollListener(Landroid/widget/AbsListView$OnScrollListener;)V

    iput v4, v1, Lmobi/intuitit/android/widget/z;->b:I

    iput-object v8, v1, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    iput-object v9, v1, Lmobi/intuitit/android/widget/z;->f:Ljava/lang/CharSequence;

    sget-object v0, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v0, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_POSITION"

    const/4 v2, -0x1

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_ca

    invoke-virtual {v8, v0}, Landroid/widget/AdapterView;->setSelection(I)V

    :cond_ca
    if-nez v7, :cond_d7

    iget-object v0, v1, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    instance-of v0, v0, Lmobi/intuitit/android/widget/k;

    if-eqz v0, :cond_d7

    iget-object v0, v1, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/e;->a()V

    :cond_d7
    invoke-static {}, Ljava/lang/System;->gc()V

    const-string v0, "WidgetSpace"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AFTER ADDING, Our Scrollable widgets array contains:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    sget-object v2, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto/16 :goto_c

    :cond_f7
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_REMOTEVIEWS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_122

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_REMOTEVIEWS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/SimpleRemoteViews;

    invoke-virtual {v0, v1}, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Landroid/widget/AbsListView;

    if-eqz v2, :cond_11b

    check-cast v0, Landroid/widget/AbsListView;

    invoke-direct {p0, p3, v5, v0}, Lmobi/intuitit/android/widget/aa;->a(Landroid/view/ViewGroup;ILandroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_11f

    const-string v0, "Cannot replace the dummy with the list view inflated from the passed RemoteViews."
    :try_end_119
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_119} :catch_171
    .catchall {:try_start_18 .. :try_end_119} :catchall_18f

    goto/16 :goto_c

    :cond_11b
    :try_start_11b
    const-string v0, "could not create AbsListView from the passed RemoteViews"
    :try_end_11d
    .catchall {:try_start_11b .. :try_end_11d} :catchall_18f

    goto/16 :goto_c

    :cond_11f
    move-object v8, v0

    goto/16 :goto_3d

    :cond_122
    :try_start_122
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_LAYOUT_ID"

    const/4 v2, -0x1

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-gtz v0, :cond_148

    new-instance v0, Landroid/widget/ListView;

    iget-object v2, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/ListView;->setCacheColorHint(I)V

    invoke-direct {p0, p3, v5, v0}, Lmobi/intuitit/android/widget/aa;->a(Landroid/view/ViewGroup;ILandroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_146

    :goto_140
    if-nez v0, :cond_195

    const-string v0, "Cannot create the default list view."

    goto/16 :goto_c

    :cond_146
    const/4 v0, 0x0

    goto :goto_140

    :cond_148
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    const/4 v6, 0x0

    invoke-virtual {v2, v0, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    instance-of v2, v0, Landroid/widget/AbsListView;

    if-eqz v2, :cond_161

    check-cast v0, Landroid/widget/AbsListView;

    invoke-direct {p0, p3, v5, v0}, Lmobi/intuitit/android/widget/aa;->a(Landroid/view/ViewGroup;ILandroid/view/View;)Z

    move-result v2

    if-nez v2, :cond_192

    const-string v0, "Cannot replace the dummy with the list view inflated from the passed layout resource id."
    :try_end_15f
    .catch Ljava/lang/Exception; {:try_start_122 .. :try_end_15f} :catch_171
    .catchall {:try_start_122 .. :try_end_15f} :catchall_18f

    goto/16 :goto_c

    :cond_161
    :try_start_161
    const-string v0, "Cannot inflate a list view from the passed layout resource id."
    :try_end_163
    .catchall {:try_start_161 .. :try_end_163} :catchall_18f

    goto/16 :goto_c

    :cond_165
    const/4 v2, 0x0

    move v7, v2

    goto/16 :goto_4f

    :cond_169
    :try_start_169
    new-instance v0, Lmobi/intuitit/android/widget/k;

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Lmobi/intuitit/android/widget/k;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ComponentName;II)V
    :try_end_16f
    .catch Ljava/lang/Exception; {:try_start_169 .. :try_end_16f} :catch_171
    .catchall {:try_start_169 .. :try_end_16f} :catchall_18f

    goto/16 :goto_65

    :catch_171
    move-exception v0

    :try_start_172
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    :try_end_175
    .catchall {:try_start_172 .. :try_end_175} :catchall_18f

    move-result-object v0

    goto/16 :goto_c

    :cond_178
    :try_start_178
    const-string v1, "WidgetSpace"

    const-string v2, "makeScrollable : restore listview adapter"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v1, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    instance-of v1, v1, Lmobi/intuitit/android/widget/s;

    if-eqz v1, :cond_18c

    iget-object v1, v0, Lmobi/intuitit/android/widget/z;->e:Lmobi/intuitit/android/widget/e;

    check-cast v1, Lmobi/intuitit/android/widget/s;

    invoke-virtual {v1, p2}, Lmobi/intuitit/android/widget/s;->a(Landroid/content/Intent;)V
    :try_end_18c
    .catch Ljava/lang/Exception; {:try_start_178 .. :try_end_18c} :catch_171
    .catchall {:try_start_178 .. :try_end_18c} :catchall_18f

    :cond_18c
    move-object v1, v0

    goto/16 :goto_91

    :catchall_18f
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_192
    move-object v8, v0

    goto/16 :goto_3d

    :cond_195
    move-object v8, v0

    goto/16 :goto_3d
.end method

.method private static a(Landroid/content/Intent;)Ljava/lang/String;
    .registers 4

    :try_start_0
    const-string v0, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {p0, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_POSITION"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    sget-object v2, Lmobi/intuitit/android/widget/WidgetSpace;->h:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/z;

    if-eqz v0, :cond_1c

    iget-object v0, v0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setSelection(I)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1c} :catch_1e

    :cond_1c
    const/4 v0, 0x0

    :goto_1d
    return-object v0

    :catch_1e
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    goto :goto_1d
.end method

.method private a(Landroid/view/ViewGroup;ILandroid/view/View;)Z
    .registers 8

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    move v2, v0

    :goto_8
    if-ltz v2, :cond_22

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getId()I

    move-result v3

    if-ne v3, p2, :cond_23

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {p3, p2}, Landroid/view/View;->setId(I)V

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p3, v2, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    :cond_22
    return v1

    :cond_23
    instance-of v3, v0, Landroid/view/ViewGroup;

    if-eqz v3, :cond_33

    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, v0, p2, p3}, Lmobi/intuitit/android/widget/aa;->a(Landroid/view/ViewGroup;ILandroid/view/View;)Z

    move-result v0

    or-int/2addr v0, v1

    :goto_2e
    add-int/lit8 v1, v2, -0x1

    move v2, v1

    move v1, v0

    goto :goto_8

    :cond_33
    move v0, v1

    goto :goto_2e
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 9

    const/4 v3, -0x1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v0, "WidgetSpace - onReceive: "

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "appWidgetId"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_cb

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_APPWIDGET_ID"

    invoke-virtual {p2, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    move v1, v0

    :goto_26
    if-gez v1, :cond_30

    const-string v0, "WidgetSpace"

    const-string v1, "Scroll Provider cannot get a legal widget id"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2f
    return-void

    :cond_30
    iget-object v0, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0, v1}, Lmobi/intuitit/android/widget/WidgetSpace;->f(I)Landroid/appwidget/AppWidgetHostView;

    move-result-object v3

    if-nez v3, :cond_5d

    iget-object v0, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "mobi.intuitit.android.hpp.ERROR_SCROLL_CURSOR"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "mobi.intuitit.android.hpp.EXTRA_ERROR_MESSAGE"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Cannot find app widget with id: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_2f

    :cond_5d
    invoke-virtual {v3}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    iget-object v4, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const-string v0, "unknow action"

    const-string v5, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_START"

    invoke-static {v2, v5}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_86

    invoke-direct {p0, p1, p2, v3}, Lmobi/intuitit/android/widget/aa;->a(Landroid/content/Context;Landroid/content/Intent;Landroid/appwidget/AppWidgetHostView;)Ljava/lang/String;

    move-result-object v0

    :cond_71
    :goto_71
    if-nez v0, :cond_b1

    invoke-virtual {p2, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v0, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "mobi.intuitit.android.hpp.ACTION_FINISH"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_2f

    :cond_86
    const-string v3, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_SELECT_ITEM"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_93

    invoke-static {p2}, Lmobi/intuitit/android/widget/aa;->a(Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    goto :goto_71

    :cond_93
    const-string v3, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_CLOSE"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_a0

    invoke-direct {p0, p1, p2}, Lmobi/intuitit/android/widget/aa;->a(Landroid/content/Context;Landroid/content/Intent;)Ljava/lang/String;

    move-result-object v0

    goto :goto_71

    :cond_a0
    const-string v3, "mobi.intuitit.android.hpp.ACTION_SCROLL_WIDGET_CLEAR_IMAGE_CACHE"

    invoke-static {v2, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_71

    invoke-static {}, Lmobi/intuitit/android/widget/d;->a()Lmobi/intuitit/android/widget/d;

    move-result-object v0

    invoke-virtual {v0, v1}, Lmobi/intuitit/android/widget/d;->a(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_71

    :cond_b1
    invoke-virtual {p2, v4}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    iget-object v1, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "mobi.intuitit.android.hpp.ERROR_SCROLL_CURSOR"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "mobi.intuitit.android.hpp.EXTRA_ERROR_MESSAGE"

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_2f

    :cond_cb
    move v1, v0

    goto/16 :goto_26
.end method

.method public final onScroll(Landroid/widget/AbsListView;III)V
    .registers 5

    return-void
.end method

.method public final onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 5

    iget-object v1, p0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    if-nez p2, :cond_8

    const/4 v0, 0x1

    :goto_5
    iput-boolean v0, v1, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    return-void

    :cond_8
    const/4 v0, 0x0

    goto :goto_5
.end method
