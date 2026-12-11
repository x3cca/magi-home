.class public final enum Ljp/co/evangelion/nervagentapps/h/h;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Ljp/co/evangelion/nervagentapps/h/h;

.field private static final synthetic b:[Ljp/co/evangelion/nervagentapps/h/h;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Ljp/co/evangelion/nervagentapps/h/h;

    const-string v1, "FROM_ALARM_DITAIL"

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervagentapps/h/h;-><init>(Ljava/lang/String;)V

    sput-object v0, Ljp/co/evangelion/nervagentapps/h/h;->a:Ljp/co/evangelion/nervagentapps/h/h;

    const/4 v0, 0x1

    new-array v0, v0, [Ljp/co/evangelion/nervagentapps/h/h;

    const/4 v1, 0x0

    sget-object v2, Ljp/co/evangelion/nervagentapps/h/h;->a:Ljp/co/evangelion/nervagentapps/h/h;

    aput-object v2, v0, v1

    sput-object v0, Ljp/co/evangelion/nervagentapps/h/h;->b:[Ljp/co/evangelion/nervagentapps/h/h;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Ljp/co/evangelion/nervagentapps/h/h;
    .registers 2

    const-class v0, Ljp/co/evangelion/nervagentapps/h/h;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/h/h;

    return-object v0
.end method

.method public static values()[Ljp/co/evangelion/nervagentapps/h/h;
    .registers 4

    const/4 v3, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/h/h;->b:[Ljp/co/evangelion/nervagentapps/h/h;

    array-length v1, v0

    new-array v2, v1, [Ljp/co/evangelion/nervagentapps/h/h;

    invoke-static {v0, v3, v2, v3, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v2
.end method
