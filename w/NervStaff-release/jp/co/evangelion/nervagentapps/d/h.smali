.class public final enum Ljp/co/evangelion/nervagentapps/d/h;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/d/h;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/d/h;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/d/h;

.field private static final synthetic e:[Ljp/co/evangelion/nervagentapps/d/h;


# instance fields
.field public final d:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/4 v5, 0x3

    const/4 v4, 0x0

    const/4 v3, 0x2

    const/4 v2, 0x1

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/h;

    const-string v1, "RECEIVE"

    invoke-direct {v0, v1, v4, v2}, Ljp/co/evangelion/nervagentapps/d/h;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/h;

    const-string v1, "SEND"

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/nervagentapps/d/h;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    new-instance v0, Ljp/co/evangelion/nervagentapps/d/h;

    const-string v1, "NONE"

    invoke-direct {v0, v1, v3, v5}, Ljp/co/evangelion/nervagentapps/d/h;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/h;->c:Ljp/co/evangelion/nervagentapps/d/h;

    new-array v0, v5, [Ljp/co/evangelion/nervagentapps/d/h;

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->a:Ljp/co/evangelion/nervagentapps/d/h;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->b:Ljp/co/evangelion/nervagentapps/d/h;

    aput-object v1, v0, v2

    sget-object v1, Ljp/co/evangelion/nervagentapps/d/h;->c:Ljp/co/evangelion/nervagentapps/d/h;

    aput-object v1, v0, v3

    sput-object v0, Ljp/co/evangelion/nervagentapps/d/h;->e:[Ljp/co/evangelion/nervagentapps/d/h;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ljp/co/evangelion/nervagentapps/d/h;->d:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/d/h;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/d/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/d/h;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/d/h;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/d/h;->e:[Ljp/co/evangelion/nervagentapps/d/h;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/d/h;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
