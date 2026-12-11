.class public final Ljp/co/evangelion/nervagentapps/f/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Cloneable;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/text/format/Time;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Landroid/text/format/Time;->year:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    iget v0, p1, Landroid/text/format/Time;->month:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    iget v0, p1, Landroid/text/format/Time;->monthDay:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->c:I

    iget v0, p1, Landroid/text/format/Time;->hour:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    iget v0, p1, Landroid/text/format/Time;->minute:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    iget v0, p1, Landroid/text/format/Time;->second:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->f:I

    return-void
.end method

.method public static a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I
    .registers 11

    const/4 v3, 0x1

    const/4 v4, -0x1

    const/4 v5, 0x0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    if-ge v1, v0, :cond_2b

    move v2, v3

    :goto_a
    move v6, v1

    move v1, v5

    :goto_c
    if-lt v6, v0, :cond_34

    mul-int v0, v1, v2

    :goto_10
    add-int/lit8 v6, v0, 0x0

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    if-ge v0, v1, :cond_42

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    iget v0, p1, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    :goto_1c
    move v2, v1

    move v1, v5

    :goto_1e
    if-lt v2, v0, :cond_4e

    mul-int v5, v1, v3

    :cond_22
    add-int v0, v6, v5

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->c:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/w;->c:I

    sub-int/2addr v1, v2

    add-int/2addr v0, v1

    return v0

    :cond_2b
    if-le v1, v0, :cond_32

    move v2, v4

    move v8, v0

    move v0, v1

    move v1, v8

    goto :goto_a

    :cond_32
    move v0, v5

    goto :goto_10

    :cond_34
    invoke-static {v6}, Ljp/co/evangelion/nervagentapps/f/w;->a(I)Z

    move-result v7

    if-eqz v7, :cond_3f

    add-int/lit16 v1, v1, 0x16e

    :goto_3c
    add-int/lit8 v6, v6, 0x1

    goto :goto_c

    :cond_3f
    add-int/lit16 v1, v1, 0x16d

    goto :goto_3c

    :cond_42
    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    if-le v0, v1, :cond_22

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    move v3, v4

    goto :goto_1c

    :cond_4e
    packed-switch v2, :pswitch_data_8c

    const-string v4, "SessTime"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "unknown month : "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_65
    :goto_65
    add-int/lit8 v2, v2, 0x1

    goto :goto_1e

    :pswitch_68
    add-int/lit8 v1, v1, 0x1f

    goto :goto_65

    :pswitch_6b
    add-int/lit8 v1, v1, 0x1c

    iget v4, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/f/w;->a(I)Z

    move-result v4

    if-eqz v4, :cond_77

    add-int/lit8 v1, v1, 0x1

    :cond_77
    iget v4, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    iget v5, p1, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    if-eq v4, v5, :cond_65

    iget v4, p1, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    invoke-static {v4}, Ljp/co/evangelion/nervagentapps/f/w;->a(I)Z

    move-result v4

    if-eqz v4, :cond_65

    add-int/lit8 v1, v1, 0x1

    goto :goto_65

    :pswitch_88
    add-int/lit8 v1, v1, 0x1e

    goto :goto_65

    nop

    :pswitch_data_8c
    .packed-switch 0x1
        :pswitch_68
        :pswitch_6b
        :pswitch_68
        :pswitch_88
        :pswitch_68
        :pswitch_88
        :pswitch_68
        :pswitch_68
        :pswitch_88
        :pswitch_68
        :pswitch_88
        :pswitch_68
    .end packed-switch
.end method

.method public static a(Ljp/co/evangelion/nervagentapps/f/w;I)Ljp/co/evangelion/nervagentapps/f/w;
    .registers 6

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/4 v2, 0x5

    invoke-virtual {v0, v2, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/text/format/Time;->set(J)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    return-object v0
.end method

.method private static a(I)Z
    .registers 3

    const/4 v0, 0x1

    rem-int/lit8 v1, p0, 0x4

    if-nez v1, :cond_e

    rem-int/lit8 v1, p0, 0x64

    if-eqz v1, :cond_a

    :cond_9
    :goto_9
    return v0

    :cond_a
    rem-int/lit16 v1, p0, 0x190

    if-eqz v1, :cond_9

    :cond_e
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public static b(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I
    .registers 5

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x18

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    add-int/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    sub-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x3c

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    sub-int/2addr v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public static b(Ljp/co/evangelion/nervagentapps/f/w;I)Ljp/co/evangelion/nervagentapps/f/w;
    .registers 6

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v2, 0xa

    invoke-virtual {v0, v2, p1}, Ljava/util/Calendar;->add(II)V

    invoke-virtual {v0}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Landroid/text/format/Time;->set(J)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/w;

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/f/w;-><init>(Landroid/text/format/Time;)V

    return-object v0
.end method

.method public static c(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I
    .registers 5

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->b(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    iget v1, p1, Ljp/co/evangelion/nervagentapps/f/w;->f:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/w;->f:I

    sub-int/2addr v1, v2

    add-int/2addr v0, v1

    return v0
.end method

.method public static d(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I
    .registers 4

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v0

    invoke-virtual {p1}, Ljp/co/evangelion/nervagentapps/f/w;->a()Landroid/text/format/Time;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/text/format/Time;->compare(Landroid/text/format/Time;Landroid/text/format/Time;)I

    move-result v0

    return v0
.end method


# virtual methods
.method public final a()Landroid/text/format/Time;
    .registers 8

    new-instance v0, Landroid/text/format/Time;

    invoke-direct {v0}, Landroid/text/format/Time;-><init>()V

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->f:I

    iget v2, p0, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    iget v3, p0, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    iget v4, p0, Ljp/co/evangelion/nervagentapps/f/w;->c:I

    iget v5, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    add-int/lit8 v5, v5, -0x1

    iget v6, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    invoke-virtual/range {v0 .. v6}, Landroid/text/format/Time;->set(IIIIII)V

    return-object v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/w;)Z
    .registers 3

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public final b()Ljp/co/evangelion/nervagentapps/f/w;
    .registers 2

    :try_start_0
    invoke-super {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/w;
    :try_end_6
    .catch Ljava/lang/CloneNotSupportedException; {:try_start_0 .. :try_end_6} :catch_7

    :goto_6
    return-object v0

    :catch_7
    move-exception v0

    const/4 v0, 0x0

    goto :goto_6
.end method

.method public final b(Ljp/co/evangelion/nervagentapps/f/w;)Z
    .registers 4

    const/4 v0, 0x1

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v1

    if-ne v0, v1, :cond_8

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public final c(Ljp/co/evangelion/nervagentapps/f/w;)Z
    .registers 3

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public final synthetic clone()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ljp/co/evangelion/nervagentapps/f/w;->b()Ljp/co/evangelion/nervagentapps/f/w;

    move-result-object v0

    return-object v0
.end method

.method public final d(Ljp/co/evangelion/nervagentapps/f/w;)Z
    .registers 3

    invoke-static {p0, p1}, Ljp/co/evangelion/nervagentapps/f/w;->a(Ljp/co/evangelion/nervagentapps/f/w;Ljp/co/evangelion/nervagentapps/f/w;)I

    move-result v0

    if-lez v0, :cond_8

    const/4 v0, 0x1

    :goto_7
    return v0

    :cond_8
    const/4 v0, 0x0

    goto :goto_7
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->c:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ". "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->d:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->e:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Ljp/co/evangelion/nervagentapps/f/w;->f:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
