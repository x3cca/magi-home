.class public final enum Ljp/co/evangelion/nervagentapps/f/g;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/f/g;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/f/g;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/f/g;

.field public static final enum d:Ljp/co/evangelion/nervagentapps/f/g;

.field public static final enum e:Ljp/co/evangelion/nervagentapps/f/g;

.field public static final enum f:Ljp/co/evangelion/nervagentapps/f/g;

.field private static final synthetic h:[Ljp/co/evangelion/nervagentapps/f/g;


# instance fields
.field public final g:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "ICON"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "VIDEO"

    invoke-direct {v0, v1, v3, v4}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->b:Ljp/co/evangelion/nervagentapps/f/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "ALERM"

    invoke-direct {v0, v1, v4, v5}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "GIFT1"

    invoke-direct {v0, v1, v5, v6}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "GIFT2"

    invoke-direct {v0, v1, v6, v7}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->e:Ljp/co/evangelion/nervagentapps/f/g;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/g;

    const-string v1, "GIFT3"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v7, v2}, Ljp/co/evangelion/nervagentapps/f/g;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->f:Ljp/co/evangelion/nervagentapps/f/g;

    const/4 v0, 0x6

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/f/g;

    const/4 v1, 0x0

    sget-object v2, Ljp/co/evangelion/nervagentapps/f/g;->a:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v2, v0, v1

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->b:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v1, v0, v3

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->c:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->d:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v1, v0, v5

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->e:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v1, v0, v6

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/g;->f:Ljp/co/evangelion/nervagentapps/f/g;

    aput-object v1, v0, v7

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/g;->h:[Ljp/co/evangelion/nervagentapps/f/g;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ljp/co/evangelion/nervagentapps/f/g;->g:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/f/g;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/f/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/g;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/f/g;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/g;->h:[Ljp/co/evangelion/nervagentapps/f/g;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/f/g;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
