.class public final enum Ljp/co/evangelion/nervagentapps/f/a/b;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/f/a/b;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/f/a/b;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/f/a/b;

.field public static final enum d:Ljp/co/evangelion/nervagentapps/f/a/b;

.field public static final enum e:Ljp/co/evangelion/nervagentapps/f/a/b;

.field private static final synthetic h:[Ljp/co/evangelion/nervagentapps/f/a/b;


# instance fields
.field private final f:I

.field private g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    const-string v1, "MIN_5"

    const/4 v2, 0x5

    const-string v3, "5 min"

    invoke-direct {v0, v1, v4, v2, v3}, Ljp/co/evangelion/nervagentapps/f/a/b;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    const-string v1, "MIN_10"

    const/16 v2, 0xa

    const-string v3, "10 min"

    invoke-direct {v0, v1, v5, v2, v3}, Ljp/co/evangelion/nervagentapps/f/a/b;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    const-string v1, "MIN_15"

    const/16 v2, 0xf

    const-string v3, "15 min"

    invoke-direct {v0, v1, v6, v2, v3}, Ljp/co/evangelion/nervagentapps/f/a/b;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    const-string v1, "MIN_30"

    const/16 v2, 0x1e

    const-string v3, "30 min"

    invoke-direct {v0, v1, v7, v2, v3}, Ljp/co/evangelion/nervagentapps/f/a/b;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    const-string v1, "NONE"

    const-string v2, "none"

    invoke-direct {v0, v1, v8, v4, v2}, Ljp/co/evangelion/nervagentapps/f/a/b;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    const/4 v0, 0x5

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/f/a/b;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    aput-object v1, v0, v5

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    aput-object v1, v0, v6

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    aput-object v1, v0, v7

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    aput-object v1, v0, v8

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->h:[Ljp/co/evangelion/nervagentapps/f/a/b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    iput-object p4, p0, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    return-void
.end method

.method public static a(I)Ljp/co/evangelion/nervagentapps/f/a/b;
    .registers 2

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    if-gt v0, p0, :cond_9

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    :goto_8
    return-object v0

    :cond_9
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    if-gt v0, p0, :cond_12

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    goto :goto_8

    :cond_12
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    if-le v0, p0, :cond_2a

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    if-gt v0, p0, :cond_21

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    goto :goto_8

    :cond_21
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    iget v0, v0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    if-gt v0, p0, :cond_2a

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    goto :goto_8

    :cond_2a
    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    goto :goto_8
.end method

.method public static a(Landroid/content/Context;)V
    .registers 4

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->a:Ljp/co/evangelion/nervagentapps/f/a/b;

    const v2, 0x7f080035

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->b:Ljp/co/evangelion/nervagentapps/f/a/b;

    const v2, 0x7f080036

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->c:Ljp/co/evangelion/nervagentapps/f/a/b;

    const v2, 0x7f080037

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->d:Ljp/co/evangelion/nervagentapps/f/a/b;

    const v2, 0x7f080038

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/b;->e:Ljp/co/evangelion/nervagentapps/f/a/b;

    const v2, 0x7f080039

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/f/a/b;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/a/b;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/f/a/b;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/a/b;->h:[Ljp/co/evangelion/nervagentapps/f/a/b;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/f/a/b;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/a/b;->f:I

    return v0
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/f/a/b;->g:Ljava/lang/String;

    return-object v0
.end method
