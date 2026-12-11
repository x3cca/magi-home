.class public Ljp/co/evangelion/nervhome/Workspace;
.super Lmobi/intuitit/android/widget/WidgetSpace;

# interfaces
.implements La/a/a/a/b;
.implements Ljp/co/evangelion/nervhome/ab;
.implements Ljp/co/evangelion/nervhome/l;
.implements Ljp/co/evangelion/nervhome/selector/b;
.implements Ljp/co/evangelion/nervhome/u;
.implements Ljp/co/evangelion/nervhome/v;
.implements Ljp/co/evangelion/nervhome/x;


# static fields
.field private static final H:D


# instance fields
.field private A:Z

.field private B:I

.field private C:Landroid/graphics/Paint;

.field private D:Z

.field private final E:I

.field private final F:I

.field private G:La/a/a/a/a;

.field private I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

.field private J:Z

.field private K:I

.field private L:Z

.field private M:Z

.field private N:I

.field final a:Landroid/graphics/Rect;

.field final b:Landroid/graphics/Rect;

.field c:I

.field d:Z

.field private i:I

.field private j:Z

.field private k:I

.field private l:Z

.field private m:Ljp/co/evangelion/nervhome/k;

.field private final n:Ljp/co/evangelion/nervhome/aa;

.field private o:Ljp/co/evangelion/nervhome/i;

