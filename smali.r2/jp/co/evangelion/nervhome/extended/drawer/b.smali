.class public final Ljp/co/evangelion/nervhome/extended/drawer/b;
.super Landroid/widget/BaseAdapter;


# instance fields
.field private final a:Landroid/content/Context;

.field private b:[Ljp/co/evangelion/nervhome/e;

.field private c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljp/co/evangelion/nervhome/e;)V
    .registers 3

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->a:Landroid/content/Context;

    invoke-virtual {p0, p2}, Ljp/co/evangelion/nervhome/extended/drawer/b;->a([Ljp/co/evangelion/nervhome/e;)V

    return-void
.end method


# virtual methods
.method public final a([Ljp/co/evangelion/nervhome/e;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    array-length v0, v0

    iput v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->c:I

    :goto_b
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void

    :cond_f
    const/4 v0, 0x0

    iput v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->c:I

    goto :goto_b
.end method

.method public final getCount()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->c:I

    return v0
.end method

.method public final getItem(I)Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    if-eqz v0, :cond_d

    iget v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->c:I

    if-ge p1, v0, :cond_d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    aget-object v0, v0, p1

    :goto_c
    return-object v0

    :cond_d
    const/4 v0, 0x0

    goto :goto_c
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 10

    const/16 v1, 0x18

    if-nez p2, :cond_42

    new-instance p2, Ljp/co/evangelion/nervhome/extended/drawer/DrawerCell;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->a:Landroid/content/Context;

    invoke-direct {p2, v0}, Ljp/co/evangelion/nervhome/extended/drawer/DrawerCell;-><init>(Landroid/content/Context;)V

    const/high16 v0, 0x41500000    # 13.0f

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/16 v0, 0xdf

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setHeight(I)V

    const/4 v0, -0x1

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x2

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    :goto_24
    :try_start_24
    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/drawer/b;->b:[Ljp/co/evangelion/nervhome/e;

    aget-object v0, v0, p1

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x4

    const/16 v3, 0x18

    const/16 v4, 0x64

    const/16 v5, 0x78

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v1, 0x0

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {p2, v1, v0, v2, v3}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    :try_end_41
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_41} :catch_45

    :goto_41
    return-object p2

    :cond_42
    check-cast p2, Ljp/co/evangelion/nervhome/extended/drawer/DrawerCell;

    goto :goto_24

    :catch_45
    move-exception v0

    goto :goto_41
.end method
