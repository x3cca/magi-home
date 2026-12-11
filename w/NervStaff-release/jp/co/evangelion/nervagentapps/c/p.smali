.class public final enum Ljp/co/evangelion/nervagentapps/c/p;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/c/p;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/c/p;

.field private static final synthetic c:[Ljp/co/evangelion/nervagentapps/c/p;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/p;

    const-string v1, "FIRSTNAME"

    invoke-direct {v0, v1, v2}, Ljp/co/evangelion/nervagentapps/c/p;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/p;

    const-string v1, "LASTNAME"

    invoke-direct {v0, v1, v3}, Ljp/co/evangelion/nervagentapps/c/p;-><init>(Ljava/lang/String;I)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    const/4 v0, 0x2

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/c/p;

    sget-object v1, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    aput-object v1, v0, v2

    sget-object v1, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    aput-object v1, v0, v3

    sput-object v0, Ljp/co/evangelion/nervagentapps/c/p;->c:[Ljp/co/evangelion/nervagentapps/c/p;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/c/p;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/c/p;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/c/p;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/c/p;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/c/p;->c:[Ljp/co/evangelion/nervagentapps/c/p;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/c/p;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
