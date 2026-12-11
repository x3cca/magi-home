.class Ljp/co/evangelion/nervhome/ad;
.super Ljava/lang/Object;


# instance fields
.field l:J

.field m:I

.field n:J

.field o:I

.field p:I

.field q:I

.field r:I

.field s:I

.field t:Z


# direct methods
.method constructor <init>()V
    .registers 5

    const-wide/16 v2, -0x1

    const/4 v1, 0x1

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide v2, p0, Ljp/co/evangelion/nervhome/ad;->l:J

    iput-wide v2, p0, Ljp/co/evangelion/nervhome/ad;->n:J

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->o:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->p:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->q:I

    iput v1, p0, Ljp/co/evangelion/nervhome/ad;->r:I

    iput v1, p0, Ljp/co/evangelion/nervhome/ad;->s:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/ad;->t:Z

    return-void
.end method

.method constructor <init>(Ljp/co/evangelion/nervhome/ad;)V
    .registers 6

    const-wide/16 v2, -0x1

    const/4 v1, 0x1

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide v2, p0, Ljp/co/evangelion/nervhome/ad;->l:J

    iput-wide v2, p0, Ljp/co/evangelion/nervhome/ad;->n:J

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->o:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->p:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->q:I

    iput v1, p0, Ljp/co/evangelion/nervhome/ad;->r:I

    iput v1, p0, Ljp/co/evangelion/nervhome/ad;->s:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/ad;->t:Z

    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervhome/ad;->a(Ljp/co/evangelion/nervhome/ad;)V

    return-void
.end method


# virtual methods
.method a(Landroid/content/ContentValues;)V
    .registers 5

    const-string v0, "itemType"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/ad;->t:Z

    if-nez v0, :cond_51

    const-string v0, "container"

    iget-wide v1, p0, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    const-string v0, "screen"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->o:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "cellX"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->p:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "cellY"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->q:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanX"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->r:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v0, "spanY"

    iget v1, p0, Ljp/co/evangelion/nervhome/ad;->s:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    :cond_51
    return-void
.end method

.method a(Ljp/co/evangelion/nervhome/ad;)V
    .registers 4

    iget-wide v0, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/ad;->l:J

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->p:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->q:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->q:I

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->r:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->r:I

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->s:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->s:I

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v0, p1, Ljp/co/evangelion/nervhome/ad;->m:I

    iput v0, p0, Ljp/co/evangelion/nervhome/ad;->m:I

    iget-wide v0, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    iput-wide v0, p0, Ljp/co/evangelion/nervhome/ad;->n:J

    return-void
.end method
