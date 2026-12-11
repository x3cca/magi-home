.class public final Ljp/co/evangelion/nervhome/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/CharSequence;

.field public final b:Landroid/graphics/drawable/Drawable;

.field public final c:I

.field final synthetic d:Ljp/co/evangelion/nervhome/c;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervhome/c;Landroid/content/res/Resources;III)V
    .registers 7

    iput-object p1, p0, Ljp/co/evangelion/nervhome/d;->d:Ljp/co/evangelion/nervhome/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/d;->a:Ljava/lang/CharSequence;

    const/4 v0, -0x1

    if-eq p4, v0, :cond_17

    invoke-virtual {p2, p4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/d;->b:Landroid/graphics/drawable/Drawable;

    :goto_14
    iput p5, p0, Ljp/co/evangelion/nervhome/d;->c:I

    return-void

    :cond_17
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/d;->b:Landroid/graphics/drawable/Drawable;

    goto :goto_14
.end method
