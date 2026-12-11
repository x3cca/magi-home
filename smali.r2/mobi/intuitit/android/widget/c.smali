.class final Lmobi/intuitit/android/widget/c;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

.field private final b:I


# direct methods
.method public constructor <init>(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;I)V
    .registers 3

    iput-object p1, p0, Lmobi/intuitit/android/widget/c;->a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p2, p0, Lmobi/intuitit/android/widget/c;->b:I

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 8

    const/4 v2, 0x0

    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    aget v2, v0, v2

    iput v2, v1, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x1

    aget v0, v0, v2

    iput v0, v1, Landroid/graphics/Rect;->top:I

    iget v0, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/graphics/Rect;->right:I

    iget v0, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Landroid/graphics/Rect;->bottom:I

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v3, v1}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/c;->a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    iget-object v0, v0, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->a:Lmobi/intuitit/android/widget/BoundRemoteViews;

    invoke-static {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews;->b(Lmobi/intuitit/android/widget/BoundRemoteViews;)Lmobi/intuitit/android/widget/b;

    move-result-object v0

    iget v1, p0, Lmobi/intuitit/android/widget/c;->b:I

    iget-object v2, p0, Lmobi/intuitit/android/widget/c;->a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-virtual {v0, v1, v2}, Lmobi/intuitit/android/widget/b;->a(ILmobi/intuitit/android/widget/SimpleRemoteViews$Action;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lmobi/intuitit/android/widget/c;->a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-static {v1}, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->b(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_4a
    iget-object v0, p0, Lmobi/intuitit/android/widget/c;->a:Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;

    invoke-static {v0}, Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;->a(Lmobi/intuitit/android/widget/BoundRemoteViews$SetBoundOnClickIntent;)Landroid/app/PendingIntent;

    move-result-object v0

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;Landroid/app/PendingIntent$OnFinished;Landroid/os/Handler;)V
    :try_end_5a
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_4a .. :try_end_5a} :catch_5b

    :goto_5a
    return-void

    :catch_5b
    move-exception v0

    const-string v1, "SetOnClickPendingIntent"

    const-string v2, "Cannot send pending intent: "

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_5a
.end method
