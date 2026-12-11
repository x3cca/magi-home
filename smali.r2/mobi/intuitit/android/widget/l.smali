.class final Lmobi/intuitit/android/widget/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/k;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/k;)V
    .registers 2

    iput-object p1, p0, Lmobi/intuitit/android/widget/l;->a:Lmobi/intuitit/android/widget/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    const-string v0, "LauncherPP_WLA"

    const-string v1, "mGenerateDataCacheRunnable start"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lmobi/intuitit/android/widget/l;->a:Lmobi/intuitit/android/widget/k;

    invoke-static {v0}, Lmobi/intuitit/android/widget/k;->a(Lmobi/intuitit/android/widget/k;)V

    const-string v0, "LauncherPP_WLA"

    const-string v1, "mGenerateDataCacheRunnable end"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
