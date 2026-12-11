.class final Ljp/co/evangelion/nervagentapps/i/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/i/a;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/i/a;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/i/b;->a:Ljp/co/evangelion/nervagentapps/i/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/i/b;->a:Ljp/co/evangelion/nervagentapps/i/a;

    invoke-static {v0}, Ljp/co/evangelion/nervagentapps/i/a;->a(Ljp/co/evangelion/nervagentapps/i/a;)V

    return-void
.end method
