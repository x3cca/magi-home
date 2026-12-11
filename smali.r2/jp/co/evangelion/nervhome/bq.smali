.class final Ljp/co/evangelion/nervhome/bq;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Ljp/co/evangelion/nervhome/bp;


# direct methods
.method constructor <init>(Ljp/co/evangelion/nervhome/bp;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/bq;->b:Ljp/co/evangelion/nervhome/bp;

    iput-object p2, p0, Ljp/co/evangelion/nervhome/bq;->a:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/bq;->b:Ljp/co/evangelion/nervhome/bp;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/bp;->b:Landroid/widget/TextView;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/bq;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
