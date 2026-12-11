.class public Ljp/co/evangelion/nervhome/extended/ScreenItemView;
.super Landroid/view/View;


# static fields
.field private static final a:I


# instance fields
.field private b:Landroid/graphics/Paint;

.field private c:Ljava/lang/String;

.field private d:I

.field private e:Landroid/graphics/drawable/Drawable;

.field private f:Landroid/graphics/Rect;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/16 v0, 0xff

    const/16 v1, 0xad

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    sput v0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 6

    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    sget v1, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/graphics/Typeface;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method public final a(Landroid/graphics/drawable/Drawable;)V
    .registers 7

    if-eqz p1, :cond_13

    iput-object p1, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->e:Landroid/graphics/drawable/Drawable;

    new-instance v0, Landroid/graphics/Rect;

    const/16 v1, 0x2a

    const/16 v2, 0x2d

    const/16 v3, 0x8a

    const/16 v4, 0x8d

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->f:Landroid/graphics/Rect;

    :cond_13
    return-void
.end method

.method public final a(Ljava/lang/CharSequence;)V
    .registers 7

    if-eqz p1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->c:Ljava/lang/String;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->c:Ljava/lang/String;

    const/4 v2, 0x1

    const/high16 v3, 0x43000000    # 128.0f

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Paint;->breakText(Ljava/lang/String;ZF[F)I

    move-result v0

    iput v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->d:I

    :cond_16
    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 9

    invoke-super {p0, p1}, Landroid/view/View;->draw(Landroid/graphics/Canvas;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->c:Ljava/lang/String;

    const/4 v2, 0x0

    iget v3, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->d:I

    const/high16 v4, 0x41d00000    # 26.0f

    const/high16 v5, 0x42040000    # 33.0f

    iget-object v6, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->b:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->e:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->f:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->e:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method
