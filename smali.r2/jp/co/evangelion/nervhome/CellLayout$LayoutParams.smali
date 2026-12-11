.class public Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;
.super Landroid/view/ViewGroup$MarginLayoutParams;


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public d:I

.field public e:Z

.field f:I

.field g:I

.field h:Z

.field i:Z


# direct methods
.method public constructor <init>(IIII)V
    .registers 6

    const/4 v0, -0x1

    invoke-direct {p0, v0, v0}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(II)V

    iput p1, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iput p2, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iput p3, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iput p4, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x1

    invoke-direct {p0, p1, p2}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    return-void
.end method

.method public constructor <init>(Landroid/view/ViewGroup$LayoutParams;)V
    .registers 3

    const/4 v0, 0x1

    invoke-direct {p0, p1}, Landroid/view/ViewGroup$MarginLayoutParams;-><init>(Landroid/view/ViewGroup$LayoutParams;)V

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    return-void
.end method


# virtual methods
.method public final a(IIIIII)V
    .registers 12

    iget v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iget v1, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    iget v2, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v3, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    mul-int v4, v0, p1

    add-int/lit8 v0, v0, -0x1

    mul-int/2addr v0, p3

    add-int/2addr v0, v4

    iget v4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    sub-int/2addr v0, v4

    iget v4, p0, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    sub-int/2addr v0, v4

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->width:I

    mul-int v0, v1, p2

    add-int/lit8 v1, v1, -0x1

    mul-int/2addr v1, p4

    add-int/2addr v0, v1

    iget v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    sub-int/2addr v0, v1

    iget v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    sub-int/2addr v0, v1

    iput v0, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    add-int v0, p1, p3

    mul-int/2addr v0, v2

    add-int/2addr v0, p5

    iget v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    add-int/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->f:I

    add-int v0, p2, p4

    mul-int/2addr v0, v3

    add-int/2addr v0, p6

    iget v1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->topMargin:I

    add-int/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->g:I

    return-void
.end method
