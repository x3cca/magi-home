.class public final enum Ljp/co/evangelion/nervagentapps/f/p;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/f/p;

.field public static final enum b:Ljp/co/evangelion/nervagentapps/f/p;

.field public static final enum c:Ljp/co/evangelion/nervagentapps/f/p;

.field public static final enum d:Ljp/co/evangelion/nervagentapps/f/p;

.field private static final synthetic f:[Ljp/co/evangelion/nervagentapps/f/p;


# instance fields
.field private e:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/p;

    const-string v1, "UNREAD"

    invoke-direct {v0, v1, v2, v3}, Ljp/co/evangelion/nervagentapps/f/p;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/p;

    const-string v1, "STARTING"

    invoke-direct {v0, v1, v3, v4}, Ljp/co/evangelion/nervagentapps/f/p;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/p;

    const-string v1, "ALREADY"

    invoke-direct {v0, v1, v4, v5}, Ljp/co/evangelion/nervagentapps/f/p;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    new-instance v0, Ljp/co/evangelion/nervagentapps/f/p;

    const-string v1, "INVALID"

    invoke-direct {v0, v1, v5, v2}, Ljp/co/evangelion/nervagentapps/f/p;-><init>(Ljava/lang/String;II)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/p;->d:Ljp/co/evangelion/nervagentapps/f/p;

    const/4 v0, 0x4

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/f/p;

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->a:Ljp/co/evangelion/nervagentapps/f/p;

    aput-object v1, v0, v2

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->b:Ljp/co/evangelion/nervagentapps/f/p;

    aput-object v1, v0, v3

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->c:Ljp/co/evangelion/nervagentapps/f/p;

    aput-object v1, v0, v4

    sget-object v1, Ljp/co/evangelion/nervagentapps/f/p;->d:Ljp/co/evangelion/nervagentapps/f/p;

    aput-object v1, v0, v5

    sput-object v0, Ljp/co/evangelion/nervagentapps/f/p;->f:[Ljp/co/evangelion/nervagentapps/f/p;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Ljp/co/evangelion/nervagentapps/f/p;->e:I

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/f/p;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/p;->e:I

    return v0
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/f/p;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/f/p;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/f/p;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/f/p;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/f/p;->f:[Ljp/co/evangelion/nervagentapps/f/p;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/f/p;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervagentapps/f/p;->e:I

    return v0
.end method
