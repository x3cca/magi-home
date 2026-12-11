.class public Ljp/co/evangelion/nervagentapps/f/f;
.super Ljava/lang/Object;


# static fields
.field private static synthetic v:[I


# instance fields
.field protected a:Landroid/graphics/Bitmap;

.field protected b:Landroid/graphics/Bitmap;

.field protected c:Ljava/lang/String;

.field protected d:Ljava/lang/String;

.field protected e:Ljava/lang/String;

.field protected f:Ljava/lang/String;

.field protected g:I

.field protected h:Ljava/lang/String;

.field protected i:Ljava/lang/String;

.field protected j:Ljava/lang/String;

.field protected k:Ljp/co/evangelion/nervagentapps/f/w;

.field protected l:Ljp/co/evangelion/nervagentapps/f/w;

.field protected m:Ljp/co/evangelion/nervagentapps/g/a/b;

.field protected n:Ljp/co/evangelion/nervagentapps/g/b/f;

.field protected o:Ljp/co/evangelion/nervagentapps/g/c/b;

.field p:Z

.field q:Z

.field r:Z

.field s:Z

.field t:Z

.field u:Z


# direct methods
.method public constructor <init>()V
    .registers 4

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->a:Landroid/graphics/Bitmap;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->b:Landroid/graphics/Bitmap;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->c:Ljava/lang/String;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->d:Ljava/lang/String;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->e:Ljava/lang/String;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->f:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->h:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->i:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->j:Ljava/lang/String;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->k:Ljp/co/evangelion/nervagentapps/f/w;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->l:Ljp/co/evangelion/nervagentapps/f/w;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->m:Ljp/co/evangelion/nervagentapps/g/a/b;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->n:Ljp/co/evangelion/nervagentapps/g/b/f;

    iput-object v1, p0, Ljp/co/evangelion/nervagentapps/f/f;->o:Ljp/co/evangelion/nervagentapps/g/c/b;

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    return-void
.end method

.method private static synthetic a()[I
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/f;->v:[I

    if-eqz v0, :cond_5

    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/g;->values()[Ljp/co/evangelion/nervagentapps/f/g;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_4f

    :goto_15
    :try_start_15
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_4d

    :goto_1e
    :try_start_1e
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->e:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_4b

    :goto_27
    :try_start_27
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->f:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_49

    :goto_30
    :try_start_30
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_47

    :goto_39
    :try_start_39
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->b:Ljp/co/evangelion/nervagentapps/f/g;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_42
    .catch Ljava/lang/NoSuchFieldError; {:try_start_39 .. :try_end_42} :catch_45

    :goto_42
    sput-object v0, Ljp/co/evangelion/nervagentapps/f/f;->v:[I

    goto :goto_4

    :catch_45
    move-exception v1

    goto :goto_42

    :catch_47
    move-exception v1

    goto :goto_39

    :catch_49
    move-exception v1

    goto :goto_30

    :catch_4b
    move-exception v1

    goto :goto_27

    :catch_4d
    move-exception v1

    goto :goto_1e

    :catch_4f
    move-exception v1

    goto :goto_15
.end method

.method public static b(I)Ljava/lang/String;
    .registers 3

    const/16 v0, 0x64

    if-lt p0, v0, :cond_9

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    :goto_8
    return-object v0

    :cond_9
    const/16 v0, 0xa

    if-lt p0, v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_21
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "00"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8
.end method


# virtual methods
.method public final a(I)V
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/f;)V
    .registers 3

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->a:Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->a:Landroid/graphics/Bitmap;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->b:Landroid/graphics/Bitmap;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->b:Landroid/graphics/Bitmap;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->c:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->c:Ljava/lang/String;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->d:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->d:Ljava/lang/String;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->e:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->e:Ljava/lang/String;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->f:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->f:Ljava/lang/String;

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->h:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->h:Ljava/lang/String;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->i:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->i:Ljava/lang/String;

    iget-object v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->j:Ljava/lang/String;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->j:Ljava/lang/String;

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    iget-boolean v0, p1, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    iput-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/w;I)V
    .registers 4

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->k:Ljp/co/evangelion/nervagentapps/f/w;

    invoke-static {p1, p2}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;I)Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->l:Ljp/co/evangelion/nervagentapps/f/w;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/g/a/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->m:Ljp/co/evangelion/nervagentapps/g/a/b;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/g/b/f;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->n:Ljp/co/evangelion/nervagentapps/g/b/f;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/g/c/b;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->o:Ljp/co/evangelion/nervagentapps/g/c/b;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/g;)Z
    .registers 5

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/f;->a()[I

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_38

    const-string v0, "ContactData"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unkown Unlock type :"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p1, Ljp/co/evangelion/nervagentapps/f/g;->g:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_24
    return v0

    :pswitch_25
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->p:Z

    goto :goto_24

    :pswitch_28
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->q:Z

    goto :goto_24

    :pswitch_2b
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->r:Z

    goto :goto_24

    :pswitch_2e
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->s:Z

    goto :goto_24

    :pswitch_31
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->t:Z

    goto :goto_24

    :pswitch_34
    iget-boolean v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->u:Z

    goto :goto_24

    nop

    :pswitch_data_38
    .packed-switch 0x1
        :pswitch_25
        :pswitch_28
        :pswitch_2b
        :pswitch_2e
        :pswitch_31
        :pswitch_34
    .end packed-switch
.end method

.method public final b(Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->a:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->c:Ljava/lang/String;

    return-void
.end method

.method public final c(Landroid/graphics/Bitmap;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->b:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final c(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->d:Ljava/lang/String;

    return-void
.end method

.method public final d(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->e:Ljava/lang/String;

    return-void
.end method

.method public final e(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->f:Ljava/lang/String;

    return-void
.end method

.method public final f(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->h:Ljava/lang/String;

    return-void
.end method

.method public final g()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->a:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final g(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->i:Ljava/lang/String;

    return-void
.end method

.method public final h()Landroid/graphics/Bitmap;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->b:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public final h(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/f/f;->j:Ljava/lang/String;

    return-void
.end method

.method public final i()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final i(Ljava/lang/String;)V
    .registers 3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    return-void
.end method

.method public final j()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final l()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->f:Ljava/lang/String;

    return-object v0
.end method

.method public final m()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final n()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final o()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->j:Ljava/lang/String;

    return-object v0
.end method

.method public final p()Ljp/co/evangelion/nervagentapps/f/w;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->k:Ljp/co/evangelion/nervagentapps/f/w;

    return-object v0
.end method

.method public final q()Ljp/co/evangelion/nervagentapps/f/w;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->l:Ljp/co/evangelion/nervagentapps/f/w;

    return-object v0
.end method

.method public final r()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    return v0
.end method

.method public final s()Ljava/lang/String;
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->g:I

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/f/f;->b(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final t()Ljp/co/evangelion/nervagentapps/g/a/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->m:Ljp/co/evangelion/nervagentapps/g/a/b;

    return-object v0
.end method

.method public final u()Ljp/co/evangelion/nervagentapps/g/b/f;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->n:Ljp/co/evangelion/nervagentapps/g/b/f;

    return-object v0
.end method

.method public final v()Ljp/co/evangelion/nervagentapps/g/c/b;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/f;->o:Ljp/co/evangelion/nervagentapps/g/c/b;

    return-object v0
.end method
