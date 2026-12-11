.class public final enum Ljp/co/evangelion/nervagentapps/g/b/c;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/g/b/c;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/g/b/c;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/g/b/c;

.field public static final enum d:Ljp/co/evangelion/nervagentapps/g/b/c;

.field private static final synthetic i:[Ljp/co/evangelion/nervagentapps/g/b/c;


# instance fields
.field private final e:Ljava/lang/String;

.field private f:I

.field private g:I

.field private h:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    const-string v1, "MORNING"

    const-string v2, "[[MORNING]]"

    const-string v3, "No set MORNING"

    invoke-direct {v0, v1, v4, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->a:Ljp/co/evangelion/nervagentapps/g/b/c;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    const-string v1, "DAYTIME"

    const-string v2, "[[DAYTIME]]"

    const-string v3, "No set DAYTIME"

    invoke-direct {v0, v1, v5, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->b:Ljp/co/evangelion/nervagentapps/g/b/c;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    const-string v1, "EVENING"

    const-string v2, "[[EVENING]]"

    const-string v3, "No set EVENING"

    invoke-direct {v0, v1, v6, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->c:Ljp/co/evangelion/nervagentapps/g/b/c;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    const-string v1, "BEDTIME"

    const-string v2, "[[BEDTIME]]"

    const-string v3, "Sleep Time..."

    invoke-direct {v0, v1, v7, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/c;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->d:Ljp/co/evangelion/nervagentapps/g/b/c;

    const/4 v0, 0x4

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/g/b/c;

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/c;->a:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/c;->b:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v1, v0, v5

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/c;->c:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v1, v0, v6

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/c;->d:Ljp/co/evangelion/nervagentapps/g/b/c;

    aput-object v1, v0, v7

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->i:[Ljp/co/evangelion/nervagentapps/g/b/c;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 6

    const/4 v0, -0x1

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->f:I

    iput v0, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->g:I

    iput-object p3, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->e:Ljava/lang/String;

    iput-object p4, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->h:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/g/b/c;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b/c;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/g/b/c;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/c;->i:[Ljp/co/evangelion/nervagentapps/g/b/c;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/g/b/c;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final a(IILjava/lang/String;)V
    .registers 4

    iput p1, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->f:I

    iput p2, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->g:I

    iput-object p3, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->h:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->h:Ljava/lang/String;

    return-object v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/g/b/c;->g:I

    return v0
.end method
