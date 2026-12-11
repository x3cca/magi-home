.class public final Ljp/co/evangelion/storagecounter/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Ljp/co/evangelion/storagecounter/a;

.field private b:[[Ljava/lang/String;

.field private c:I

.field private d:I

.field private e:Landroid/content/Context;

.field private f:Landroid/graphics/Typeface;

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljp/co/evangelion/storagecounter/b;Landroid/graphics/Typeface;I)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p0, p0, Ljp/co/evangelion/storagecounter/a;->a:Ljp/co/evangelion/storagecounter/a;

    iput-object p1, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    iput-object p3, p0, Ljp/co/evangelion/storagecounter/a;->f:Landroid/graphics/Typeface;

    iget-object v0, p2, Ljp/co/evangelion/storagecounter/b;->b:[[Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/storagecounter/a;->b:[[Ljava/lang/String;

    iget v0, p2, Ljp/co/evangelion/storagecounter/b;->a:I

    iput v0, p0, Ljp/co/evangelion/storagecounter/a;->c:I

    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    iput p4, p0, Ljp/co/evangelion/storagecounter/a;->g:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    iget v0, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    iget v1, p0, Ljp/co/evangelion/storagecounter/a;->c:I

    if-eq v0, v1, :cond_55

    new-instance v0, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/storagecounter/a;->f:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    invoke-static {v1}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v1

    iget v2, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    if-nez v2, :cond_2a

    invoke-virtual {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->b()V

    iget-object v2, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    iget v3, p0, Ljp/co/evangelion/storagecounter/a;->g:I

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Ljp/co/evangelion/storagecounter/d;->a(Landroid/content/Context;II)V

    :cond_2a
    const-string v2, "jp.co.evangelion.storagecounter.EvaStorageCounterService.MY_TOUCH_ACTION"

    iget v3, p0, Ljp/co/evangelion/storagecounter/a;->g:I

    invoke-virtual {v0, v2, v3}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a(Ljava/lang/String;I)V

    iget-object v2, p0, Ljp/co/evangelion/storagecounter/a;->b:[[Ljava/lang/String;

    iget v3, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a([Ljava/lang/String;)V

    iget v2, p0, Ljp/co/evangelion/storagecounter/a;->g:I

    invoke-virtual {v1, v2, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(ILandroid/widget/RemoteViews;)V

    invoke-virtual {v0}, Ljp/co/evangelion/storagecounter/EvaStorageCounterViews;->a()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->a:Ljp/co/evangelion/storagecounter/a;

    const-wide/16 v2, 0x1e

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_4e
    iget v0, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    return-void

    :cond_55
    iget-object v0, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    iget v1, p0, Ljp/co/evangelion/storagecounter/a;->g:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Ljp/co/evangelion/storagecounter/d;->a(Landroid/content/Context;II)V

    goto :goto_4e
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CountUpAnimator [countUpAnimator="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->a:Ljp/co/evangelion/storagecounter/a;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", texts="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->b:[[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", drawTimes="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/storagecounter/a;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", index="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/storagecounter/a;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", rootContext="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", cn="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/storagecounter/a;->f:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
