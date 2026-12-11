.class final Lmobi/intuitit/android/widget/v;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field final synthetic a:Lmobi/intuitit/android/widget/WidgetSpace;


# direct methods
.method constructor <init>(Lmobi/intuitit/android/widget/WidgetSpace;)V
    .registers 2

    iput-object p1, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method private a(Landroid/appwidget/AppWidgetHostView;ILandroid/content/Intent;Z)V
    .registers 10

    if-nez p1, :cond_26

    new-instance v0, Lmobi/intuitit/android/widget/y;

    iget-object v1, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot find queried widget "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "appWidgetId"

    const/4 v4, -0x1

    invoke-virtual {p3, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " in the current screen."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lmobi/intuitit/android/widget/y;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;Ljava/lang/String;)V

    throw v0

    :cond_26
    :try_start_26
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    if-nez v0, :cond_35

    :goto_34
    return-void

    :cond_35
    if-eqz p4, :cond_6c

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p3, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "mobi.intuitit.android.hpp.NOTIFICATION_FRAME_ANIMATION_STARTED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_53} :catch_54

    goto :goto_34

    :catch_54
    move-exception v0

    new-instance v0, Lmobi/intuitit/android/widget/y;

    iget-object v1, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Fail to start frame animation on queried ImageView: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lmobi/intuitit/android/widget/y;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;Ljava/lang/String;)V

    throw v0

    :cond_6c
    :try_start_6c
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p3, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "mobi.intuitit.android.hpp.NOTIFICATION_FRAME_ANIMATION_STOPPED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_88
    .catch Ljava/lang/Exception; {:try_start_6c .. :try_end_88} :catch_54

    goto :goto_34
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 13

    const/16 v9, 0xa

    const/4 v8, -0x1

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v0, "AnimationProvider"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "appWidgetId"

    invoke-virtual {p2, v0, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-gez v0, :cond_27

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_APPWIDGET_ID"

    invoke-virtual {p2, v0, v8}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    :cond_27
    if-gez v0, :cond_31

    const-string v0, "WidgetSpace"

    const-string v1, "Scroll Provider cannot get a legal widget id"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    :goto_30
    return-void

    :cond_31
    const/4 v1, 0x0

    :try_start_32
    iget-object v3, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    iget-object v4, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v4}, Lmobi/intuitit/android/widget/WidgetSpace;->l()I

    move-result v4

    invoke-virtual {v3, v4, v0}, Lmobi/intuitit/android/widget/WidgetSpace;->a(II)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1

    const-string v0, "mobi.intuitit.android.hpp.ACTION_START_FRAME_ANIMATION"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_78

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_IMAGEVIEW_ID"

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x1

    invoke-direct {p0, v1, v0, p2, v2}, Lmobi/intuitit/android/widget/v;->a(Landroid/appwidget/AppWidgetHostView;ILandroid/content/Intent;Z)V
    :try_end_51
    .catch Lmobi/intuitit/android/widget/y; {:try_start_32 .. :try_end_51} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_32 .. :try_end_51} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_51} :catch_e6

    goto :goto_30

    :catch_52
    move-exception v0

    if-eqz v1, :cond_5e

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :cond_5e
    iget-object v1, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v0, Lmobi/intuitit/android/widget/x;->a:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "mobi.intuitit.android.hpp.EXTRA_ERROR_MESSAGE"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto :goto_30

    :cond_78
    :try_start_78
    const-string v0, "mobi.intuitit.android.hpp.ACTION_STOP_FRAME_ANIMATION"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b3

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_IMAGEVIEW_ID"

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x0

    invoke-direct {p0, v1, v0, p2, v2}, Lmobi/intuitit/android/widget/v;->a(Landroid/appwidget/AppWidgetHostView;ILandroid/content/Intent;Z)V
    :try_end_8b
    .catch Lmobi/intuitit/android/widget/y; {:try_start_78 .. :try_end_8b} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_78 .. :try_end_8b} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_78 .. :try_end_8b} :catch_e6

    goto :goto_30

    :catch_8c
    move-exception v0

    if-eqz v1, :cond_98

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    :cond_98
    iget-object v1, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v0, Lmobi/intuitit/android/widget/x;->a:Ljava/lang/String;

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "mobi.intuitit.android.hpp.EXTRA_ERROR_MESSAGE"

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    goto/16 :goto_30

    :cond_b3
    :try_start_b3
    const-string v0, "mobi.intuitit.android.hpp.ACTION_START_TWEEN_ANIMATION"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    const-string v0, "mobi.intuitit.android.hpp.EXTRA_VIEW_ID"

    const/4 v2, 0x0

    invoke-virtual {p2, v0, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-nez v1, :cond_ec

    new-instance v0, Ljava/lang/NullPointerException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Cannot find queried widget "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v3, "appWidgetId"

    const/4 v4, -0x1

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " in the current screen."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e6
    .catch Lmobi/intuitit/android/widget/y; {:try_start_b3 .. :try_end_e6} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_b3 .. :try_end_e6} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_b3 .. :try_end_e6} :catch_e6

    :catch_e6
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_30

    :cond_ec
    :try_start_ec
    const-string v2, "mobi.intuitit.android.hpp.EXTRA_ANIMATION_ID"

    const/4 v3, -0x1

    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I
    :try_end_f2
    .catch Lmobi/intuitit/android/widget/y; {:try_start_ec .. :try_end_f2} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_ec .. :try_end_f2} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_ec .. :try_end_f2} :catch_e6

    move-result v2

    :try_start_f3
    iget-object v3, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v4

    iget-object v4, v4, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    invoke-virtual {v3, v4, v5}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v2}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v3

    new-instance v4, Lmobi/intuitit/android/widget/w;

    invoke-virtual {v1}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetInfo()Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v5

    iget-object v5, v5, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-virtual {p2, v5}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lmobi/intuitit/android/widget/w;-><init>(Lmobi/intuitit/android/widget/v;Landroid/content/Intent;)V

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    const-string v4, "mobi.intuitit.android.hpp.EXTRA_ANIMATION_STARTTIME"

    const-wide/16 v5, -0x1

    invoke-virtual {p2, v4, v5, v6}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_12f

    invoke-virtual {v3, v4, v5}, Landroid/view/animation/Animation;->setStartTime(J)V

    :cond_12f
    invoke-virtual {v3}, Landroid/view/animation/Animation;->getRepeatCount()I

    move-result v4

    if-ne v4, v8, :cond_139

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    :cond_139
    invoke-virtual {v3}, Landroid/view/animation/Animation;->getRepeatCount()I

    move-result v4

    if-le v4, v9, :cond_144

    const/16 v4, 0xa

    invoke-virtual {v3, v4}, Landroid/view/animation/Animation;->setRepeatCount(I)V

    :cond_144
    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V
    :try_end_14b
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_f3 .. :try_end_14b} :catch_14d
    .catch Ljava/lang/Exception; {:try_start_f3 .. :try_end_14b} :catch_158
    .catch Lmobi/intuitit/android/widget/y; {:try_start_f3 .. :try_end_14b} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_f3 .. :try_end_14b} :catch_8c

    goto/16 :goto_30

    :catch_14d
    move-exception v0

    :try_start_14e
    new-instance v0, Lmobi/intuitit/android/widget/ad;

    iget-object v2, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    const-string v3, "Cannot load resources"

    invoke-direct {v0, v2, v3}, Lmobi/intuitit/android/widget/ad;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;Ljava/lang/String;)V

    throw v0

    :catch_158
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    new-instance v0, Lmobi/intuitit/android/widget/ad;

    iget-object v3, p0, Lmobi/intuitit/android/widget/v;->a:Lmobi/intuitit/android/widget/WidgetSpace;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Cannot start animation: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v3, v2}, Lmobi/intuitit/android/widget/ad;-><init>(Lmobi/intuitit/android/widget/WidgetSpace;Ljava/lang/String;)V

    throw v0
    :try_end_173
    .catch Lmobi/intuitit/android/widget/y; {:try_start_14e .. :try_end_173} :catch_52
    .catch Lmobi/intuitit/android/widget/ad; {:try_start_14e .. :try_end_173} :catch_8c
    .catch Ljava/lang/Exception; {:try_start_14e .. :try_end_173} :catch_e6
.end method
