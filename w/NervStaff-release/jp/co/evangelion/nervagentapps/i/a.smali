.class public final Ljp/co/evangelion/nervagentapps/i/a;
.super Ljp/co/evangelion/nervagentapps/a;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;
.implements Landroid/media/MediaPlayer$OnErrorListener;
.implements Landroid/view/View$OnTouchListener;


# static fields
.field private static e:Ljava/lang/Integer;


# instance fields
.field private b:Ljp/co/evangelion/nervagentapps/f/e;

.field private c:Ljp/co/evangelion/nervagentapps/f/r;

.field private d:Landroid/view/LayoutInflater;

.field private f:Ljava/util/Iterator;

.field private g:Ljp/co/evangelion/nervagentapps/f/f;

.field private h:Landroid/content/Context;

.field private i:Ljp/co/evangelion/nervagentapps/g/c/b;

.field private j:Ljp/co/evangelion/nervagentapps/g/c/a;

.field private k:Ljp/co/evangelion/nervagentapps/f/o;

.field private l:Landroid/graphics/drawable/AnimationDrawable;

.field private m:Landroid/widget/ImageView;

.field private n:Landroid/view/View;

.field private o:Z

.field private p:Ljava/lang/Integer;

.field private q:Ljava/lang/Integer;

.field private r:Z

.field private s:Landroid/media/MediaPlayer;

.field private t:Landroid/media/MediaPlayer;

.field private u:Landroid/media/MediaPlayer;

.field private v:I

.field private w:Ljp/co/evangelion/nervagentapps/a/e;

.field private final x:Landroid/os/Handler;

.field private final y:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    return-void
.end method

