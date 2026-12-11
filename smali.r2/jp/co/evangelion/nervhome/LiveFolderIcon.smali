.class public Ljp/co/evangelion/nervhome/LiveFolderIcon;
.super Ljp/co/evangelion/nervhome/FolderIcon;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/FolderIcon;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/FolderIcon;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/bu;)Ljp/co/evangelion/nervhome/LiveFolderIcon;
    .registers 6

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f030012

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/LiveFolderIcon;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iget-object v2, p2, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;

    if-nez v2, :cond_23

    const v2, 0x7f020042

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v1, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    const/4 v1, 0x1

    iput-boolean v1, p2, Ljp/co/evangelion/nervhome/bu;->g:Z

    :cond_23
    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method


# virtual methods
.method public final a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 7

    return-void
.end method

.method public final a(Ljava/lang/Object;)Z
    .registers 3

    const/4 v0, 0x0

    return v0
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c()V
    .registers 1

    return-void
.end method
