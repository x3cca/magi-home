.class public final Ljp/co/evangelion/nervagentapps/d/a;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ljp/co/evangelion/nervagentapps/f/n;


# static fields
.field private static q:Ljp/co/evangelion/nervagentapps/d/a;


# instance fields
.field private b:Landroid/view/LayoutInflater;

.field private c:Ljp/co/evangelion/nervagentapps/f/x;

.field private d:Ljp/co/evangelion/nervagentapps/f/e;

.field private e:Ljp/co/evangelion/nervagentapps/f/r;

.field private f:Ljp/co/evangelion/nervagentapps/f/h;

.field private g:Z

.field private h:Z

.field private i:I

.field private j:Ljp/co/evangelion/nervagentapps/f/f;

.field private k:Ljp/co/evangelion/nervagentapps/g/b/f;

.field private l:Ljp/co/evangelion/nervagentapps/g/b/e;

.field private m:Ljp/co/evangelion/nervagentapps/f/o;

.field private n:Z

.field private o:Z

.field private p:Ljava/lang/Integer;

.field private final r:Landroid/widget/Button;

.field private final s:Landroid/widget/Button;

.field private final t:Landroid/os/Handler;

.field private final u:Ljava/lang/Runnable;

.field private v:Landroid/media/MediaPlayer;

