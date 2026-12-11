.class public final Ljp/co/evangelion/cpucounter/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private a:Ljp/co/evangelion/cpucounter/a;

.field private b:I

.field private c:I

.field private d:Ljp/co/evangelion/cpucounter/b;

.field private e:Landroid/content/Context;

.field private f:Landroid/graphics/Typeface;

.field private g:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Typeface;Ljp/co/evangelion/cpucounter/b;)V
    .registers 6

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v1, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    iput-object p3, p0, Ljp/co/evangelion/cpucounter/a;->d:Ljp/co/evangelion/cpucounter/b;

    iget-object v0, p0, Ljp/co/evangelion/cpucounter/a;->d:Ljp/co/evangelion/cpucounter/b;

    iget v0, v0, Ljp/co/evangelion/cpucounter/b;->i:I

    iput v0, p0, Ljp/co/evangelion/cpucounter/a;->c:I

    iput-object p0, p0, Ljp/co/evangelion/cpucounter/a;->a:Ljp/co/evangelion/cpucounter/a;

    iput-object p1, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    iput-object p2, p0, Ljp/co/evangelion/cpucounter/a;->f:Landroid/graphics/Typeface;

    iput v1, p0, Ljp/co/evangelion/cpucounter/a;->g:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget v0, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    iget v1, p0, Ljp/co/evangelion/cpucounter/a;->c:I

    if-ge v0, v1, :cond_6b

    new-instance v0, Ljp/co/evangelion/cpucounter/EvaCPUViews;

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/a;->f:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/cpucounter/EvaCPUViews;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/graphics/Typeface;)V

    new-instance v1, Landroid/content/ComponentName;

    iget-object v2, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    const-class v3, Ljp/co/evangelion/cpucounter/EvaCPUWidgetProvider;

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    invoke-static {v2}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v2

    iget v3, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    if-nez v3, :cond_30

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    iget v4, p0, Ljp/co/evangelion/cpucounter/a;->g:I

    const/4 v5, 0x2

    invoke-static {v3, v4, v5}, Ljp/co/evangelion/cpucounter/e;->a(Landroid/content/Context;II)V

    :cond_30
    const-string v3, "jp.co.evangelion.cpucounter.EvaCPUService.MY_TOUCH_ACTION"

    iget v4, p0, Ljp/co/evangelion/cpucounter/a;->g:I

    invoke-virtual {v0, v3, v4}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;I)V

    iget-object v3, p0, Ljp/co/evangelion/cpucounter/a;->d:Ljp/co/evangelion/cpucounter/b;

    iget-object v3, v3, Ljp/co/evangelion/cpucounter/b;->d:[Ljava/lang/String;

    iget v4, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    aget-object v3, v3, v4

    iget-object v4, p0, Ljp/co/evangelion/cpucounter/a;->d:Ljp/co/evangelion/cpucounter/b;

    iget-object v4, v4, Ljp/co/evangelion/cpucounter/b;->e:[Ljava/lang/String;

    iget v5, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    aget-object v4, v4, v5

    iget-object v5, p0, Ljp/co/evangelion/cpucounter/a;->d:Ljp/co/evangelion/cpucounter/b;

    iget-object v5, v5, Ljp/co/evangelion/cpucounter/b;->f:[Ljava/lang/String;

    iget v6, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    aget-object v5, v5, v6

    invoke-virtual {v0, v3, v4, v5}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v1, v0}, Landroid/appwidget/AppWidgetManager;->updateAppWidget(Landroid/content/ComponentName;Landroid/widget/RemoteViews;)V

    invoke-virtual {v0}, Ljp/co/evangelion/cpucounter/EvaCPUViews;->a()V

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iget-object v1, p0, Ljp/co/evangelion/cpucounter/a;->a:Ljp/co/evangelion/cpucounter/a;

    const-wide/16 v2, 0x28

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_64
    iget v0, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/cpucounter/a;->b:I

    return-void

    :cond_6b
    iget-object v0, p0, Ljp/co/evangelion/cpucounter/a;->e:Landroid/content/Context;

    iget v1, p0, Ljp/co/evangelion/cpucounter/a;->g:I

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Ljp/co/evangelion/cpucounter/e;->a(Landroid/content/Context;II)V

    goto :goto_64
.end method