.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 4

    const/4 v1, 0x0

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervagentapps/a;-><init>(Ljp/co/evangelion/nervagentapps/b;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->d()Ljp/co/evangelion/nervagentapps/f/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->b:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->g()Ljp/co/evangelion/nervagentapps/f/r;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->d:Landroid/view/LayoutInflater;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->p:Ljava/lang/Integer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->q:Ljava/lang/Integer;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->r:Z

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->v:I

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->a()Ljp/co/evangelion/nervagentapps/a/e;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->w:Ljp/co/evangelion/nervagentapps/a/e;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->x:Landroid/os/Handler;

    new-instance v0, Ljp/co/evangelion/nervagentapps/i/b;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/i/b;-><init>(Ljp/co/evangelion/nervagentapps/i/a;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->y:Ljava/lang/Runnable;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070164

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/i/a;)V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->q()V

    return-void
.end method

.method private a(Z)V
    .registers 3

    monitor-enter p0

    :try_start_1
    iput-boolean p1, p0, Ljp/co/evangelion/nervagentapps/i/a;->r:Z

    monitor-exit p0
    :try_end_4
    .catchall {:try_start_1 .. :try_end_4} :catchall_5

    return-void

    :catchall_5
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method private b(I)Z
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->q:Ljava/lang/Integer;

    if-eqz v0, :cond_e

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->q:Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, p1, :cond_e

    const/4 v0, 0x0

    :goto_d
    return v0

    :cond_e
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, p1}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->q:Ljava/lang/Integer;

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->u()V

    :try_start_18
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070164

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->d:Landroid/view/LayoutInflater;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    const v2, 0x7f060003

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_39
    .catch Ljava/lang/Throwable; {:try_start_18 .. :try_end_39} :catch_3b

    const/4 v0, 0x1

    goto :goto_d

    :catch_3b
    move-exception v0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "createBasePicture"

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/a/f;->b(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    throw v0
.end method

.method private b(Ljava/lang/String;)Z
    .registers 7

    const/4 v1, 0x1

    const/4 v0, 0x0

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->h()V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    if-nez v2, :cond_11

    :goto_b
    return v0

    :cond_c
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    :cond_11
    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/o;->g()I

    move-result v3

    invoke-virtual {v2, v3}, Ljp/co/evangelion/nervagentapps/g/c/a;->a(I)[Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_44

    const-string v1, "VideoScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Label not found :"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", sessNo:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_b

    :cond_44
    aget-object v3, v2, v0

    const-string v4, "[[LABEL]]"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    array-length v3, v2

    if-le v3, v1, :cond_c

    aget-object v2, v2, v1

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    move v0, v1

    goto :goto_b
.end method

.method private p()[Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :cond_5
    return-object v0

    :cond_6
    :goto_6
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->g()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/g/c/a;->a(I)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    array-length v1, v0

    if-nez v1, :cond_5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto :goto_6
.end method

.method private q()V
    .registers 11

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    monitor-enter p0

    :try_start_5
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->t()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    if-nez v0, :cond_4a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const v3, 0x7f05002c

    invoke-static {v0, v3}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    if-nez v0, :cond_3d

    const-string v0, "VideoScreen"

    const-string v3, "Not found no sound file : 2131034156"

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    :goto_26
    const/4 v3, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    if-eqz v0, :cond_66

    :cond_2b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_58

    :cond_33
    move-object v0, v3

    :goto_34
    if-nez v0, :cond_75

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;
    :try_end_39
    .catchall {:try_start_5 .. :try_end_39} :catchall_3a

    goto :goto_26

    :catchall_3a
    move-exception v0

    monitor-exit p0

    throw v0

    :cond_3d
    :try_start_3d
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setLooping(Z)V

    :cond_4a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_26

    :cond_58
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    if-eqz v0, :cond_33

    array-length v4, v0

    if-eqz v4, :cond_2b

    goto :goto_34

    :cond_66
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->p()[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_75

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    monitor-exit p0

    :goto_74
    return-void

    :cond_75
    move-object v3, v0

    const/4 v0, 0x0

    aget-object v0, v3, v0

    const-string v4, "[[SE]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_ea

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-ne v0, v2, :cond_ca

    move v0, v2

    :goto_8f
    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v5}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    aget-object v3, v3, v6

    invoke-virtual {p0, v5, v3}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->r()V

    invoke-static {v4, v3}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v4

    iput-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    if-nez v4, :cond_cc

    const-string v0, "VideoScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Faild create SE media : "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_bf
    :goto_bf
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    if-nez v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto/16 :goto_26

    :cond_ca
    move v0, v1

    goto :goto_8f

    :cond_cc
    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4, v5}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v3, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v3, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v3, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_bf

    :cond_ea
    const-string v4, "[[COMBINATION]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    if-eqz v0, :cond_109

    const-string v0, "VideoScreen"

    const-string v1, "Recursive not allowed. :COMBINATION in COMBINATION"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_fd
    :goto_fd
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    if-nez v0, :cond_106

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    :cond_106
    monitor-exit p0

    goto/16 :goto_74

    :cond_109
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v0, v2

    :goto_10f
    array-length v5, v3

    if-lt v0, v5, :cond_121

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/a/f;->a(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_135

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto/16 :goto_26

    :cond_121
    aget-object v5, v3, v0

    if-eqz v5, :cond_132

    aget-object v5, v3, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_132

    aget-object v5, v3, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_132
    add-int/lit8 v0, v0, 0x1

    goto :goto_10f

    :cond_135
    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    invoke-virtual {v3, v0}, Ljp/co/evangelion/nervagentapps/g/c/b;->a(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/g/c/c;

    move-result-object v3

    if-nez v3, :cond_152

    const-string v1, "VideoScreen"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Not found combination tag:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_fd

    :cond_152
    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto/16 :goto_26

    :cond_15f
    const-string v4, "[[PLAY]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2e2

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->s()V

    array-length v0, v3

    if-le v0, v2, :cond_371

    const/4 v0, 0x1

    aget-object v0, v3, v0

    if-eqz v0, :cond_371

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I
    :try_end_178
    .catchall {:try_start_3d .. :try_end_178} :catchall_3a

    move-result v0

    if-lez v0, :cond_371

    :try_start_17b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    const/4 v4, 0x1

    aget-object v4, v3, v4

    invoke-virtual {p0, v0, v4}, Ljp/co/evangelion/nervagentapps/a;->d(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->b(I)Z
    :try_end_18b
    .catch Ljava/lang/Throwable; {:try_start_17b .. :try_end_18b} :catch_251
    .catchall {:try_start_17b .. :try_end_18b} :catchall_3a

    move-result v0

    :goto_18c
    :try_start_18c
    array-length v4, v3

    if-le v4, v8, :cond_1b0

    const/4 v4, 0x2

    aget-object v4, v3, v4

    if-eqz v4, :cond_1b0

    const/4 v4, 0x2

    aget-object v4, v3, v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_1b0

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x2

    aget-object v5, v3, v5

    invoke-virtual {p0, v4, v5}, Ljp/co/evangelion/nervagentapps/a;->c(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    sput-object v4, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    :cond_1b0
    array-length v4, v3

    if-le v4, v9, :cond_279

    const/4 v4, 0x3

    aget-object v4, v3, v4

    if-eqz v4, :cond_279

    const/4 v4, 0x3

    aget-object v4, v3, v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_279

    const/4 v4, 0x1

    iput-boolean v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z
    :try_end_1c4
    .catchall {:try_start_18c .. :try_end_1c4} :catchall_3a

    :try_start_1c4
    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x3

    aget-object v5, v3, v5

    invoke-virtual {p0, v4, v5}, Ljp/co/evangelion/nervagentapps/a;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/i/a;->p:Ljava/lang/Integer;

    if-eqz v5, :cond_1df

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/i/a;->p:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-ne v5, v4, :cond_1df

    if-eqz v0, :cond_235

    :cond_1df
    new-instance v0, Ljava/lang/Integer;

    invoke-direct {v0, v4}, Ljava/lang/Integer;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->p:Ljava/lang/Integer;

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->v()V

    new-instance v0, Landroid/widget/ImageView;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    sget-object v5, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :try_end_214
    .catch Ljava/lang/Throwable; {:try_start_1c4 .. :try_end_214} :catch_26e
    .catchall {:try_start_1c4 .. :try_end_214} :catchall_3a

    :try_start_214
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/DrawableContainer;->setDither(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V
    :try_end_235
    .catch Ljava/lang/Throwable; {:try_start_214 .. :try_end_235} :catch_25c
    .catchall {:try_start_214 .. :try_end_235} :catchall_3a

    :cond_235
    :goto_235
    :try_start_235
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x4

    :goto_23b
    array-length v5, v3

    if-lt v0, v5, :cond_27d

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/a/f;->a(Ljava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_291

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    if-nez v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    goto/16 :goto_26

    :catch_251
    move-exception v0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    monitor-exit p0
    :try_end_25a
    .catchall {:try_start_235 .. :try_end_25a} :catchall_3a

    goto/16 :goto_74

    :catch_25c
    move-exception v0

    :try_start_25d
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    invoke-interface {v0}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const-string v1, "createDrivenAnimation"

    invoke-static {v0, v1}, Ljp/co/evangelion/nervagentapps/a/f;->b(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/Throwable;

    invoke-direct {v0}, Ljava/lang/Throwable;-><init>()V

    throw v0
    :try_end_26e
    .catch Ljava/lang/Throwable; {:try_start_25d .. :try_end_26e} :catch_26e
    .catchall {:try_start_25d .. :try_end_26e} :catchall_3a

    :catch_26e
    move-exception v0

    :try_start_26f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    monitor-exit p0

    goto/16 :goto_74

    :cond_279
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z

    goto :goto_235

    :cond_27d
    aget-object v5, v3, v0

    if-eqz v5, :cond_28e

    aget-object v5, v3, v0

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lez v5, :cond_28e

    aget-object v5, v3, v0

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_28e
    add-int/lit8 v0, v0, 0x1

    goto :goto_23b

    :cond_291
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->s()V

    invoke-static {v1, v0}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p0}, Landroid/media/MediaPlayer;->setOnErrorListener(Landroid/media/MediaPlayer$OnErrorListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_2d1

    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z

    if-eqz v0, :cond_2d1

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/AnimationDrawable;->setOneShot(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    :cond_2d1
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_fd

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setLooping(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto/16 :goto_fd

    :cond_2e2
    const-string v4, "[[WAIT]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_306

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->x:Landroid/os/Handler;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->y:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->x:Landroid/os/Handler;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->y:Ljava/lang/Runnable;

    int-to-long v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto/16 :goto_fd

    :cond_306
    const-string v4, "[[TOUCH]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_314

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    goto/16 :goto_fd

    :cond_314
    const-string v4, "[[LABEL]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_bf

    const-string v4, "[[GOTO]]"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32c

    const/4 v0, 0x1

    aget-object v0, v3, v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->b(Ljava/lang/String;)Z

    goto/16 :goto_bf

    :cond_32c
    const-string v3, "[[PAUSE]]"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_fd

    const-string v3, "[[EXIT]]"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_346

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    monitor-exit p0

    goto/16 :goto_74

    :cond_346
    const-string v3, "[[UNLOCK_GIFT1]]"

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_35b

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    sget-object v3, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    iget-object v4, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0, v3, v4}, Ljp/co/evangelion/nervagentapps/f/h;->a(Ljp/co/evangelion/nervagentapps/f/g;Ljp/co/evangelion/nervagentapps/f/f;)Z

    goto/16 :goto_bf

    :cond_35b
    const-string v3, "VideoScreen"

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "Unknown command Tag :"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_36f
    .catchall {:try_start_26f .. :try_end_36f} :catchall_3a

    goto/16 :goto_bf

    :cond_371
    move v0, v1

    goto/16 :goto_18c
.end method

.method private r()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private s()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private t()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_11

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->u:Landroid/media/MediaPlayer;

    :cond_11
    return-void
.end method

.method private u()V
    .registers 3

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->v()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    const v1, 0x7f070164

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/view/View;->destroyDrawingCache()V

    invoke-virtual {v0}, Landroid/view/View;->refreshDrawableState()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->refreshDrawableState()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->destroyDrawingCache()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    :cond_2a
    return-void
.end method

.method private v()V
    .registers 4

    const/4 v2, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    :cond_f
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    if-eqz v0, :cond_3b

    sget-object v0, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->n:Landroid/view/View;

    sget-object v1, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/view/View;->destroyDrawingCache()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->m:Landroid/widget/ImageView;

    :cond_3b
    return-void
.end method


# virtual methods
.method public final j()V
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->b:Ljp/co/evangelion/nervagentapps/f/e;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/e;->a()Ljp/co/evangelion/nervagentapps/f/f;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->r()I

    move-result v1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    iget v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->v:I

    if-eq v0, v1, :cond_79

    iput v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->v:I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervagentapps/a;->a(Ljava/lang/String;)Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    if-nez v0, :cond_46

    const-string v0, "VideoScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getTargetContext failed! : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/f/f;->m()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_45
    return-void

    :cond_46
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    const-string v2, "layout_inflater"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->d:Landroid/view/LayoutInflater;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/f;->v()Ljp/co/evangelion/nervagentapps/g/c/b;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    if-nez v0, :cond_79

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/c/b;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/g/c/b;-><init>(I)V

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->h:Landroid/content/Context;

    iget-object v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/f;->o()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljp/co/evangelion/nervagentapps/g/c/b;->b(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->g:Ljp/co/evangelion/nervagentapps/f/f;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervagentapps/f/f;->a(Ljp/co/evangelion/nervagentapps/g/c/b;)V

    :cond_79
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->i:Ljp/co/evangelion/nervagentapps/g/c/b;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/g/c/b;->b()Ljp/co/evangelion/nervagentapps/g/c/a;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    if-eqz v0, :cond_cb

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->c:Ljp/co/evangelion/nervagentapps/f/r;

    iget-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    invoke-virtual {v2}, Ljp/co/evangelion/nervagentapps/g/a;->b()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/f/r;->a(II)Ljp/co/evangelion/nervagentapps/f/o;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->j:Ljp/co/evangelion/nervagentapps/g/c/a;

    const-string v1, "[[CONTINUE]]"

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/g/c/a;->a(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a6

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->h()V

    :cond_a2
    :goto_a2
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->q()V

    goto :goto_45

    :cond_a6
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    if-eqz v0, :cond_a2

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->w:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-nez v0, :cond_a2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->h()V

    goto :goto_a2

    :cond_cb
    const-string v0, "VideoScreen"

    const-string v1, " no RenewableSessionData"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_45
.end method

.method public final l()V
    .registers 5

    const/4 v3, 0x0

    const/4 v2, 0x0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->x:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->y:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->s()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->r()V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->u()V

    sput-object v2, Ljp/co/evangelion/nervagentapps/i/a;->e:Ljava/lang/Integer;

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->p:Ljava/lang/Integer;

    iput-object v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->q:Ljava/lang/Integer;

    iput-boolean v3, p0, Ljp/co/evangelion/nervagentapps/i/a;->o:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->p()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_33

    aget-object v0, v0, v3

    const-string v1, "[[EXIT]]"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->i()V

    :cond_33
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->t()V

    return-void
.end method

.method public final m()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->f:Ljava/util/Iterator;

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    if-eqz v0, :cond_2a

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->w:Ljp/co/evangelion/nervagentapps/a/e;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/a/e;->b()Landroid/text/format/Time;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->k:Ljp/co/evangelion/nervagentapps/f/o;

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/o;->e()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->q()V

    :goto_29
    return-void

    :cond_2a
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    goto :goto_29
.end method

.method public final n()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->x:Landroid/os/Handler;

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/i/a;->y:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1b

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_1b
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_24
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_2d
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->t()V

    return-void
.end method

.method public final onCompletion(Landroid/media/MediaPlayer;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->t:Landroid/media/MediaPlayer;

    if-ne p1, v0, :cond_5

    :goto_4
    return-void

    :cond_5
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/DrawableContainer;->selectDrawable(I)Z

    :cond_14
    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->s:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    :cond_1d
    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->q()V

    goto :goto_4
.end method

.method public final onError(Landroid/media/MediaPlayer;II)Z
    .registers 7

    const-string v0, "VideoScreen"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "onError:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", extra:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    if-eqz v0, :cond_27

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/a;->l:Landroid/graphics/drawable/AnimationDrawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->stop()V

    :cond_27
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/a;->a:Ljp/co/evangelion/nervagentapps/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c;->b:Ljp/co/evangelion/nervagentapps/c;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervagentapps/b;->a(Ljp/co/evangelion/nervagentapps/c;)V

    const/4 v0, 0x0

    return v0
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    packed-switch v2, :pswitch_data_16

    :cond_9
    :goto_9
    return v0

    :pswitch_a
    iget-boolean v2, p0, Ljp/co/evangelion/nervagentapps/i/a;->r:Z

    if-nez v2, :cond_9

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervagentapps/i/a;->a(Z)V

    invoke-direct {p0}, Ljp/co/evangelion/nervagentapps/i/a;->q()V

    move v0, v1

    goto :goto_9

    :pswitch_data_16
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method
