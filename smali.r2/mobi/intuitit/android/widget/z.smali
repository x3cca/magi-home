.class final Lmobi/intuitit/android/widget/z;
.super Ljava/lang/Object;


# instance fields
.field a:Landroid/widget/AbsListView;

.field b:I

.field c:Landroid/database/ContentObserver;

.field d:Landroid/os/Handler;

.field e:Lmobi/intuitit/android/widget/e;

.field f:Ljava/lang/CharSequence;

.field final synthetic g:Lmobi/intuitit/android/widget/WidgetSpace;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/WidgetSpace;)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/z;->g:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lmobi/intuitit/android/widget/z;->a:Landroid/widget/AbsListView;

    const/4 v0, -0x1

    iput v0, p0, Lmobi/intuitit/android/widget/z;->b:I

    return-void
.end method
