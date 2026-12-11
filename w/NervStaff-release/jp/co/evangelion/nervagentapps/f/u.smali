.class public final enum Ljp/co/evangelion/nervagentapps/f/u;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/f/u;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/f/u;

.field private static final synthetic e:[Ljp/co/evangelion/nervagentapps/f/u;


# instance fields
.field public final c:I

.field public final d:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v3, 0x1

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/u;

    const-string v1, "MESSAGE"

    const-string v2, "Message"

    invoke-direct {v0, v1, v4, v3, v2}, Ljp/co/evangelion/nervagentapps/f/u;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/u;->a:Ljp/co/evangelion/nervagentapps/f/u;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/u;

    const-string v1, "VIDEO"

    const-string v2, "Video"

    invoke-direct {v0, v1, v3, v5, v2}, Ljp/co/evangelion/nervagentapps/f/u;-><init>(Ljava/lang/String;IILjava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/u;->b:Ljp/co/evangelion/nervagentapps/f/u;

    new-array v0, v5, [Ljp/co/evangelion/nervagentapps/f/u;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/u;->a:Ljp/co/evangelion/nervagentapps/f/u;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/u;->b:Ljp/co/evangelion/nervagentapps/f/u;

    aput-object v1, v0, v3

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/u;->e:[Ljp/co/evangelion/nervagentapps/f/u;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
    .registers 5

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ljp/co/evangelion/nervagentapps/f/u;->c:I

    iput-object p4, p0, Ljp/co/evangelion/nervagentapps/f/u;->d:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/f/u;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/f/u;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/u;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/f/u;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/u;->e:[Ljp/co/evangelion/nervagentapps/f/u;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/f/u;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
