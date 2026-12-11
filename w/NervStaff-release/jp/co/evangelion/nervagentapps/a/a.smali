.class public final Ljp/co/evangelion/nervagentapps/a/a;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljp/co/evangelion/nervagentapps/a/a;


# instance fields
.field private b:Ljava/util/HashMap;

.field private c:Ljava/util/ArrayList;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    return-void
.end method

.method private constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/a/a;->b:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/a/a;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public static a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;
    .registers 4

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/a;->a()Ljp/co/evangelion/nervagentapps/a/a;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, p1, v1}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;ILjava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method private a(Landroid/content/res/Resources;ILjava/lang/String;)Landroid/graphics/Bitmap;
    .registers 7

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/a/a;->b:Ljava/util/HashMap;

    monitor-enter v1

    :try_start_3
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a/a;->b:Ljava/util/HashMap;

    invoke-virtual {v0, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_23

    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    invoke-static {p1, p2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a/a;->c:Ljava/util/ArrayList;

    invoke-virtual {v2, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a/a;->b:Ljava/util/HashMap;

    invoke-virtual {v2, p3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_23
    monitor-exit v1
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_25

    return-object v0

    :catchall_25
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private static a()Ljp/co/evangelion/nervagentapps/a/a;
    .registers 2

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    if-eqz v0, :cond_7

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    :goto_6
    return-object v0

    :cond_7
    const-string v1, "CacheBitmapFactory"

    monitor-enter v1

    :try_start_a
    sget-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    if-nez v0, :cond_15

    new-instance v0, Ljp/co/evangelion/nervagentapps/a/a;

    invoke-direct {v0}, Ljp/co/evangelion/nervagentapps/a/a;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    :cond_15
    monitor-exit v1
    :try_end_16
    .catchall {:try_start_a .. :try_end_16} :catchall_19

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/a;->a:Ljp/co/evangelion/nervagentapps/a/a;

    goto :goto_6

    :catchall_19
    move-exception v0

    monitor-exit v1

    throw v0
.end method
