.class public final Ljp/co/evangelion/nervhome/aw;
.super Ljava/lang/Object;


# static fields
.field private static a:Ljp/co/evangelion/nervhome/aw;


# instance fields
.field private b:Ljp/co/evangelion/nervhome/Launcher;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervhome/aw;->a:Ljp/co/evangelion/nervhome/aw;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(I)I
    .registers 2

    packed-switch p0, :pswitch_data_18

    :pswitch_3
    const v0, 0x7f020067

    :goto_6
    return v0

    :pswitch_7
    const v0, 0x7f02007b

    goto :goto_6

    :pswitch_b
    const v0, 0x7f0200c0

    goto :goto_6

    :pswitch_f
    const v0, 0x7f020046

    goto :goto_6

    :pswitch_13
    const v0, 0x7f02008e

    goto :goto_6

    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_7
        :pswitch_3
        :pswitch_b
        :pswitch_f
        :pswitch_13
    .end packed-switch
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/aw;)Ljp/co/evangelion/nervhome/Launcher;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aw;->b:Ljp/co/evangelion/nervhome/Launcher;

    return-object v0
.end method

.method public static declared-synchronized a()Ljp/co/evangelion/nervhome/aw;
    .registers 2

    const-class v1, Ljp/co/evangelion/nervhome/aw;

    monitor-enter v1

    :try_start_3
    sget-object v0, Ljp/co/evangelion/nervhome/aw;->a:Ljp/co/evangelion/nervhome/aw;

    if-nez v0, :cond_e

    new-instance v0, Ljp/co/evangelion/nervhome/aw;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/aw;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/aw;->a:Ljp/co/evangelion/nervhome/aw;

    :cond_e
    sget-object v0, Ljp/co/evangelion/nervhome/aw;->a:Ljp/co/evangelion/nervhome/aw;
    :try_end_10
    .catchall {:try_start_3 .. :try_end_10} :catchall_12

    monitor-exit v1

    return-object v0

    :catchall_12
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private c()Ljava/util/List;
    .registers 8

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aw;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f070001

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/aw;->b:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v3, 0x7f070008

    invoke-virtual {v0, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    const/4 v0, 0x0

    :goto_20
    array-length v4, v3

    if-ge v0, v4, :cond_3c

    aget-object v4, v3, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    aget-object v5, v2, v0

    const/4 v6, 0x3

    if-eq v4, v6, :cond_31

    const/4 v6, 0x5

    if-ne v4, v6, :cond_39

    :cond_31
    new-instance v6, Ljp/co/evangelion/nervhome/az;

    invoke-direct {v6, p0, v4, v5}, Ljp/co/evangelion/nervhome/az;-><init>(Ljp/co/evangelion/nervhome/aw;ILjava/lang/String;)V

    invoke-interface {v1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_20

    :cond_3c
    return-object v1
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervhome/ay;)Landroid/content/Intent;
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/aw;->b:Ljp/co/evangelion/nervhome/Launcher;

    const-class v2, Ljp/co/evangelion/nervhome/CustomShirtcutActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    invoke-interface {p1, v0}, Ljp/co/evangelion/nervhome/ay;->a(Landroid/content/Intent;)V

    return-object v0
.end method

.method public final a(Landroid/content/Intent;)V
    .registers 4

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/aw;->c()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ay;

    invoke-interface {v0, p1}, Ljp/co/evangelion/nervhome/ay;->b(Landroid/content/Intent;)Z

    move-result v0

    if-eqz v0, :cond_8

    :cond_1a
    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/aw;->b:Ljp/co/evangelion/nervhome/Launcher;

    return-void
.end method

.method public final b()Landroid/widget/ListAdapter;
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/aw;->c()Ljava/util/List;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervhome/ax;

    invoke-direct {v1, p0, v0}, Ljp/co/evangelion/nervhome/ax;-><init>(Ljp/co/evangelion/nervhome/aw;Ljava/util/List;)V

    return-object v1
.end method
