.class public final enum Ljp/co/evangelion/nervagentapps/g/b/d;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/g/b/d;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/g/b/d;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/g/b/d;

.field public static final enum d:Ljp/co/evangelion/nervagentapps/g/b/d;

.field private static final synthetic g:[Ljp/co/evangelion/nervagentapps/g/b/d;


# instance fields
.field private final e:Ljava/lang/String;

.field private f:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    const-string v1, "JUST"

    const-string v2, "[[JUST]]"

    const-string v3, "No set JUST"

    invoke-direct {v0, v1, v4, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->a:Ljp/co/evangelion/nervagentapps/g/b/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    const-string v1, "YESTERDAY"

    const-string v2, "[[YESTERDAY]]"

    const-string v3, "No set YESTERDAY"

    invoke-direct {v0, v1, v5, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->b:Ljp/co/evangelion/nervagentapps/g/b/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    const-string v1, "OTHERDAY"

    const-string v2, "[[OTHERDAY]]"

    const-string v3, "No set OTHERDAY"

    invoke-direct {v0, v1, v6, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->c:Ljp/co/evangelion/nervagentapps/g/b/d;

    new-instance v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    const-string v1, "INVALID"

    const-string v2, ""

    const-string v3, ""

    invoke-direct {v0, v1, v7, v2, v3}, Ljp/co/evangelion/nervagentapps/g/b/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->d:Ljp/co/evangelion/nervagentapps/g/b/d;

    const/4 v0, 0x4

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/g/b/d;

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/d;->a:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/d;->b:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v1, v0, v5

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/d;->c:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v1, v0, v6

    sget-object v1, Ljp/co/evangelion/nervagentapps/g/b/d;->d:Ljp/co/evangelion/nervagentapps/g/b/d;

    aput-object v1, v0, v7

    sput-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->g:[Ljp/co/evangelion/nervagentapps/g/b/d;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Ljp/co/evangelion/nervagentapps/g/b/d;->e:Ljava/lang/String;

    iput-object p4, p0, Ljp/co/evangelion/nervagentapps/g/b/d;->f:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/g/b/d;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/g/b/d;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/g/b/d;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/g/b/d;->g:[Ljp/co/evangelion/nervagentapps/g/b/d;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/g/b/d;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/d;->e:Ljava/lang/String;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/g/b/d;->f:Ljava/lang/String;

    return-void
.end method

.method public final b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/g/b/d;->f:Ljava/lang/String;

    return-object v0
.end method
