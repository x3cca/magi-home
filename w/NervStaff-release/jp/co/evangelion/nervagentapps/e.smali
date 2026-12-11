.class final Ljp/co/evangelion/nervagentapps/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljp/co/evangelion/nervagentapps/c/q;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/NervStaffActivity;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/e;->a:Ljp/co/evangelion/nervagentapps/NervStaffActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->c()Ljp/co/evangelion/nervagentapps/f/x;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/e;->a:Ljp/co/evangelion/nervagentapps/NervStaffActivity;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)Ljp/co/evangelion/nervagentapps/c/m;

    move-result-object v1

    sget-object v2, Ljp/co/evangelion/nervagentapps/c/p;->b:Ljp/co/evangelion/nervagentapps/c/p;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/p;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->c()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/x;->b(Ljava/lang/String;)V

    :cond_1d
    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/e;->a:Ljp/co/evangelion/nervagentapps/NervStaffActivity;

    invoke-static {v1}, Ljp/co/evangelion/nervagentapps/NervStaffActivity;->a(Ljp/co/evangelion/nervagentapps/NervStaffActivity;)Ljp/co/evangelion/nervagentapps/c/m;

    move-result-object v1

    sget-object v2, Ljp/co/evangelion/nervagentapps/c/p;->a:Ljp/co/evangelion/nervagentapps/c/p;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervagentapps/c/m;->a(Ljp/co/evangelion/nervagentapps/c/p;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->b()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervagentapps/f/x;->a(Ljava/lang/String;)V

    :cond_36
    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/x;->g()I

    return-void
.end method
