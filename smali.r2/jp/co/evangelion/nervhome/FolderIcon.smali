.class public Ljp/co/evangelion/nervhome/FolderIcon;
.super Ljp/co/evangelion/nervhome/extended/ScreenItemView;

# interfaces
.implements Ljp/co/evangelion/nervhome/x;


# instance fields
.field private a:Ljp/co/evangelion/nervhome/ca;

.field private b:Ljp/co/evangelion/nervhome/Launcher;

.field private c:Landroid/graphics/drawable/Drawable;

.field private d:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method static a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/ca;)Ljp/co/evangelion/nervhome/FolderIcon;
    .registers 7

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f03000b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/FolderIcon;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020042

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    const v3, 0x7f020043

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-static {v2, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    iput-object v3, v0, Ljp/co/evangelion/nervhome/FolderIcon;->c:Landroid/graphics/drawable/Drawable;

    iput-object v1, v0, Ljp/co/evangelion/nervhome/FolderIcon;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, p2, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iput-object p2, v0, Ljp/co/evangelion/nervhome/FolderIcon;->a:Ljp/co/evangelion/nervhome/ca;

    iput-object p0, v0, Ljp/co/evangelion/nervhome/FolderIcon;->b:Ljp/co/evangelion/nervhome/Launcher;

    return-object v0
.end method


# virtual methods
.method public a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 14

    const/4 v4, 0x0

    move-object v1, p6

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/FolderIcon;->a:Ljp/co/evangelion/nervhome/ca;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ca;->a(Ljp/co/evangelion/nervhome/e;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/FolderIcon;->b:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/FolderIcon;->a:Ljp/co/evangelion/nervhome/ca;

    iget-wide v2, v2, Ljp/co/evangelion/nervhome/ad;->l:J

    move v5, v4

    move v6, v4

    invoke-static/range {v0 .. v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    return-void
.end method

.method public a(Ljava/lang/Object;)Z
    .registers 7

    const/4 v0, 0x1

    check-cast p1, Ljp/co/evangelion/nervhome/ad;

    iget v1, p1, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v1, :cond_9

    if-ne v1, v0, :cond_14

    :cond_9
    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    iget-object v3, p0, Ljp/co/evangelion/nervhome/FolderIcon;->a:Ljp/co/evangelion/nervhome/ca;

    iget-wide v3, v3, Ljp/co/evangelion/nervhome/ad;->l:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_14

    :goto_13
    return v0

    :cond_14
    const/4 v0, 0x0

    goto :goto_13
.end method

.method public b()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/FolderIcon;->d:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/FolderIcon;->c:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
