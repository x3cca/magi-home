.class final Ljp/co/evangelion/nervagentapps/d/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljp/co/evangelion/nervagentapps/d/a;

.field private final synthetic b:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervagentapps/d/a;Landroid/widget/ScrollView;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/d/f;->a:Ljp/co/evangelion/nervagentapps/d/a;

    iput-object p2, p0, Ljp/co/evangelion/nervagentapps/d/f;->b:Landroid/widget/ScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/d/f;->b:Landroid/widget/ScrollView;

    const/16 v1, 0x82

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method
