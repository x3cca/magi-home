.class public final Lmobi/intuitit/android/widget/s;
.super Lmobi/intuitit/android/widget/e;


# instance fields
.field a:Landroid/content/ComponentName;

.field final b:Landroid/os/Handler;

.field final c:Ljava/lang/Runnable;

.field private d:Lmobi/intuitit/android/widget/BoundRemoteViews;

.field private final e:Landroid/content/Context;

.field private f:Landroid/content/Intent;

.field private final g:Lmobi/intuitit/android/widget/u;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/ComponentName;)V
    .registers 6

    invoke-direct {p0}, Lmobi/intuitit/android/widget/e;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->b:Landroid/os/Handler;

    new-instance v0, Lmobi/intuitit/android/widget/t;

    invoke-direct {v0, p0}, Lmobi/intuitit/android/widget/t;-><init>(Lmobi/intuitit/android/widget/s;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->c:Ljava/lang/Runnable;

    iput-object p1, p0, Lmobi/intuitit/android/widget/s;->e:Landroid/content/Context;

    iput-object p3, p0, Lmobi/intuitit/android/widget/s;->a:Landroid/content/ComponentName;

    iput-object p2, p0, Lmobi/intuitit/android/widget/s;->f:Landroid/content/Intent;

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_LAYOUT_REMOTEVIEWS"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/BoundRemoteViews;

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    new-instance v0, Lmobi/intuitit/android/widget/u;

    iget-object v1, p0, Lmobi/intuitit/android/widget/s;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lmobi/intuitit/android/widget/u;-><init>(Lmobi/intuitit/android/widget/s;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->g:Lmobi/intuitit/android/widget/u;

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->b:Landroid/os/Handler;

    iget-object v1, p0, Lmobi/intuitit/android/widget/s;->c:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->f:Landroid/content/Intent;

    return-object v0
.end method

.method static synthetic b(Lmobi/intuitit/android/widget/s;)Lmobi/intuitit/android/widget/u;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->g:Lmobi/intuitit/android/widget/u;

    return-object v0
.end method

.method static synthetic c(Lmobi/intuitit/android/widget/s;)Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->e:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic d(Lmobi/intuitit/android/widget/s;)Lmobi/intuitit/android/widget/BoundRemoteViews;
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    return-object v0
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 3

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->b:Landroid/os/Handler;

    iget-object v1, p0, Lmobi/intuitit/android/widget/s;->c:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_8
    .catchall {:try_start_1 .. :try_end_8} :catchall_a

    monitor-exit p0

    return-void

    :catchall_a
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final a(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_LAYOUT_REMOTEVIEWS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a()V

    :cond_11
    iput-object p1, p0, Lmobi/intuitit/android/widget/s;->f:Landroid/content/Intent;

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_ITEM_LAYOUT_REMOTEVIEWS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/BoundRemoteViews;

    iput-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->b:Landroid/os/Handler;

    iget-object v1, p0, Lmobi/intuitit/android/widget/s;->c:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_24
    return-void
.end method

.method public final b()V
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a()V

    return-void
.end method

.method public final c()V
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a()V

    return-void
.end method

.method public final getCount()I
    .registers 2

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->b()I

    move-result v0

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0, p1}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(I)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    return-object v0
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0, p1}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(I)V

    if-nez p2, :cond_10

    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    iget-object v1, p0, Lmobi/intuitit/android/widget/s;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lmobi/intuitit/android/widget/SimpleRemoteViews;->a(Landroid/content/Context;)Landroid/view/View;

    move-result-object p2

    :goto_f
    return-object p2

    :cond_10
    iget-object v0, p0, Lmobi/intuitit/android/widget/s;->d:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-virtual {v0, p2}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(Landroid/view/View;)V

    goto :goto_f
.end method
