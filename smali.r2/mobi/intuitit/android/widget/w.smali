.class final Lmobi/intuitit/android/widget/w;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/animation/Animation$AnimationListener;


# instance fields
.field a:Landroid/content/Intent;

.field final synthetic b:Lmobi/intuitit/android/widget/v;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/v;Landroid/content/Intent;)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/w;->b:Lmobi/intuitit/android/widget/v;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmobi/intuitit/android/widget/w;->a:Landroid/content/Intent;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/view/animation/Animation;)V
    .registers 6

    const/4 v3, 0x0

    iget-object v0, p0, Lmobi/intuitit/android/widget/w;->b:Lmobi/intuitit/android/widget/v;

    iget-object v0, v0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/w;->a:Landroid/content/Intent;

    const-string v2, "mobi.intuitit.android.hpp.NOTIFICATION_TWEEN_ANIMATION_ENDED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    iput-object v3, p0, Lmobi/intuitit/android/widget/w;->a:Landroid/content/Intent;

    invoke-virtual {p1, v3}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    return-void
.end method

.method public final onAnimationRepeat(Landroid/view/animation/Animation;)V
    .registers 5

    iget-object v0, p0, Lmobi/intuitit/android/widget/w;->b:Lmobi/intuitit/android/widget/v;

    iget-object v0, v0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/w;->a:Landroid/content/Intent;

    const-string v2, "mobi.intuitit.android.hpp.NOTIFICATION_TWEEN_ANIMATION_REPEATED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method public final onAnimationStart(Landroid/view/animation/Animation;)V
    .registers 5

    iget-object v0, p0, Lmobi/intuitit/android/widget/w;->b:Lmobi/intuitit/android/widget/v;

    iget-object v0, v0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lmobi/intuitit/android/widget/w;->a:Landroid/content/Intent;

    const-string v2, "mobi.intuitit.android.hpp.NOTIFICATION_TWEEN_ANIMATION_STARTED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method