.field private w:Landroid/media/MediaPlayer;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/a;->q:Ljp/co/evangelion/nervagentapps/d/a;

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 5

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->d()Ljp/co/evangelion/nervagentapps/f/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->f()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->e:Ljp/co/evangelion/nervagentapps/f/r;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->h:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->i:I

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->n:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->o:Z

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->p:Ljava/lang/Integer;

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/d/b;-><init>(Ljp/co/evangelion/nervagentapps/d/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/c;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/d/c;-><init>(Ljp/co/evangelion/nervagentapps/d/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->u:Ljava/lang/Runnable;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->b:Landroid/view/LayoutInflater;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f060005

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    const v2, 0x7f060006

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    invoke-static {v1, v0}, Ljp/co/evangelion/nervagentapps/d/g;->a(II)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012e

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->r:Landroid/widget/Button;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->r:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012f

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->s:Landroid/widget/Button;

    sput-object p0, Ljp/co/evangelion/nervagentapps/d/a;->q:Ljp/co/evangelion/nervagentapps/d/a;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/f/h;I)I
    .registers 3

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervagentapps/f/h;->a(I)I

    move-result v0

    return v0
.end method

.method private a(Landroid/content/Context;I)Landroid/media/MediaPlayer;
    .registers 10

    const/4 v1, 0x0

    const/high16 v6, 0x3f800000    # 1.0f

    new-instance v2, Landroid/media/MediaPlayer;

    invoke-direct {v2}, Landroid/media/MediaPlayer;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "android.resource://"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :try_start_25
    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v3}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v3

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V
    :try_end_32
    .catch Ljava/lang/IllegalArgumentException; {:try_start_25 .. :try_end_32} :catch_85
    .catch Ljava/lang/SecurityException; {:try_start_25 .. :try_end_32} :catch_a3
    .catch Ljava/lang/IllegalStateException; {:try_start_25 .. :try_end_32} :catch_c2
    .catch Ljava/io/IOException; {:try_start_25 .. :try_end_32} :catch_e1
    .catch Ljava/lang/Throwable; {:try_start_25 .. :try_end_32} :catch_3b

    move-object v0, v1

    :goto_33
    if-eqz v0, :cond_54

    :try_start_35
    new-instance v3, Ljava/lang/Throwable;

    invoke-direct {v3, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw v3
    :try_end_3b
    .catch Ljava/lang/Throwable; {:try_start_35 .. :try_end_3b} :catch_3b

    :catch_3b
    move-exception v0

    const-string v3, "MsgScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setSpeakMedia:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_54
    const/4 v0, 0x2

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    :try_start_58
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_5b
    .catch Ljava/lang/IllegalStateException; {:try_start_58 .. :try_end_5b} :catch_100
    .catch Ljava/io/IOException; {:try_start_58 .. :try_end_5b} :catch_11f
    .catch Ljava/lang/Throwable; {:try_start_58 .. :try_end_5b} :catch_64

    move-object v0, v1

    :goto_5c
    if-eqz v0, :cond_7d

    :try_start_5e
    new-instance v1, Ljava/lang/Throwable;

    invoke-direct {v1, v0}, Ljava/lang/Throwable;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_64
    .catch Ljava/lang/Throwable; {:try_start_5e .. :try_end_64} :catch_64

    :catch_64
    move-exception v0

    const-string v1, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "setSpeakMedia prepare:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7d
    invoke-virtual {v2, v6, v6}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 v0, 0x0

    invoke-virtual {v2, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    return-object v2

    :catch_85
    move-exception v0

    :try_start_86
    const-string v3, "MsgScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IllegalArgumentException:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_33

    :catch_a3
    move-exception v0

    const-string v3, "MsgScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "SecurityException:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_33

    :catch_c2
    move-exception v0

    const-string v3, "MsgScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IllegalStateException:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_33

    :catch_e1
    move-exception v0

    const-string v3, "MsgScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "IOException:"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    :try_end_fd
    .catch Ljava/lang/Throwable; {:try_start_86 .. :try_end_fd} :catch_3b

    move-result-object v0

    goto/16 :goto_33

    :catch_100
    move-exception v0

    :try_start_101
    const-string v1, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "IllegalArgumentException:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_5c

    :catch_11f
    move-exception v0

    const-string v1, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "IOException:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;
    :try_end_13b
    .catch Ljava/lang/Throwable; {:try_start_101 .. :try_end_13b} :catch_64

    move-result-object v0

    goto/16 :goto_5c
.end method

.method private a(Ljp/co/evangelion/nervagentapps/f/h;)Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-virtual {p1, v0}, Ljp/co/evangelion/nervagentapps/f/h;->a(I)I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->h(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/d/a;)Ljp/co/evangelion/nervagentapps/f/h;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/d/a;Ljp/co/evangelion/nervagentapps/f/h;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    return-void
.end method

.method private a(ZZ)V
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    monitor-enter p0

    :try_start_3
    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/d/a;->n:Z

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->a()Z

    move-result v2

    if-nez v2, :cond_22

    if-eqz p2, :cond_24

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->s:Landroid/widget/Button;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :goto_13
    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->r:Landroid/widget/Button;

    if-eqz p1, :cond_2f

    move v2, v0

    :goto_18
    invoke-virtual {v3, v2}, Landroid/view/View;->setClickable(Z)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->r:Landroid/widget/Button;

    if-eqz p1, :cond_31

    :goto_1f
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_22
    monitor-exit p0

    return-void

    :cond_24
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->s:Landroid/widget/Button;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_2b
    .catchall {:try_start_3 .. :try_end_2b} :catchall_2c

    goto :goto_13

    :catchall_2c
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_2f
    move v2, v1

    goto :goto_18

    :cond_31
    move v0, v1

    goto :goto_1f
.end method

.method private a(Ljava/lang/String;I)Z
    .registers 4

    invoke-direct {p0, p2}, Ljp/co/evangelion/nervagentapps/d/a;->e(I)[Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method private static a(Ljava/lang/String;[Ljava/lang/String;)Z
    .registers 4

    const/4 v0, 0x0

    if-eqz p1, :cond_c

    aget-object v1, p1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const/4 v0, 0x1

    :cond_c
    return v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/d/a;I)Z
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/d/a;->b(I)Z

    move-result v0

    return v0
.end method

.method private a([Ljava/lang/String;)[Ljava/lang/String;
    .registers 7

    const/4 v2, 0x0

    const/4 v4, 0x2

    aget-object v0, p1, v2

    const-string v1, "[[SEND]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_23

    aget-object v0, p1, v4

    const-string v1, "\\[\\[GREETING\\]\\]"

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/e;->a(Ljp/co/evangelion/nervagentapps/f/f;)Ljp/co/evangelion/nervagentapps/g/b/c;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/c;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v4

    :cond_22
    :goto_22
    return-object p1

    :cond_23
    aget-object v0, p1, v2

    const-string v1, "[[RECV]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    aget-object v0, p1, v4

    const-string v1, "\\[\\[YOU\\]\\]"

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v4

    aget-object v0, p1, v4

    const-string v1, "\\[\\[CLASS\\]\\]"

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    const-string v2, "\u4e8c\u5c09"

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v4

    aget-object v0, p1, v4

    const-string v1, "\\[\\[GREETING\\]\\]"

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/e;->a(Ljp/co/evangelion/nervagentapps/f/f;)Ljp/co/evangelion/nervagentapps/g/b/c;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/c;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v4

    aget-object v0, p1, v4

    const-string v1, "\\[\\[DATEPREFIX\\]\\]"

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/e;->e()Ljp/co/evangelion/nervagentapps/g/b/d;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/d;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, v4

    goto :goto_22
.end method

.method private b(Ljp/co/evangelion/nervagentapps/f/h;)I
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-virtual {p1, v0}, Ljp/co/evangelion/nervagentapps/f/h;->a(I)I

    move-result v0

    return v0
.end method

.method static synthetic b(Ljp/co/evangelion/nervagentapps/d/a;)V
    .registers 2

    const/4 v0, 0x0

    invoke-direct {p0, v0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->t()V

    return-void
.end method

.method private b(I)Z
    .registers 7

    const/4 v1, 0x0

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervagentapps/f/h;->d(I)Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v2

    if-nez v2, :cond_21

    const-string v0, "MsgScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "already uninstalled : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    :goto_20
    return v0

    :cond_21
    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->v()Ljp/co/evangelion/nervagentapps/g/c/b;

    move-result-object v0

    if-nez v0, :cond_5a

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v3

    if-nez v3, :cond_4b

    const-string v0, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "getTargetContext failed! : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    goto :goto_20

    :cond_4b
    new-instance v0, Ljp/co/evangelion/nervagentapps/g/c/b;

    invoke-direct {v0, p1}, Ljp/co/evangelion/nervagentapps/g/c/b;-><init>(I)V

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->o()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljp/co/evangelion/nervagentapps/g/c/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/g/c/b;)V

    :cond_5a
    new-instance v2, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v3

    invoke-direct {v2, v3}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->g()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v3

    invoke-virtual {v3, p1, v1}, Ljp/co/evangelion/nervagentapps/f/r;->a(IZ)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v3

    if-nez v3, :cond_72

    move v0, v1

    goto :goto_20

    :cond_72
    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/o;->b()I

    move-result v4

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/g/e;->a(I)Ljp/co/evangelion/nervagentapps/g/a;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/c/a;

    if-eqz v0, :cond_98

    const-string v4, "[[MESSAGE_DENY]]"

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervagentapps/g/c/a;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_98

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    if-eqz v0, :cond_98

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_98

    const/4 v0, 0x1

    goto :goto_20

    :cond_98
    move v0, v1

    goto :goto_20
.end method

.method private b([Ljava/lang/String;)Z
    .registers 12

    const/4 v6, 0x0

    const/4 v8, 0x1

    if-nez p1, :cond_5

    :cond_4
    :goto_4
    return v6

    :cond_5
    aget-object v0, p1, v6

    const-string v1, "[[UNLOCK_ICON]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/g;Ljp/co/evangelion/nervagentapps/f/f;)Z

    move v6, v8

    goto :goto_4

    :cond_1a
    const-string v1, "[[UNLOCK_VIDEO]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->b:Ljp/co/evangelion/nervagentapps/f/g;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/g;Ljp/co/evangelion/nervagentapps/f/f;)Z

    move v6, v8

    goto :goto_4

    :cond_2d
    const-string v1, "[[UNLOCK_ALERM]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_40

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/g;Ljp/co/evangelion/nervagentapps/f/f;)Z

    move v6, v8

    goto :goto_4

    :cond_40
    const-string v1, "[[NOREACT_BREAK]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "[[SEND]]"

    invoke-direct {p0, v0, v8}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    aget-object v5, v9, v8

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/f/h;)I

    move-result v2

    const/high16 v3, 0x2000000

    or-int/2addr v2, v3

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v7

    invoke-direct {v4, v7}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervagentapps/f/h;->a(IILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;ZLjp/co/evangelion/nervagentapps/f/n;)V

    aget-object v0, v9, v8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->d(I)V

    :goto_88
    move v6, v8

    goto/16 :goto_4

    :cond_8b
    const-string v0, "MsgScreen"

    const-string v1, "Following line of script is not a NOREACT_BREAK."

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_88
.end method

.method private c(I)V
    .registers 7

    const/4 v4, 0x1

    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    iput v4, v0, Landroid/os/Message;->what:I

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg1:I

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/f/h;)I

    move-result v1

    iput v1, v0, Landroid/os/Message;->arg2:I

    iput-object p0, v0, Landroid/os/Message;->obj:Ljava/lang/Object;

    if-gez p1, :cond_30

    const-string v1, "MsgScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "interval : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_30
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    invoke-virtual {v1, v4, p0}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    mul-int/lit16 v2, p1, 0x3e8

    int-to-long v2, v2

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method static synthetic c(Ljp/co/evangelion/nervagentapps/d/a;)V
    .registers 2

    const/4 v0, 0x1

    invoke-direct {p0, v0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->j()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->f(I)V

    :cond_1a
    return-void
.end method

.method private d(I)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->u:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->u:Ljava/lang/Runnable;

    mul-int/lit16 v2, p1, 0x3e8

    int-to-long v2, v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->o:Z

    return-void
.end method

.method private e(I)[Ljava/lang/String;
    .registers 4

    :goto_0
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->g()I

    move-result v1

    add-int/2addr v1, p1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/g/b/e;->a(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    array-length v1, v0

    if-nez v1, :cond_16

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->u()V

    goto :goto_0

    :cond_16
    return-object v0
.end method

.method private f(I)V
    .registers 10

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/d/a;->g(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/f/h;)I

    move-result v1

    const/high16 v2, 0x1000000

    or-int/2addr v2, v1

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v4, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const-string v5, ""

    const/4 v6, 0x0

    move v1, p1

    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervagentapps/f/h;->a(IILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;ZLjp/co/evangelion/nervagentapps/f/n;)V

    return-void
.end method

.method private g(I)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->p:Ljava/lang/Integer;

    if-nez v0, :cond_22

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->p:Ljava/lang/Integer;

    :cond_22
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    if-ne p1, v0, :cond_52

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x0

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->p:Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v2, 0x7f07012d

    invoke-interface {v0, v2}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_52
    return-void
.end method

.method private h(I)Ljava/lang/String;
    .registers 5

    new-instance v1, Ljava/lang/StringBuilder;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f08003d

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v0, 0x64

    if-lt p1, v0, :cond_27

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_1e
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_27
    const/16 v0, 0xa

    if-lt p1, v0, :cond_3f

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "0"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1e

    :cond_3f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "00"

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1e
.end method

.method static synthetic q()Ljp/co/evangelion/nervagentapps/d/a;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervagentapps/d/a;->q:Ljp/co/evangelion/nervagentapps/d/a;

    return-object v0
.end method

.method private r()V
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->o:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->t:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->u:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->o:Z

    :cond_e
    return-void
.end method

.method private s()[Ljava/lang/String;
    .registers 3

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->e(I)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_21

    invoke-direct {p0, v1, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->c()Z

    move-result v1

    if-nez v1, :cond_21

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->j()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->f(I)V

    :cond_21
    return-object v0
.end method

.method private t()V
    .registers 14

    const/4 v9, 0x0

    const/4 v8, 0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->n:Z

    if-eqz v0, :cond_7

    :goto_6
    return-void

    :cond_7
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    monitor-enter p0

    move v0, v9

    :cond_f
    :try_start_f
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    if-nez v1, :cond_18

    monitor-exit p0
    :try_end_14
    .catchall {:try_start_f .. :try_end_14} :catchall_15

    goto :goto_6

    :catchall_15
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_18
    :try_start_18
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_20

    monitor-exit p0

    goto :goto_6

    :cond_20
    const/4 v2, 0x0

    aget-object v2, v1, v2

    const-string v3, "[[RECV]]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1cb

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->a()Z

    move-result v0

    if-nez v0, :cond_a9

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f03000c

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v0, 0x7f0700b8

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v0

    if-eqz v0, :cond_1c1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->g()Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v1, v0

    :goto_64
    const v0, 0x7f0700b9

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v0, 0x7f0700ba

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x2

    aget-object v1, v5, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f060006

    invoke-virtual {v10, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012d

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0700bc

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v3}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/f/h;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_a9
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    if-nez v0, :cond_134

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->h:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->i()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const v3, 0x7f080002

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v4, "notification"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    new-instance v4, Landroid/app/Notification;

    const v6, 0x7f0200e4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-direct {v4, v6, v3, v11, v12}, Landroid/app/Notification;-><init>(ILjava/lang/CharSequence;J)V

    new-instance v6, Landroid/content/Intent;

    iget-object v7, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v7}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v7

    const-class v11, Ljp/co/evangelion/nervagentapps/receiver/IntentReceive;

    invoke-direct {v6, v7, v11}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v7, "FUNCTION"

    const-string v11, "MSG_NOTIFY"

    invoke-virtual {v6, v7, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v7, "CONTACT_ID"

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v11

    invoke-virtual {v6, v7, v11}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object v7, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v7}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v7

    const/4 v11, 0x1

    const/high16 v12, 0x8000000

    invoke-static {v7, v11, v6, v12}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v6

    iget-object v7, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v7}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v7

    const/high16 v11, 0x7f080000

    invoke-virtual {v2, v11}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v7, v2, v3, v6}, Landroid/app/Notification;->setLatestEventInfo(Landroid/content/Context;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    iget v2, v4, Landroid/app/Notification;->flags:I

    or-int/lit8 v2, v2, 0x10

    iput v2, v4, Landroid/app/Notification;->flags:I

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    invoke-virtual {v0, v1, v4}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    :cond_134
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/f/h;)I

    move-result v2

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v6

    invoke-direct {v4, v6}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const/4 v6, 0x2

    aget-object v5, v5, v6

    iget-object v6, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v6

    sget-object v7, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v6, v7}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/f/g;)Z

    move-result v6

    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervagentapps/f/h;->a(IILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;ZLjp/co/evangelion/nervagentapps/f/n;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->x()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f05002d

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    move v0, v8

    :goto_17b
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->u()V

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->a()Z

    move-result v0

    if-nez v0, :cond_19b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012c

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    if-eqz v0, :cond_19b

    new-instance v1, Ljp/co/evangelion/nervagentapps/d/e;

    invoke-direct {v1, p0, v0}, Ljp/co/evangelion/nervagentapps/d/e;-><init>(Ljp/co/evangelion/nervagentapps/d/a;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_19b
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v0

    :goto_19f
    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->b([Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_298

    const-string v1, "[[RECV]]"

    invoke-static {v1, v0}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2c1

    invoke-static {}, Ljp/co/evangelion/nervagentapps/g/b/a;->b()Ljp/co/evangelion/nervagentapps/g/b/a;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/g/b/a;->a(Ljp/co/evangelion/nervagentapps/f/f;)Z

    move-result v0

    if-eqz v0, :cond_2a1

    const/4 v0, 0x1

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    monitor-exit p0

    goto/16 :goto_6

    :cond_1c1
    const v0, 0x7f020079

    invoke-static {v10, v0}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v1, v0

    goto/16 :goto_64

    :cond_1cb
    const-string v3, "[[SEND]]"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_293

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/a;->a()Z

    move-result v0

    if-nez v0, :cond_248

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->b:Landroid/view/LayoutInflater;

    const v1, 0x7f03000d

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    const v0, 0x7f0700b8

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2d0

    const v0, 0x7f020079

    invoke-static {v10, v0}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v1, v0

    :goto_203
    const v0, 0x7f0700b9

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v0, 0x7f0700ba

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v1, 0x2

    aget-object v1, v5, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f060005

    invoke-virtual {v10, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012d

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const v1, 0x7f0700bc

    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v3}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljp/co/evangelion/nervagentapps/f/h;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_248
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervagentapps/d/a;->b(Ljp/co/evangelion/nervagentapps/f/h;)I

    move-result v2

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v4, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v6

    invoke-direct {v4, v6}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    const/4 v6, 0x2

    aget-object v5, v5, v6

    iget-object v6, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_291

    move v6, v8

    :goto_270
    move-object v7, p0

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervagentapps/f/h;->a(IILjp/co/evangelion/nervagentapps/d/h;Ljp/co/evangelion/nervagentapps/f/w;Ljava/lang/String;ZLjp/co/evangelion/nervagentapps/f/n;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->w()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f05002e

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->r()V

    move v0, v8

    goto/16 :goto_17b

    :cond_291
    move v6, v9

    goto :goto_270

    :cond_293
    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->b([Ljava/lang/String;)Z

    goto/16 :goto_17b

    :cond_298
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->u()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_19f

    :cond_2a1
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v1, v0, v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2c4

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->c(I)V

    :goto_2bc
    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    :cond_2c1
    monitor-exit p0

    goto/16 :goto_6

    :cond_2c4
    invoke-static {}, Ljp/co/evangelion/nervagentapps/g/b/a;->b()Ljp/co/evangelion/nervagentapps/g/b/a;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/a;->a()I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->c(I)V
    :try_end_2cf
    .catchall {:try_start_18 .. :try_end_2cf} :catchall_15

    goto :goto_2bc

    :cond_2d0
    move-object v1, v0

    goto/16 :goto_203
.end method

.method private u()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/e;->f()Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/o;->a(Z)V

    :goto_e
    return-void

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto :goto_e
.end method

.method private v()V
    .registers 13

    const v11, 0x7f0700ba

    const v10, 0x7f0700b9

    const v9, 0x7f0700b8

    const v8, 0x7f020079

    const/4 v4, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012d

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v2

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/f/h;->b(I)Ljava/util/ArrayList;

    move-result-object v1

    if-nez v1, :cond_2a

    :goto_29
    return-void

    :cond_2a
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v2}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_34
    :goto_34
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_4e

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012c

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    new-instance v1, Ljp/co/evangelion/nervagentapps/d/f;

    invoke-direct {v1, p0, v0}, Ljp/co/evangelion/nervagentapps/d/f;-><init>(Ljp/co/evangelion/nervagentapps/d/a;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_29

    :cond_4e
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervagentapps/f/j;

    iget v2, v1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    const/high16 v3, -0x1000000

    and-int/2addr v2, v3

    const/high16 v3, 0x1000000

    if-ne v2, v3, :cond_67

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->g(I)V

    goto :goto_34

    :cond_67
    const/high16 v3, 0x2000000

    if-eq v2, v3, :cond_34

    const/high16 v3, 0x4000000

    if-eq v2, v3, :cond_34

    const/high16 v3, 0x8000000

    if-eq v2, v3, :cond_34

    const/high16 v3, 0x10000000

    if-eq v2, v3, :cond_34

    const/high16 v3, 0x20000000

    if-eq v2, v3, :cond_34

    const/high16 v3, 0x40000000    # 2.0f

    if-eq v2, v3, :cond_34

    const/high16 v3, -0x80000000

    if-eq v2, v3, :cond_34

    iget-object v2, v1, Ljp/co/evangelion/nervagentapps/f/j;->b:Ljp/co/evangelion/nervagentapps/d/h;

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    if-ne v2, v3, :cond_e5

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->b:Landroid/view/LayoutInflater;

    const v3, 0x7f03000c

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-boolean v2, v1, Ljp/co/evangelion/nervagentapps/f/j;->e:Z

    if-eqz v2, :cond_df

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v2

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->g()Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v3, v2

    :goto_aa
    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, v1, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0x7f060006

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x7f0700bc

    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget v1, v1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_34

    :cond_df
    invoke-static {v5, v8}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v3, v2

    goto :goto_aa

    :cond_e5
    iget-object v2, v1, Ljp/co/evangelion/nervagentapps/f/j;->b:Ljp/co/evangelion/nervagentapps/d/h;

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    if-ne v2, v3, :cond_143

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->b:Landroid/view/LayoutInflater;

    const v3, 0x7f03000d

    invoke-virtual {v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7, v9}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget-object v3, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    invoke-virtual {v2, v3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-boolean v2, v1, Ljp/co/evangelion/nervagentapps/f/j;->e:Z

    if-eqz v2, :cond_16b

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->c:Ljp/co/evangelion/nervagentapps/f/x;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/x;->a()Landroid/graphics/Bitmap;

    move-result-object v2

    :goto_107
    if-nez v2, :cond_169

    invoke-static {v5, v8}, Ljp/co/evangelion/nervagentapps/a/a;->a(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    move-object v3, v2

    :goto_10e
    invoke-virtual {v7, v10}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageView;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v11}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget-object v3, v1, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0x7f060005

    invoke-virtual {v5, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x7f0700bc

    invoke-virtual {v7, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    iget v1, v1, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto/16 :goto_34

    :cond_143
    const-string v2, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "Unkown history: "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v7, v1, Ljp/co/evangelion/nervagentapps/f/j;->b:Ljp/co/evangelion/nervagentapps/d/h;

    iget v7, v7, Ljp/co/evangelion/nervagentapps/d/h;->d:I

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, ", remark:"

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v1, v1, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_34

    :cond_169
    move-object v3, v2

    goto :goto_10e

    :cond_16b
    move-object v2, v4

    goto :goto_107
.end method

.method private w()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->v:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private x()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->w:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method


# virtual methods
.method public final k()V
    .registers 13

    const-wide/16 v10, 0x0

    const-wide/16 v8, 0x3e8

    const/4 v7, 0x1

    const/4 v1, 0x0

    iput-boolean v7, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->i:I

    if-eq v0, v2, :cond_10f

    iput v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->i:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v3, 0x7f07012a

    invoke-interface {v0, v3}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v3, 0x7f070015

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v4}, Ljp/co/evangelion/nervagentapps/b;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f08003a

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/f;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->v()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->u()Ljp/co/evangelion/nervagentapps/g/b/f;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    if-nez v0, :cond_a4

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/f;

    invoke-direct {v0, v2}, Ljp/co/evangelion/nervagentapps/g/b/f;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_92

    const-string v0, "MsgScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTargetContext failed! : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_91
    return-void

    :cond_92
    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/f;->n()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljp/co/evangelion/nervagentapps/g/b/f;->b(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    invoke-virtual {v0, v3}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/g/b/f;)V

    :cond_a4
    :goto_a4
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->k:Ljp/co/evangelion/nervagentapps/g/b/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/b/f;->b()Ljp/co/evangelion/nervagentapps/g/b/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    if-eqz v0, :cond_1fe

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->b(I)Z

    move-result v0

    if-nez v0, :cond_1fe

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->e:Ljp/co/evangelion/nervagentapps/f/r;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v3

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v0, v3}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->l:Ljp/co/evangelion/nervagentapps/g/b/e;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/b/e;->f()Z

    move-result v2

    if-eqz v2, :cond_f7

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v2

    if-eqz v2, :cond_f7

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-nez v0, :cond_f7

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->h()V

    :cond_f7
    const-string v0, "[[RECV]]"

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_194

    invoke-static {}, Ljp/co/evangelion/nervagentapps/g/b/a;->b()Ljp/co/evangelion/nervagentapps/g/b/a;

    move-result-object v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/g/b/a;->a(Ljp/co/evangelion/nervagentapps/f/f;)Z

    move-result v0

    if-eqz v0, :cond_138

    invoke-direct {p0, v7, v7}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    goto :goto_91

    :cond_10f
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->h:Z

    if-eqz v0, :cond_a4

    iput-boolean v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->h:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v3, 0x7f07012d

    invoke-interface {v0, v3}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->refreshDrawableState()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v3, 0x7f07012c

    invoke-interface {v0, v3}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    new-instance v3, Ljp/co/evangelion/nervagentapps/d/d;

    invoke-direct {v3, p0, v0}, Ljp/co/evangelion/nervagentapps/d/d;-><init>(Ljp/co/evangelion/nervagentapps/d/a;Landroid/widget/ScrollView;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto/16 :goto_a4

    :cond_138
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->s()[Ljava/lang/String;

    move-result-object v0

    aget-object v2, v0, v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_190

    aget-object v0, v0, v7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->m:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v2

    if-eqz v2, :cond_171

    invoke-virtual {v3, v1}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v3

    div-long/2addr v3, v8

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v5

    div-long/2addr v5, v8

    sub-long v2, v3, v5

    cmp-long v4, v2, v10

    if-lez v4, :cond_171

    int-to-long v4, v0

    sub-long v2, v4, v2

    long-to-int v0, v2

    if-gez v0, :cond_171

    move v0, v1

    :cond_171
    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->c(I)V

    :goto_174
    invoke-direct {p0, v7, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    :goto_177
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v2, "notification"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    goto/16 :goto_91

    :cond_190
    invoke-direct {p0, v7}, Ljp/co/evangelion/nervagentapps/d/a;->c(I)V

    goto :goto_174

    :cond_194
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->f:Ljp/co/evangelion/nervagentapps/f/h;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v2

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/h;->b(I)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/j;

    iget v2, v0, Ljp/co/evangelion/nervagentapps/f/j;->a:I

    const/high16 v4, -0x1000000

    and-int/2addr v2, v4

    const/high16 v4, 0x2000000

    if-ne v2, v4, :cond_1e2

    :try_start_1b5
    iget-object v2, v0, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I
    :try_end_1be
    .catch Ljava/lang/NumberFormatException; {:try_start_1b5 .. :try_end_1be} :catch_1e6

    move-result v2

    mul-int/lit8 v2, v2, 0x3c

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/j;->c:Ljp/co/evangelion/nervagentapps/f/w;

    if-eqz v0, :cond_203

    invoke-virtual {v3, v1}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v3

    div-long/2addr v3, v8

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v5

    div-long/2addr v5, v8

    sub-long/2addr v3, v5

    cmp-long v0, v3, v10

    if-lez v0, :cond_203

    int-to-long v5, v2

    sub-long v2, v5, v3

    long-to-int v0, v2

    if-gez v0, :cond_1df

    move v0, v1

    :cond_1df
    :goto_1df
    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/d/a;->d(I)V

    :cond_1e2
    :goto_1e2
    invoke-direct {p0, v1, v1}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    goto :goto_177

    :catch_1e6
    move-exception v2

    const-string v2, "MsgScreen"

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "HISTORY_SYSTEM_EVT2, mRemark : "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, v0, Ljp/co/evangelion/nervagentapps/f/j;->d:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1e2

    :cond_1fe
    invoke-direct {p0, v7, v7}, Ljp/co/evangelion/nervagentapps/d/a;->a(ZZ)V

    goto/16 :goto_177

    :cond_203
    move v0, v2

    goto :goto_1df
.end method

.method public final l()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->w()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->x()V

    return-void
.end method

.method public final m()V
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->d:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->b()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    if-eqz v0, :cond_27

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/d/a;->j:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    :goto_26
    return-void

    :cond_27
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->d:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    const-string v0, "MsgScreen"

    const-string v1, "Not selected caller id. apk uninstalled?"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_26
.end method

.method public final n()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/d/a;->g:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->w()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->x()V

    return-void
.end method

.method public final o()V
    .registers 2

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->r()V

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/a;->q:Ljp/co/evangelion/nervagentapps/d/a;

    return-void
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 3

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_c

    :goto_7
    return-void

    :pswitch_8
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/d/a;->t()V

    goto :goto_7

    :pswitch_data_c
    .packed-switch 0x7f07012e
        :pswitch_8
    .end packed-switch
.end method

.method public final p()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f07012d

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeViewAt(I)V

    return-void
.end method
