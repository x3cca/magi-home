.class final Lmobi/intuitit/android/widget/u;
.super Landroid/content/AsyncQueryHandler;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/s;


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/s;Landroid/content/ContentResolver;)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/u;->a:Lmobi/intuitit/android/widget/s;

    invoke-direct {p0, p2}, Landroid/content/AsyncQueryHandler;-><init>(Landroid/content/ContentResolver;)V

    return-void
.end method


# virtual methods
.method protected final onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V
    .registers 6

    invoke-super {p0, p1, p2, p3}, Landroid/content/AsyncQueryHandler;->onQueryComplete(ILjava/lang/Object;Landroid/database/Cursor;)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/u;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v0}, Lmobi/intuitit/android/widget/s;->d(Lmobi/intuitit/android/widget/s;)Lmobi/intuitit/android/widget/BoundRemoteViews;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/u;->a:Lmobi/intuitit/android/widget/s;

    invoke-static {v1}, Lmobi/intuitit/android/widget/s;->c(Lmobi/intuitit/android/widget/s;)Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v0, p3, v1}, Lmobi/intuitit/android/widget/BoundRemoteViews;->a(Landroid/database/Cursor;Landroid/content/Context;)V

    invoke-interface {p3}, Landroid/database/Cursor;->close()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/u;->a:Lmobi/intuitit/android/widget/s;

    invoke-virtual {v0}, Landroid/widget/BaseAdapter;->notifyDataSetInvalidated()V

    return-void
.end method
