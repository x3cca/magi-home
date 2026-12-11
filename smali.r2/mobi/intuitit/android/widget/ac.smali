.class final Lmobi/intuitit/android/widget/ac;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field a:Landroid/content/ComponentName;

.field b:I

.field c:I

.field final synthetic d:Lmobi/intuitit/android/widget/aa;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/aa;Landroid/content/ComponentName;II)V
    .registers 5

    iput-object p1, p0, Lmobi/intuitit/android/widget/ac;->d:Lmobi/intuitit/android/widget/aa;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lmobi/intuitit/android/widget/ac;->a:Landroid/content/ComponentName;

    iput p3, p0, Lmobi/intuitit/android/widget/ac;->b:I

    iput p4, p0, Lmobi/intuitit/android/widget/ac;->c:I

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 10

    :try_start_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lmobi/intuitit/android/widget/r;

    iget-object v0, v0, Lmobi/intuitit/android/widget/r;->b:Ljava/lang/Object;

    if-eqz v0, :cond_27

    instance-of v1, v0, Ljava/lang/String;

    if-eqz v1, :cond_27

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v0, p0, Lmobi/intuitit/android/widget/ac;->d:Lmobi/intuitit/android/widget/aa;

    iget-object v0, v0, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_26
    return-void

    :cond_27
    new-instance v0, Landroid/content/Intent;

    const-string v1, "mobi.intuitit.android.hpp.ACTION_ITEM_CLICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lmobi/intuitit/android/widget/ac;->a:Landroid/content/ComponentName;

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    iget v2, p0, Lmobi/intuitit/android/widget/ac;->b:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "mobi.intuitit.android.hpp.EXTRA_APPWIDGET_ID"

    iget v3, p0, Lmobi/intuitit/android/widget/ac;->b:I

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_LISTVIEW_ID"

    iget v2, p0, Lmobi/intuitit/android/widget/ac;->c:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_ITEM_POS"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    new-instance v1, Landroid/graphics/Rect;

    invoke-direct {v1}, Landroid/graphics/Rect;-><init>()V

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-virtual {p2, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    const/4 v3, 0x0

    aget v3, v2, v3

    iput v3, v1, Landroid/graphics/Rect;->left:I

    const/4 v3, 0x1

    aget v2, v2, v3

    iput v2, v1, Landroid/graphics/Rect;->top:I

    iget v2, v1, Landroid/graphics/Rect;->left:I

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->right:I

    iget v2, v1, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    iput v2, v1, Landroid/graphics/Rect;->bottom:I

    const-string v2, "mobi.intuitit.android.hpp.EXTRA_ITEM_SOURCE_BOUNDS"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    iget-object v1, p0, Lmobi/intuitit/android/widget/ac;->d:Lmobi/intuitit/android/widget/aa;

    iget-object v1, v1, Lmobi/intuitit/android/widget/aa;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_85
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_85} :catch_86

    goto :goto_26

    :catch_86
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_26
.end method
