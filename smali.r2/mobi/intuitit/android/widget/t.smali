.class final Lmobi/intuitit/android/widget/t;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/s;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/s;)V
    .registers 2

    iput-object p1, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v0}, Lmobi/intuitit/android/widget/s;->b(Lmobi/intuitit/android/widget/s;)Lmobi/intuitit/android/widget/u;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "cookie"

    iget-object v3, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v3}, Lmobi/intuitit/android/widget/s;->a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;

    move-result-object v3

    const-string v4, "mobi.intuitit.android.hpp.EXTRA_DATA_URI"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    iget-object v4, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v4}, Lmobi/intuitit/android/widget/s;->a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;

    move-result-object v4

    const-string v5, "mobi.intuitit.android.hpp.EXTRA_PROJECTION"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v5}, Lmobi/intuitit/android/widget/s;->a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;

    move-result-object v5

    const-string v6, "mobi.intuitit.android.hpp.EXTRA_SELECTION"

    invoke-virtual {v5, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v6}, Lmobi/intuitit/android/widget/s;->a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;

    move-result-object v6

    const-string v7, "mobi.intuitit.android.hpp.EXTRA_SELECTION_ARGUMENTS"

    invoke-virtual {v6, v7}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    iget-object v7, p0, Lmobi/intuitit/android/widget/t;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v7}, Lmobi/intuitit/android/widget/s;->a(Lmobi/intuitit/android/widget/s;)Landroid/content/Intent;

    move-result-object v7

    const-string v8, "mobi.intuitit.android.hpp.EXTRA_SORT_ORDER"

    invoke-virtual {v7, v8}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {v0 .. v7}, Landroid/content/AsyncQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
