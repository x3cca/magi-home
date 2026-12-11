.class public final Lmobi/intuitit/android/widget/i;
.super Landroid/database/ContentObserver;


# instance fields
.field a:Lmobi/intuitit/android/widget/j;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Lmobi/intuitit/android/widget/j;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    iput-object p2, p0, Lmobi/intuitit/android/widget/i;->a:Lmobi/intuitit/android/widget/j;

    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .registers 4

    iget-object v0, p0, Lmobi/intuitit/android/widget/i;->a:Lmobi/intuitit/android/widget/j;

    if-eqz v0, :cond_11

    const-string v0, "WidgetContentObserver"

    const-string v1, "onChange"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmobi/intuitit/android/widget/i;->a:Lmobi/intuitit/android/widget/j;

    invoke-interface {v0}, Lmobi/intuitit/android/widget/j;->a()V

    :goto_10
    return-void

    :cond_11
    const-string v0, "WidgetContentObserver"

    const-string v1, "onChange -> no listerner"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10
.end method