.field private p:[I

.field private q:F

.field private r:F

.field private s:I

.field private t:Landroid/view/View$OnLongClickListener;

.field private u:Ljp/co/evangelion/nervhome/Launcher;

.field private v:Ljp/co/evangelion/nervhome/r;

.field private w:Z

.field private x:Ljp/co/evangelion/nervhome/i;

.field private final y:[I

.field private final z:[I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    const-wide/high16 v2, 0x3ff4000000000000L    # 1.25

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v0, v2

    sput-wide v0, Ljp/co/evangelion/nervhome/Workspace;->H:D

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/Workspace;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 9

    const/4 v4, 0x0

    const/4 v3, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {p0, p1, p2, p3}, Lmobi/intuitit/android/widget/WidgetSpace;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->j:Z

    const/4 v0, -0x1

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    iput-object v4, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->w:Z

    iput-object v4, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    new-array v0, v3, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->y:[I

    new-array v0, v3, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->z:[I

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->a:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->b:Landroid/graphics/Rect;

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->D:Z

    const/4 v0, 0x4

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->E:I

    const/16 v0, 0x190

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->F:I

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->M:Z

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Workspace;->d:Z

    const/4 v0, 0x3

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_47

    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    :cond_47
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v3

    move v1, v2

    :goto_4c
    const/4 v0, 0x7

    if-ge v1, v0, :cond_5f

    const v0, 0x7f03001d

    invoke-virtual {v3, v0, p0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->addView(Landroid/view/View;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4c

    :cond_5f
    new-instance v0, Ljp/co/evangelion/nervhome/aa;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/aa;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->n:Ljp/co/evangelion/nervhome/aa;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->n:Ljp/co/evangelion/nervhome/aa;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/aa;->a(Ljp/co/evangelion/nervhome/ab;)V

    new-instance v0, Ljp/co/evangelion/nervhome/k;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    new-instance v3, Ljp/co/evangelion/nervhome/y;

    invoke-direct {v3}, Ljp/co/evangelion/nervhome/y;-><init>()V

    invoke-direct {v0, v1, v3}, Ljp/co/evangelion/nervhome/k;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/k;->a(Ljp/co/evangelion/nervhome/l;)V

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->C:Landroid/graphics/Paint;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->C:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setDither(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->B:I

    new-instance v0, La/a/a/a/a;

    invoke-direct {v0, p0}, La/a/a/a/a;-><init>(La/a/a/a/b;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->G:La/a/a/a/a;

    return-void
.end method

.method private F()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    if-eqz v0, :cond_c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/i;->a()V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    :cond_c
    return-void
.end method

.method private G()Ljp/co/evangelion/nervhome/CellLayout;
    .registers 3

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    if-eqz v0, :cond_1c

    :goto_1b
    return-object v0

    :cond_1c
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    goto :goto_1b
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Workspace;I)I
    .registers 2

    iput p1, p0, Ljp/co/evangelion/nervhome/Workspace;->N:I

    return p1
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Workspace;)Ljp/co/evangelion/nervhome/selector/ScreenSelector;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    return-object v0
.end method

.method private a(IILjava/lang/Object;Ljp/co/evangelion/nervhome/CellLayout;Z)V
    .registers 15

    const/4 v3, 0x1

    check-cast p3, Ljp/co/evangelion/nervhome/ad;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v8

    iget v0, p3, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v0, :pswitch_data_9e

    new-instance v0, Ljava/lang/IllegalStateException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Unknown item type: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v2, p3, Ljp/co/evangelion/nervhome/ad;->m:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_23
    iget-wide v0, p3, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v4, -0x1

    cmp-long v0, v0, v4

    if-nez v0, :cond_9c

    new-instance v1, Ljp/co/evangelion/nervhome/e;

    check-cast p3, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v1, p3}, Ljp/co/evangelion/nervhome/e;-><init>(Ljp/co/evangelion/nervhome/e;)V

    :goto_32
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    move-object v0, v1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    invoke-virtual {v2, p4, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)Landroid/view/View;

    move-result-object v5

    move-object p3, v1

    :goto_3c
    if-eqz p5, :cond_9a

    const/4 v0, 0x0

    :goto_3f
    invoke-virtual {p4, v5, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->t:Landroid/view/View$OnLongClickListener;

    invoke-virtual {v5, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    iget-object v7, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v4, v3

    move-object v6, p4

    invoke-direct/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(IIIILandroid/view/View;Ljp/co/evangelion/nervhome/CellLayout;[I)[I

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    invoke-virtual {p4, v5, v0}, Ljp/co/evangelion/nervhome/CellLayout;->a(Landroid/view/View;[I)V

    invoke-virtual {v5}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    const-wide/16 v2, -0x64

    iget v5, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v6, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    move-object v1, p3

    move v4, v8

    invoke-static/range {v0 .. v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    return-void

    :pswitch_7a
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, p3

    check-cast v1, Ljp/co/evangelion/nervhome/ca;

    invoke-static {v2, v0, v1}, Ljp/co/evangelion/nervhome/FolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/ca;)Ljp/co/evangelion/nervhome/FolderIcon;

    move-result-object v5

    goto :goto_3c

    :pswitch_8a
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    move-object v1, p3

    check-cast v1, Ljp/co/evangelion/nervhome/bu;

    invoke-static {v2, v0, v1}, Ljp/co/evangelion/nervhome/LiveFolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/bu;)Ljp/co/evangelion/nervhome/LiveFolderIcon;

    move-result-object v5

    goto :goto_3c

    :cond_9a
    const/4 v0, -0x1

    goto :goto_3f

    :cond_9c
    move-object v1, p3

    goto :goto_32

    :pswitch_data_9e
    .packed-switch 0x0
        :pswitch_23
        :pswitch_23
        :pswitch_7a
        :pswitch_8a
    .end packed-switch
.end method

.method private a(IZ)V
    .registers 7

    const/4 v1, 0x0

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    if-nez v0, :cond_11

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_11
    iput p1, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    mul-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v2

    sub-int/2addr v0, v2

    if-nez p2, :cond_31

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v1, v3, :cond_31

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    mul-int/2addr v0, v1

    sub-int/2addr v0, v2

    :cond_31
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->D:Z

    if-nez v1, :cond_51

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    const/16 v3, 0x1c2

    invoke-virtual {v1, v2, v0, v3}, Ljp/co/evangelion/nervhome/k;->a(III)V

    :goto_3c
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v1

    iget v2, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(II)V

    return-void

    :cond_51
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v3, 0x190

    invoke-virtual {v1, v2, v0, v3}, Ljp/co/evangelion/nervhome/k;->a(III)V

    goto :goto_3c
.end method

.method private a(IIIILandroid/view/View;Ljp/co/evangelion/nervhome/CellLayout;[I)[I
    .registers 15

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    if-nez v0, :cond_b

    const/4 v0, 0x0

    invoke-virtual {p6, v0, p5}, Ljp/co/evangelion/nervhome/CellLayout;->a([ZLandroid/view/View;)Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    :cond_b
    iget-object v5, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    move-object v0, p6

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move-object v6, p7

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/CellLayout;->a(IIIILjp/co/evangelion/nervhome/i;[I)[I

    move-result-object v0

    return-object v0
.end method

.method private static b(II)F
    .registers 4

    const/4 v1, 0x0

    if-lez p1, :cond_f

    rem-int v0, p0, p1

    int-to-float v0, v0

    cmpg-float v1, v0, v1

    if-gez v1, :cond_c

    int-to-float v1, p1

    add-float/2addr v0, v1

    :cond_c
    int-to-float v1, p1

    div-float/2addr v0, v1

    :goto_e
    return v0

    :cond_f
    move v0, v1

    goto :goto_e
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/Workspace;)Z
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    return v0
.end method

.method static synthetic c(Ljp/co/evangelion/nervhome/Workspace;)I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    return v0
.end method

.method private c(II)Z
    .registers 16

    const/4 v12, 0x1

    const/4 v4, 0x0

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout;

    const/4 v2, 0x2

    new-array v6, v2, [I

    invoke-virtual {v1, p1, p2, v6}, Ljp/co/evangelion/nervhome/CellLayout;->a(II[I)V

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    move v5, v4

    :goto_17
    if-ge v5, v7, :cond_55

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_51

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v8, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v9, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v10, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    add-int/2addr v9, v10

    iget v10, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iget v11, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iget v2, v2, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    add-int/2addr v2, v11

    aget v11, v6, v4

    if-lt v11, v8, :cond_51

    aget v8, v6, v4

    if-ge v8, v9, :cond_51

    aget v8, v6, v12

    if-lt v8, v10, :cond_51

    aget v8, v6, v12

    if-ge v8, v2, :cond_51

    :try_start_43
    move-object v0, v3

    check-cast v0, Landroid/appwidget/AppWidgetHostView;

    move-object v2, v0

    invoke-virtual {v2}, Landroid/appwidget/AppWidgetHostView;->getAppWidgetId()I

    move-result v2

    invoke-virtual {p0, v2}, Lmobi/intuitit/android/widget/WidgetSpace;->g(I)Z
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_43 .. :try_end_4e} :catch_50

    move-result v1

    :goto_4f
    return v1

    :catch_50
    move-exception v2

    :cond_51
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_17

    :cond_55
    move v1, v4

    goto :goto_4f
.end method

.method static synthetic d(Ljp/co/evangelion/nervhome/Workspace;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a()Z

    move-result v0

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(I)V

    :goto_11
    return-void

    :cond_12
    new-instance v0, Ljp/co/evangelion/nervhome/cj;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/cj;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V

    const-wide/16 v1, 0x64

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_11
.end method

.method static synthetic e(Ljp/co/evangelion/nervhome/Workspace;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->M:Z

    return v0
.end method

.method private i(I)I
    .registers 4

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    rem-int v0, p1, v1

    if-gez v0, :cond_9

    add-int/2addr v0, v1

    :cond_9
    return v0
.end method

.method public static v()I
    .registers 1

    const/4 v0, 0x6

    return v0
.end method

.method public static w()I
    .registers 1

    const/4 v0, 0x4

    return v0
.end method


# virtual methods
.method public final A()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->M:Z

    return v0
.end method

.method public final B()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->M:Z

    return-void
.end method

.method public final a(Landroid/view/View;)I
    .registers 6

    if-eqz p1, :cond_17

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    const/4 v0, 0x0

    :goto_b
    if-ge v0, v2, :cond_17

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-ne v1, v3, :cond_14

    :goto_13
    return v0

    :cond_14
    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    :cond_17
    const/4 v0, -0x1

    goto :goto_13
.end method

.method final a([Z)Ljp/co/evangelion/nervhome/i;
    .registers 4

    const/4 v1, 0x0

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a([ZLandroid/view/View;)Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    :goto_11
    return-object v0

    :cond_12
    move-object v0, v1

    goto :goto_11
.end method

.method public final a()V
    .registers 3

    const/4 v1, 0x0

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->c:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->d:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    return-void
.end method

.method public final a(I)V
    .registers 6

    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-ne v0, v2, :cond_19

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    if-nez v0, :cond_1a

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    new-instance v0, Ljp/co/evangelion/nervhome/ce;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervhome/ce;-><init>(Ljp/co/evangelion/nervhome/Workspace;I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_19
    :goto_19
    return-void

    :cond_1a
    if-ne p1, v2, :cond_26

    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->N:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    goto :goto_19

    :cond_26
    if-ne p1, v3, :cond_32

    iput v3, p0, Ljp/co/evangelion/nervhome/Workspace;->N:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/lit8 v0, v0, 0x1

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    goto :goto_19

    :cond_32
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    goto :goto_19
.end method

.method public final a(La/a/a/a/d;)V
    .registers 2

    invoke-virtual {p1}, La/a/a/a/d;->a()V

    return-void
.end method

.method final a(Landroid/view/View;III)V
    .registers 13

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v4, v3

    move v5, p3

    move v6, p4

    move v7, v3

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    return-void
.end method

.method final a(Landroid/view/View;IIIIIZ)V
    .registers 11

    if-ltz p2, :cond_8

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lt p2, v0, :cond_9

    :cond_8
    :goto_8
    return-void

    :cond_9
    const/4 v0, 0x4

    if-ge p3, v0, :cond_8

    const/4 v0, 0x6

    if-ge p4, v0, :cond_8

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    invoke-virtual {p0, p2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    if-nez v1, :cond_36

    new-instance v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    invoke-direct {v1, p3, p4, p5, p6}, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;-><init>(IIII)V

    move-object v2, v1

    :goto_26
    if-eqz p7, :cond_40

    const/4 v1, 0x0

    :goto_29
    invoke-virtual {v0, p1, v1, v2}, Ljp/co/evangelion/nervhome/CellLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    instance-of v0, p1, Ljp/co/evangelion/nervhome/Folder;

    if-nez v0, :cond_8

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->t:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    goto :goto_8

    :cond_36
    iput p3, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iput p4, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    iput p5, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    iput p6, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    move-object v2, v1

    goto :goto_26

    :cond_40
    const/4 v1, -0x1

    goto :goto_29
.end method

.method final a(Landroid/view/View;IIIIZ)V
    .registers 15

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    move-object v0, p0

    move-object v1, p1

    move v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    return-void
.end method

.method public final a(Landroid/view/View;Z)V
    .registers 5

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    if-eqz p2, :cond_43

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    if-eqz v0, :cond_3b

    if-eq p1, p0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v0, v0, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v1

    check-cast v0, Ljp/co/evangelion/nervhome/ad;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/ad;)V

    :cond_2d
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v1, v1, Ljp/co/evangelion/nervhome/i;->f:I

    if-eq v1, v0, :cond_3f

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    :cond_3b
    :goto_3b
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    return-void

    :cond_3f
    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->d(I)V

    goto :goto_3b

    :cond_43
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    if-eqz v0, :cond_3b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v0, v0, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a(Landroid/view/View;)V

    goto :goto_3b
.end method

.method final a(Ljava/lang/String;)V
    .registers 19

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    const/4 v1, 0x0

    move v6, v1

    :goto_f
    if-ge v6, v9, :cond_e3

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v10

    invoke-virtual {v7}, Ljava/util/ArrayList;->clear()V

    const/4 v2, 0x0

    move v5, v2

    :goto_22
    if-ge v5, v10, :cond_c1

    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    instance-of v4, v2, Ljp/co/evangelion/nervhome/e;

    if-eqz v4, :cond_63

    check-cast v2, Ljp/co/evangelion/nervhome/e;

    iget-object v4, v2, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    const-string v12, "android.intent.action.MAIN"

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    if-eqz v11, :cond_5f

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v0, p1

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5f

    invoke-virtual {v8, v2}, Ljp/co/evangelion/nervhome/be;->b(Ljp/co/evangelion/nervhome/ad;)V

    move-object/from16 v0, p0

    iget-object v4, v0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v4, v2}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5f
    :goto_5f
    add-int/lit8 v2, v5, 0x1

    move v5, v2

    goto :goto_22

    :cond_63
    instance-of v3, v2, Ljp/co/evangelion/nervhome/ca;

    if-eqz v3, :cond_5f

    check-cast v2, Ljp/co/evangelion/nervhome/ca;

    iget-object v11, v2, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    new-instance v12, Ljava/util/ArrayList;

    const/4 v2, 0x1

    invoke-direct {v12, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v13

    const/4 v3, 0x0

    const/4 v2, 0x0

    move v4, v2

    :goto_78
    if-ge v4, v13, :cond_b2

    invoke-virtual {v11, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/co/evangelion/nervhome/e;

    iget-object v14, v2, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v14}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v15

    const-string v16, "android.intent.action.MAIN"

    invoke-virtual {v14}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v0, v16

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ea

    if-eqz v15, :cond_ea

    invoke-virtual {v15}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v0, p1

    invoke-virtual {v0, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_ea

    invoke-virtual {v12, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v0, p0

    iget-object v3, v0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v3, v2}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    const/4 v2, 0x1

    :goto_ad
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    move v3, v2

    goto :goto_78

    :cond_b2
    invoke-virtual {v11, v12}, Ljava/util/AbstractCollection;->removeAll(Ljava/util/Collection;)Z

    if-eqz v3, :cond_5f

    invoke-virtual/range {p0 .. p0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v2

    if-eqz v2, :cond_5f

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Folder;->a()V

    goto :goto_5f

    :cond_c1
    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v2, 0x0

    move v3, v2

    :goto_c7
    if-ge v3, v4, :cond_d6

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeViewInLayout(Landroid/view/View;)V

    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_c7

    :cond_d6
    if-lez v4, :cond_de

    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_de
    add-int/lit8 v1, v6, 0x1

    move v6, v1

    goto/16 :goto_f

    :cond_e3
    const/4 v1, 0x0

    move-object/from16 v0, p0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    return-void

    :cond_ea
    move v2, v3

    goto :goto_ad
.end method

.method final a(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {p0}, Lmobi/intuitit/android/widget/WidgetSpace;->D()V

    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/e;)V
    .registers 14

    const/4 v7, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v9

    move v8, v7

    :goto_6
    if-ge v8, v9, :cond_4d

    invoke-virtual {p0, v8}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    move v2, v7

    :goto_13
    if-ge v2, v3, :cond_45

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v5, v1, Ljp/co/evangelion/nervhome/e;

    if-eqz v5, :cond_49

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-wide v5, v1, Ljp/co/evangelion/nervhome/ad;->l:J

    iget-wide v10, p1, Ljp/co/evangelion/nervhome/ad;->l:J

    cmp-long v5, v5, v10

    if-nez v5, :cond_49

    invoke-virtual {v1, p1}, Ljp/co/evangelion/nervhome/e;->a(Ljp/co/evangelion/nervhome/ad;)V

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2, v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget v2, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v3, p1, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v4, p1, Ljp/co/evangelion/nervhome/ad;->q:I

    iget v5, p1, Ljp/co/evangelion/nervhome/ad;->r:I

    iget v6, p1, Ljp/co/evangelion/nervhome/ad;->s:I

    move-object v0, p0

    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    :cond_45
    add-int/lit8 v0, v8, 0x1

    move v8, v0

    goto :goto_6

    :cond_49
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_13

    :cond_4d
    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/e;Ljp/co/evangelion/nervhome/i;Z)V
    .registers 10

    iget v0, p2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Ljp/co/evangelion/nervhome/CellLayout;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iget v1, p2, Ljp/co/evangelion/nervhome/i;->b:I

    iget v2, p2, Ljp/co/evangelion/nervhome/i;->c:I

    invoke-virtual {v4, v1, v2, v0}, Ljp/co/evangelion/nervhome/CellLayout;->b(II[I)V

    const/4 v1, 0x0

    aget v1, v0, v1

    const/4 v2, 0x1

    aget v2, v0, v2

    move-object v0, p0

    move-object v3, p1

    move v5, p3

    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/nervhome/Workspace;->a(IILjava/lang/Object;Ljp/co/evangelion/nervhome/CellLayout;Z)V

    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/i;)V
    .registers 6

    iget-object v2, p1, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iput v0, v1, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/ad;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v3, v1, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/ad;Landroid/view/View;)V

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/CellLayout;->b(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->v:Ljp/co/evangelion/nervhome/r;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    const/4 v3, 0x0

    invoke-interface {v0, v2, p0, v1, v3}, Ljp/co/evangelion/nervhome/r;->a(Landroid/view/View;Ljp/co/evangelion/nervhome/v;Ljava/lang/Object;I)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/r;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Workspace;->v:Ljp/co/evangelion/nervhome/r;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(Ljp/co/evangelion/nervhome/selector/b;)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/v;IIIILjava/lang/Object;)V
    .registers 21

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->G()Ljp/co/evangelion/nervhome/CellLayout;

    move-result-object v4

    if-eq p1, p0, :cond_12

    sub-int v1, p2, p4

    sub-int v2, p3, p5

    const/4 v5, 0x0

    move-object v0, p0

    move-object/from16 v3, p6

    invoke-direct/range {v0 .. v5}, Ljp/co/evangelion/nervhome/Workspace;->a(IILjava/lang/Object;Ljp/co/evangelion/nervhome/CellLayout;Z)V

    :cond_11
    :goto_11
    return-void

    :cond_12
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    if-eqz v0, :cond_11

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v10, v0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->a()Z

    move-result v0

    if-eqz v0, :cond_8d

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    move v13, v0

    :goto_28
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v0, v0, Ljp/co/evangelion/nervhome/i;->f:I

    if-eq v13, v0, :cond_91

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v0, v0, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0, v10}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    invoke-virtual {v4, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v0, 0x1

    :goto_3f
    sub-int v6, p2, p4

    sub-int v7, p3, p5

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v8, v1, Ljp/co/evangelion/nervhome/i;->d:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v9, v1, Ljp/co/evangelion/nervhome/i;->e:I

    iget-object v12, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    move-object v5, p0

    move-object v11, v4

    invoke-direct/range {v5 .. v12}, Ljp/co/evangelion/nervhome/Workspace;->a(IIIILandroid/view/View;Ljp/co/evangelion/nervhome/CellLayout;[I)[I

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    invoke-virtual {v4, v10, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a(Landroid/view/View;[I)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    const/4 v2, 0x0

    aget v1, v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v2, v2, Ljp/co/evangelion/nervhome/i;->b:I

    if-ne v1, v2, :cond_70

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->p:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    iget v2, v2, Ljp/co/evangelion/nervhome/i;->c:I

    if-eq v1, v2, :cond_71

    :cond_70
    const/4 v0, 0x1

    :cond_71
    invoke-virtual {v10}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/ad;

    if-eqz v0, :cond_11

    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    const-wide/16 v2, -0x64

    iget v5, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->a:I

    iget v6, v4, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->b:I

    move v4, v13

    invoke-static/range {v0 .. v6}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIII)V

    goto :goto_11

    :cond_8d
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    move v13, v0

    goto :goto_28

    :cond_91
    move v0, v1

    goto :goto_3f
.end method

.method public final a(Z)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->e()V

    iput-boolean p1, p0, Ljp/co/evangelion/nervhome/Workspace;->D:Z

    return-void
.end method

.method public final a(Ljava/lang/Object;)Z
    .registers 9

    const/4 v2, 0x0

    const/4 v0, 0x1

    const/4 v3, 0x0

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    if-nez v1, :cond_9

    move v0, v3

    :goto_8
    return v0

    :cond_9
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->G()Ljp/co/evangelion/nervhome/CellLayout;

    move-result-object v5

    iget-object v6, p0, Ljp/co/evangelion/nervhome/Workspace;->o:Ljp/co/evangelion/nervhome/i;

    if-nez v6, :cond_2a

    move v4, v0

    :goto_12
    if-nez v6, :cond_2e

    :goto_14
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    if-nez v1, :cond_21

    if-nez v6, :cond_31

    move-object v1, v2

    :goto_1b
    invoke-virtual {v5, v2, v1}, Ljp/co/evangelion/nervhome/CellLayout;->a([ZLandroid/view/View;)Ljp/co/evangelion/nervhome/i;

    move-result-object v1

    iput-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    :cond_21
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->x:Ljp/co/evangelion/nervhome/i;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->z:[I

    invoke-virtual {v1, v2, v4, v0, v3}, Ljp/co/evangelion/nervhome/i;->a([IIIZ)Z

    move-result v0

    goto :goto_8

    :cond_2a
    iget v1, v6, Ljp/co/evangelion/nervhome/i;->d:I

    move v4, v1

    goto :goto_12

    :cond_2e
    iget v0, v6, Ljp/co/evangelion/nervhome/i;->e:I

    goto :goto_14

    :cond_31
    iget-object v1, v6, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    goto :goto_1b
.end method

.method public addFocusables(Ljava/util/ArrayList;II)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v0

    if-nez v0, :cond_28

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v0

    if-nez v0, :cond_41

    :try_start_e
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1, p1, p2}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;I)V

    const/16 v1, 0x11

    if-ne p2, v1, :cond_29

    if-lez v0, :cond_28

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;I)V

    :cond_28
    :goto_28
    return-void

    :cond_29
    const/16 v1, 0x42

    if-ne p2, v1, :cond_28

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_28

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->addFocusables(Ljava/util/ArrayList;I)V
    :try_end_3e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_3e} :catch_3f

    goto :goto_28

    :catch_3f
    move-exception v0

    goto :goto_28

    :cond_41
    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->addFocusables(Ljava/util/ArrayList;I)V

    goto :goto_28
.end method

.method public addView(Landroid/view/View;)V
    .registers 4

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A Workspace can only have CellLayout children."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void
.end method

.method public addView(Landroid/view/View;I)V
    .registers 5

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A Workspace can only have CellLayout children."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    return-void
.end method

.method public addView(Landroid/view/View;II)V
    .registers 6

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A Workspace can only have CellLayout children."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;II)V

    return-void
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 6

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A Workspace can only have CellLayout children."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-super {p0, p1, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    .registers 5

    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_c

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "A Workspace can only have CellLayout children."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public final b(Ljava/lang/Object;)Ljp/co/evangelion/nervhome/Folder;
    .registers 12

    const/4 v4, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v5, v4

    :goto_6
    if-ge v5, v6, :cond_3f

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    move v3, v4

    :goto_13
    if-ge v3, v7, :cond_3b

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v8, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    const/4 v9, 0x4

    if-ne v8, v9, :cond_37

    iget v1, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    const/4 v8, 0x6

    if-ne v1, v8, :cond_37

    instance-of v1, v2, Ljp/co/evangelion/nervhome/Folder;

    if-eqz v1, :cond_37

    move-object v1, v2

    check-cast v1, Ljp/co/evangelion/nervhome/Folder;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Folder;->d()Ljp/co/evangelion/nervhome/ac;

    move-result-object v2

    if-ne v2, p1, :cond_37

    :goto_36
    return-object v1

    :cond_37
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_13

    :cond_3b
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_6

    :cond_3f
    const/4 v1, 0x0

    goto :goto_36
.end method

.method public final b()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    return-void
.end method

.method final b(I)V
    .registers 6

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    sub-int v0, p1, v0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    div-int/lit8 v2, v1, 0x2

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v3

    if-ge v2, v3, :cond_1a

    if-lez v0, :cond_48

    sub-int/2addr v0, v1

    :cond_1a
    :goto_1a
    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/2addr v0, v1

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    mul-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->scrollTo(II)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    mul-int/2addr v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Launcher;->m()Ljp/co/evangelion/nervhome/DesktopIndicator;

    move-result-object v2

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(II)F

    move-result v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_48
    add-int/2addr v0, v1

    goto :goto_1a
.end method

.method final b(Ljava/lang/String;)V
    .registers 16

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v7

    const/4 v0, 0x0

    move v6, v0

    :goto_6
    if-ge v6, v7, :cond_109

    invoke-virtual {p0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    const/4 v1, 0x0

    move v5, v1

    :goto_14
    if-ge v5, v8, :cond_104

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v3, v1, Ljp/co/evangelion/nervhome/e;

    if-eqz v3, :cond_8f

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-object v3, v1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v3}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v4

    iget v9, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v9, :cond_33

    iget v9, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    const/4 v10, 0x1

    if-ne v9, v10, :cond_7c

    :cond_33
    const-string v9, "android.intent.action.MAIN"

    invoke-virtual {v3}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    if-eqz v4, :cond_7c

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7c

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v4}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v9, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v3, v4, v1, v9}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    if-eqz v3, :cond_7c

    iget-object v4, v1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    if-eq v3, v4, :cond_7c

    iget-object v4, v1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v3, v4}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x1

    iput-boolean v4, v1, Ljp/co/evangelion/nervhome/e;->g:Z

    instance-of v4, v2, Ljp/co/evangelion/nervhome/extended/ScreenItemView;

    if-eqz v4, :cond_80

    move-object v1, v2

    check-cast v1, Ljp/co/evangelion/nervhome/extended/ScreenItemView;

    invoke-virtual {v1, v3}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/drawable/Drawable;)V

    :cond_7c
    :goto_7c
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto :goto_14

    :cond_80
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_7c

    check-cast v2, Landroid/widget/TextView;

    const/4 v3, 0x0

    iget-object v1, v1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x0

    const/4 v9, 0x0

    invoke-virtual {v2, v3, v1, v4, v9}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    goto :goto_7c

    :cond_8f
    instance-of v2, v1, Ljp/co/evangelion/nervhome/ca;

    if-eqz v2, :cond_7c

    check-cast v1, Ljp/co/evangelion/nervhome/ca;

    iget-object v9, v1, Ljp/co/evangelion/nervhome/ca;->c:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v2, 0x0

    move v3, v2

    :goto_9d
    if-ge v3, v10, :cond_7c

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljp/co/evangelion/nervhome/e;

    iget-object v4, v2, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v4}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v11

    iget v12, v2, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v12, :cond_b4

    iget v12, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    const/4 v13, 0x1

    if-ne v12, v13, :cond_100

    :cond_b4
    const-string v12, "android.intent.action.MAIN"

    invoke-virtual {v4}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v12, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_100

    if-eqz v11, :cond_100

    invoke-virtual {v11}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_100

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v4

    iget-object v11, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v11}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v11

    iget-object v12, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v4, v11, v2, v12}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Ljp/co/evangelion/nervhome/e;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    const/4 v4, 0x0

    if-eqz v11, :cond_10a

    iget-object v12, v2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    if-eq v11, v12, :cond_10a

    iget-object v4, v2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v12, 0x0

    invoke-virtual {v4, v12}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-static {v11, v4}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    iput-object v4, v2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    const/4 v4, 0x1

    iput-boolean v4, v2, Ljp/co/evangelion/nervhome/e;->g:Z

    const/4 v2, 0x1

    :goto_f5
    if-eqz v2, :cond_100

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v2

    if-eqz v2, :cond_100

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Folder;->a()V

    :cond_100
    add-int/lit8 v2, v3, 0x1

    move v3, v2

    goto :goto_9d

    :cond_104
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto/16 :goto_6

    :cond_109
    return-void

    :cond_10a
    move v2, v4

    goto :goto_f5
.end method

.method public final b(Z)V
    .registers 5

    new-instance v0, Ljp/co/evangelion/nervhome/ci;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervhome/ci;-><init>(Ljp/co/evangelion/nervhome/Workspace;Z)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final b(La/a/a/a/d;)Z
    .registers 6

    invoke-virtual {p1}, La/a/a/a/d;->b()F

    move-result v0

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    sget-wide v2, Ljp/co/evangelion/nervhome/Workspace;->H:D

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    long-to-int v0, v0

    if-gez v0, :cond_28

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Launcher;->f()Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->i()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    const/4 v0, 0x1

    :goto_27
    return v0

    :cond_28
    const/4 v0, 0x0

    goto :goto_27
.end method

.method public final c(Ljava/lang/Object;)Landroid/view/View;
    .registers 10

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v4, v3

    :goto_6
    if-ge v4, v5, :cond_29

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v2, v3

    :goto_13
    if-ge v2, v6, :cond_25

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v7

    if-ne v7, p1, :cond_21

    move-object v0, v1

    :goto_20
    return-object v0

    :cond_21
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_13

    :cond_25
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_6

    :cond_29
    const/4 v0, 0x0

    goto :goto_20
.end method

.method public final c()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    return-void
.end method

.method final c(I)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    return-void
.end method

.method final c(Ljava/lang/String;)V
    .registers 14

    const/4 v3, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    move v4, v3

    :goto_6
    if-ge v4, v5, :cond_5c

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    move v2, v3

    :goto_13
    if-ge v2, v6, :cond_58

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v7}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v8, v1, Ljp/co/evangelion/nervhome/e;

    if-eqz v8, :cond_54

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-object v8, v1, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v8}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v9

    iget v10, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v10, :cond_32

    iget v10, v1, Ljp/co/evangelion/nervhome/ad;->m:I

    const/4 v11, 0x1

    if-ne v10, v11, :cond_54

    :cond_32
    const-string v10, "android.intent.action.MAIN"

    invoke-virtual {v8}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    if-eqz v9, :cond_54

    invoke-virtual {v9}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_54

    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v7

    invoke-virtual {v7, v1}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/ad;)V

    :cond_54
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_13

    :cond_58
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_6

    :cond_5c
    return-void
.end method

.method public final c(Z)V
    .registers 8

    const/4 v1, 0x0

    if-eqz p1, :cond_1d

    move v0, v1

    :goto_4
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    move v2, v1

    :goto_9
    if-ge v2, v3, :cond_1f

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_1a

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    if-eq v5, v0, :cond_1a

    invoke-virtual {v4, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_1d
    const/4 v0, 0x4

    goto :goto_4

    :cond_1f
    if-nez p1, :cond_22

    const/4 v1, 0x1

    :cond_22
    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    return-void
.end method

.method public computeScroll()V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->d()Z

    move-result v0

    if-eqz v0, :cond_3f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->b()I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/k;->c()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->scrollTo(II)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->m()Ljp/co/evangelion/nervhome/DesktopIndicator;

    move-result-object v0

    if-eqz v0, :cond_3b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->b()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    mul-int/2addr v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Launcher;->m()Ljp/co/evangelion/nervhome/DesktopIndicator;

    move-result-object v2

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(II)F

    move-result v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(F)V

    :cond_3b
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_3e
    :goto_3e
    return-void

    :cond_3f
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    if-nez v0, :cond_3e

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    goto :goto_3e
.end method

.method public final d()V
    .registers 4

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IF)V

    new-instance v0, Ljp/co/evangelion/nervhome/cf;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/cf;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method public final d(I)V
    .registers 5

    new-instance v0, Ljp/co/evangelion/nervhome/ck;

    invoke-direct {v0, p0, p1}, Ljp/co/evangelion/nervhome/ck;-><init>(Ljp/co/evangelion/nervhome/Workspace;I)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public dispatchUnhandledMove(Landroid/view/View;I)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v2, 0x0

    const/16 v1, 0x11

    if-ne p2, v1, :cond_e

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v1, v2}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    :goto_d
    return v0

    :cond_e
    const/16 v1, 0x42

    if-ne p2, v1, :cond_1a

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1, v2}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    goto :goto_d

    :cond_1a
    invoke-super {p0, p1, p2}, Landroid/view/ViewGroup;->dispatchUnhandledMove(Landroid/view/View;I)Z

    move-result v0

    goto :goto_d
.end method

.method public final e()V
    .registers 4

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    if-nez v0, :cond_5

    :goto_4
    return-void

    :cond_5
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Workspace;->F()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IF)V

    new-instance v0, Ljp/co/evangelion/nervhome/cg;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/cg;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_4
.end method

.method public final e(I)V
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->c:I

    return-void
.end method

.method public final f()Z
    .registers 4

    const/4 v0, 0x0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/k;->a()Z

    move-result v1

    if-nez v1, :cond_a

    :cond_9
    :goto_9
    return v0

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-eqz v1, :cond_9

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v2

    rem-int/2addr v1, v2

    if-eqz v1, :cond_9

    const/4 v0, 0x1

    goto :goto_9
.end method

.method public final g()Z
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-nez v0, :cond_18

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->a()Z

    move-result v0

    if-eqz v0, :cond_18

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    if-nez v0, :cond_18

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->f()Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    :goto_17
    return v0

    :cond_18
    const/4 v0, 0x0

    goto :goto_17
.end method

.method public final h()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    return-void
.end method

.method final i()Ljp/co/evangelion/nervhome/Folder;
    .registers 9

    const/4 v3, 0x0

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_f

    move-object v0, v3

    :goto_e
    return-object v0

    :cond_f
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    const/4 v1, 0x0

    move v4, v1

    :goto_15
    if-ge v4, v5, :cond_37

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v6, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    const/4 v7, 0x4

    if-ne v6, v7, :cond_33

    iget v1, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    const/4 v6, 0x6

    if-ne v1, v6, :cond_33

    instance-of v1, v2, Ljp/co/evangelion/nervhome/Folder;

    if-eqz v1, :cond_33

    move-object v0, v2

    check-cast v0, Ljp/co/evangelion/nervhome/Folder;

    goto :goto_e

    :cond_33
    add-int/lit8 v1, v4, 0x1

    move v4, v1

    goto :goto_15

    :cond_37
    move-object v0, v3

    goto :goto_e
.end method

.method final j()Ljava/util/ArrayList;
    .registers 12

    const/4 v4, 0x0

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7, v6}, Ljava/util/ArrayList;-><init>(I)V

    move v5, v4

    :goto_b
    if-ge v5, v6, :cond_40

    invoke-virtual {p0, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v8

    move v3, v4

    :goto_18
    if-ge v3, v8, :cond_38

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;

    iget v9, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->c:I

    const/4 v10, 0x4

    if-ne v9, v10, :cond_3c

    iget v1, v1, Ljp/co/evangelion/nervhome/CellLayout$LayoutParams;->d:I

    const/4 v9, 0x6

    if-ne v1, v9, :cond_3c

    instance-of v1, v2, Ljp/co/evangelion/nervhome/Folder;

    if-eqz v1, :cond_3c

    move-object v0, v2

    check-cast v0, Ljp/co/evangelion/nervhome/Folder;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_38
    add-int/lit8 v0, v5, 0x1

    move v5, v0

    goto :goto_b

    :cond_3c
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    goto :goto_18

    :cond_40
    return-object v7
.end method

.method final k()Z
    .registers 3

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    if-ne v0, v1, :cond_a

    const/4 v0, 0x1

    :goto_9
    return v0

    :cond_a
    const/4 v0, 0x0

    goto :goto_9
.end method

.method public final l()I
    .registers 2

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    return v0
.end method

.method final m()Ljp/co/evangelion/nervhome/i;
    .registers 7

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->a()I

    move-result v3

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->b()I

    move-result v4

    filled-new-array {v3, v4}, [I

    move-result-object v1

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[Z

    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->d()Ljp/co/evangelion/nervhome/be;

    move-result-object v5

    invoke-virtual {v5, v1, v2}, Ljp/co/evangelion/nervhome/be;->a([[ZI)V

    invoke-virtual {v0, v1, v3, v4}, Ljp/co/evangelion/nervhome/CellLayout;->a([[ZII)Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    :goto_2b
    return-object v0

    :cond_2c
    const/4 v0, 0x0

    goto :goto_2b
.end method

.method public final n()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->A:Z

    return-void
.end method

.method public final o()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->A:Z

    return-void
.end method

.method public onInterceptTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 12

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    if-eqz v0, :cond_9

    :cond_8
    :goto_8
    return v2

    :cond_9
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->p()Z

    move-result v0

    if-nez v0, :cond_13

    move v2, v1

    goto :goto_8

    :cond_13
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->G:La/a/a/a/a;

    invoke-virtual {v0, p1}, La/a/a/a/a;->a(Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_20

    move v2, v1

    goto :goto_8

    :cond_20
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->A:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-ne v0, v8, :cond_36

    iget v3, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-nez v3, :cond_8

    :cond_36
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    packed-switch v0, :pswitch_data_102

    :cond_41
    :goto_41
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-nez v0, :cond_8

    move v2, v1

    goto :goto_8

    :pswitch_47
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    sub-float v0, v3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-int v5, v0

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    sub-float v0, v4, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    float-to-int v6, v0

    iget v7, p0, Ljp/co/evangelion/nervhome/Workspace;->B:I

    if-le v5, v7, :cond_7d

    move v3, v2

    :goto_5e
    if-le v6, v7, :cond_7f

    move v0, v2

    :goto_61
    if-nez v3, :cond_65

    if-eqz v0, :cond_41

    :cond_65
    if-le v5, v6, :cond_81

    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    :cond_69
    :goto_69
    iget-boolean v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    if-eqz v0, :cond_41

    iput-boolean v1, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->cancelLongPress()V

    goto :goto_41

    :cond_7d
    move v3, v1

    goto :goto_5e

    :cond_7f
    move v0, v1

    goto :goto_61

    :cond_81
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v0

    if-nez v0, :cond_69

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    float-to-int v0, v0

    iget v3, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    float-to-int v3, v3

    invoke-direct {p0, v0, v3}, Ljp/co/evangelion/nervhome/Workspace;->c(II)Z

    move-result v0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->w:Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->w:Z

    if-nez v0, :cond_69

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    sub-float v0, v4, v0

    const/4 v3, 0x0

    cmpl-float v0, v0, v3

    if-lez v0, :cond_b2

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    sub-float v0, v4, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-int/lit8 v3, v7, 0x2

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_69

    iput v8, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    goto :goto_69

    :cond_b2
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    sub-float v0, v4, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    mul-int/lit8 v3, v7, 0x2

    int-to-float v3, v3

    cmpl-float v0, v0, v3

    if-lez v0, :cond_69

    iput v9, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    goto :goto_69

    :pswitch_c4
    iput v3, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    iput v4, p0, Ljp/co/evangelion/nervhome/Workspace;->r:F

    iput-boolean v2, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->a()Z

    move-result v0

    if-eqz v0, :cond_d7

    move v0, v1

    :goto_d3
    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    goto/16 :goto_41

    :cond_d7
    move v0, v2

    goto :goto_d3

    :pswitch_d9
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-eq v0, v2, :cond_fc

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-eq v0, v8, :cond_fc

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-eq v0, v9, :cond_fc

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    if-eqz v0, :cond_fc

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->d()Z

    move-result v0

    if-nez v0, :cond_fc

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->y:[I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_fc
    iput v1, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    iput-boolean v1, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    goto/16 :goto_41

    :pswitch_data_102
    .packed-switch 0x0
        :pswitch_c4
        :pswitch_d9
        :pswitch_47
        :pswitch_d9
    .end packed-switch
.end method

.method protected onLayout(ZIIII)V
    .registers 18

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    div-int/lit8 v4, v3, 0x2

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    if-nez v5, :cond_4a

    const/4 v0, 0x0

    :goto_d
    mul-int v6, v0, v5

    rem-int/2addr v0, v3

    if-gez v0, :cond_13

    add-int/2addr v0, v3

    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    const/4 v1, 0x0

    move v2, v1

    :goto_1d
    if-ge v2, v3, :cond_52

    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v1

    const/16 v10, 0x8

    if-eq v1, v10, :cond_46

    sub-int v1, v2, v0

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-ge v4, v10, :cond_36

    if-gez v1, :cond_50

    add-int/2addr v1, v3

    :cond_36
    :goto_36
    mul-int/2addr v1, v5

    add-int/2addr v1, v6

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredWidth()I

    move-result v10

    add-int/2addr v10, v1

    invoke-virtual {v9}, Landroid/view/View;->getMeasuredHeight()I

    move-result v11

    add-int/2addr v11, v7

    sub-int/2addr v11, v8

    invoke-virtual {v9, v1, v7, v10, v11}, Landroid/view/View;->layout(IIII)V

    :cond_46
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1d

    :cond_4a
    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    div-int/2addr v0, v5

    goto :goto_d

    :cond_50
    sub-int/2addr v1, v3

    goto :goto_36

    :cond_52
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    if-nez v0, :cond_6d

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->d:Z

    if-eqz v0, :cond_6d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a()Z

    move-result v0

    if-eqz v0, :cond_6a

    new-instance v0, Ljp/co/evangelion/nervhome/cd;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/cd;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_6a
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->d:Z

    :cond_6d
    return-void
.end method

.method protected onMeasure(II)V
    .registers 9

    const/high16 v5, 0x40000000    # 2.0f

    const/4 v1, 0x0

    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v2

    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-eq v0, v5, :cond_18

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Workspace can only be used in EXACTLY mode."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    if-eq v0, v5, :cond_26

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Workspace can only be used in EXACTLY mode."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_26
    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v3

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v4

    add-int/2addr v3, v4

    sub-int/2addr v0, v3

    invoke-static {v0, v5}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    move v0, v1

    :goto_3d
    if-ge v0, v4, :cond_49

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v5, p1, v3}, Landroid/view/View;->measure(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3d

    :cond_49
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->j:Z

    if-eqz v0, :cond_5e

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    mul-int v3, v0, v2

    invoke-virtual {p0, v3, v1}, Landroid/view/View;->scrollTo(II)V

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    mul-int/2addr v0, v2

    invoke-virtual {v3, v1, v0, v1}, Ljp/co/evangelion/nervhome/k;->a(III)V

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Workspace;->j:Z

    :cond_5e
    return-void
.end method

.method protected onRequestFocusInDescendants(ILandroid/graphics/Rect;)Z
    .registers 5

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v0

    if-nez v0, :cond_38

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_38

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v0

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1, p2}, Landroid/view/ViewGroup;->requestFocus(ILandroid/graphics/Rect;)Z

    move-result v0

    :goto_18
    return v0

    :cond_19
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->l:Z

    if-nez v0, :cond_3a

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->k:I

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v0

    :goto_23
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-le v0, v1, :cond_31

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :cond_31
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Landroid/view/View;->requestFocus(ILandroid/graphics/Rect;)Z

    :cond_38
    const/4 v0, 0x0

    goto :goto_18

    :cond_3a
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    goto :goto_23
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 3

    :try_start_0
    check-cast p1, Ljp/co/evangelion/nervhome/Workspace$SavedState;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    iget v0, p1, Ljp/co/evangelion/nervhome/Workspace$SavedState;->a:I

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    invoke-static {v0}, Ljp/co/evangelion/nervhome/Launcher;->a(I)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    :goto_14
    return-void

    :catch_15
    move-exception v0

    const/4 v0, 0x0

    invoke-super {p0, v0}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    goto :goto_14
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    new-instance v0, Ljp/co/evangelion/nervhome/Workspace$SavedState;

    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v1

    invoke-direct {v0, v1}, Ljp/co/evangelion/nervhome/Workspace$SavedState;-><init>(Landroid/os/Parcelable;)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    iput v1, v0, Ljp/co/evangelion/nervhome/Workspace$SavedState;->a:I

    return-object v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    const/4 v2, 0x0

    const/4 v3, 0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->L:Z

    if-eqz v0, :cond_7

    :cond_6
    :goto_6
    return v3

    :cond_7
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->p()Z

    move-result v0

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->A:Z

    if-nez v0, :cond_1f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->l()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->D:Z

    if-eqz v0, :cond_29

    :cond_1f
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->D:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    goto :goto_6

    :cond_29
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->n:Ljp/co/evangelion/nervhome/aa;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/aa;->a(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    packed-switch v0, :pswitch_data_8e

    goto :goto_6

    :pswitch_3a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->a()Z

    move-result v0

    if-nez v0, :cond_47

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->m:Ljp/co/evangelion/nervhome/k;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/k;->e()V

    :cond_47
    iput v1, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    goto :goto_6

    :pswitch_4a
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    if-ne v0, v3, :cond_6

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Workspace;->J:Z

    if-nez v0, :cond_58

    invoke-virtual {p0, v2}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_58
    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    sub-float/2addr v0, v1

    float-to-int v0, v0

    iput v1, p0, Ljp/co/evangelion/nervhome/Workspace;->q:F

    invoke-virtual {p0, v0, v2}, Landroid/view/View;->scrollBy(II)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Workspace;->I:Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    int-to-float v0, v0

    invoke-virtual {v1, v2, v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(IF)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollX()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    mul-int/2addr v1, v2

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Launcher;->m()Ljp/co/evangelion/nervhome/DesktopIndicator;

    move-result-object v2

    invoke-static {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(II)F

    move-result v0

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a(F)V

    goto :goto_6

    :pswitch_86
    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    goto/16 :goto_6

    :pswitch_8a
    iput v2, p0, Ljp/co/evangelion/nervhome/Workspace;->s:I

    goto/16 :goto_6

    :pswitch_data_8e
    .packed-switch 0x0
        :pswitch_3a
        :pswitch_86
        :pswitch_4a
        :pswitch_8a
    .end packed-switch
.end method

.method public final p()Z
    .registers 2

    iget-boolean v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    return v0
.end method

.method public final q()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    return-void
.end method

.method final r()V
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    new-instance v0, Ljp/co/evangelion/nervhome/ch;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/ch;-><init>(Ljp/co/evangelion/nervhome/Workspace;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method final s()V
    .registers 3

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervhome/Workspace;->i(I)I

    move-result v1

    sub-int/2addr v0, v1

    iget v1, p0, Ljp/co/evangelion/nervhome/Workspace;->K:I

    add-int/2addr v0, v1

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(IZ)V

    iget v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method public setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V
    .registers 5

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Workspace;->t:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    const/4 v0, 0x0

    :goto_7
    if-ge v0, v1, :cond_13

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_13
    return-void
.end method

.method public final t()Ljava/lang/Object;
    .registers 1

    return-object p0
.end method

.method public final u()V
    .registers 2

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lmobi/intuitit/android/widget/WidgetSpace;->e:Z

    return-void
.end method

.method public final x()V
    .registers 1

    invoke-virtual {p0}, Lmobi/intuitit/android/widget/WidgetSpace;->C()Z

    return-void
.end method

.method public final y()V
    .registers 2

    const/4 v0, 0x3

    iput v0, p0, Ljp/co/evangelion/nervhome/Workspace;->i:I

    return-void
.end method

.method public final z()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Workspace;->u:Ljp/co/evangelion/nervhome/Launcher;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Launcher;->j()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    :cond_c
    return-void
.end method
