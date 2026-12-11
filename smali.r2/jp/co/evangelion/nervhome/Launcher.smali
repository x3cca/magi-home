.class public final Ljp/co/evangelion/nervhome/Launcher;
.super Landroid/app/Activity;

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/view/View$OnLongClickListener;
.implements Ljp/co/evangelion/nervhome/b;
.implements Ljp/co/evangelion/nervhome/selector/a;


# static fields
.field private static U:Ljava/util/Locale;

.field private static final X:I

.field private static final a:Ljp/co/evangelion/nervhome/be;

.field private static final b:Ljava/lang/Object;

.field private static c:I


# instance fields
.field private A:Z

.field private B:Landroid/os/Bundle;

.field private C:Ljp/co/evangelion/nervhome/an;

.field private D:Ljp/co/evangelion/nervhome/ActionButton;

.field private E:Ljp/co/evangelion/nervhome/ActionButton;

.field private F:Ljp/co/evangelion/nervhome/ActionButton;

.field private G:Ljp/co/evangelion/nervhome/ActionButton;

.field private H:Landroid/view/View;

.field private I:Ljp/co/evangelion/nervhome/DeleteZone;

.field private J:Z

.field private final K:Z

.field private L:Z

.field private M:Ljp/co/evangelion/nervhome/DesktopIndicator;

.field private final N:Z

.field private O:Landroid/graphics/Typeface;

.field private P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

.field private Q:Z

.field private R:Z

.field private S:Z

.field private T:Z

.field private V:Ljp/co/evangelion/nervhome/extended/a;

.field private W:Landroid/view/View;

.field private Y:Z

.field private Z:Ljava/util/List;

.field private final d:Landroid/content/BroadcastReceiver;

.field private final e:Landroid/content/BroadcastReceiver;

.field private final f:Landroid/content/BroadcastReceiver;

.field private final g:Landroid/database/ContentObserver;

.field private final h:Landroid/database/ContentObserver;

.field private i:Landroid/view/LayoutInflater;

.field private j:Ljp/co/evangelion/nervhome/DragLayer;

.field private k:Ljp/co/evangelion/nervhome/Workspace;

.field private l:Landroid/appwidget/AppWidgetManager;

.field private m:Ljp/co/evangelion/nervhome/ba;

.field private n:Ljp/co/evangelion/nervhome/i;

.field private o:Ljp/co/evangelion/nervhome/i;

.field private final p:[I

.field private q:Ljp/co/evangelion/nervhome/ac;

.field private r:Ljp/co/evangelion/nervhome/ActionButton;

.field private s:Ljp/co/evangelion/nervhome/w;

.field private t:Z

.field private u:Landroid/os/Bundle;

.field private v:Landroid/text/SpannableStringBuilder;

.field private w:Z

.field private x:Z

.field private y:Z

.field private z:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v1, 0x0

    new-instance v0, Ljp/co/evangelion/nervhome/be;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/be;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljp/co/evangelion/nervhome/Launcher;->b:Ljava/lang/Object;

    const/4 v0, 0x3

    sput v0, Ljp/co/evangelion/nervhome/Launcher;->c:I

    const/4 v0, 0x0

    sput-object v0, Ljp/co/evangelion/nervhome/Launcher;->U:Ljava/util/Locale;

    const/16 v0, 0x7f

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    sput v0, Ljp/co/evangelion/nervhome/Launcher;->X:I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    new-instance v0, Ljp/co/evangelion/nervhome/ai;

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/ai;-><init>(Ljp/co/evangelion/nervhome/Launcher;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->d:Landroid/content/BroadcastReceiver;

    new-instance v0, Ljp/co/evangelion/nervhome/aj;

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/aj;-><init>(Ljp/co/evangelion/nervhome/Launcher;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->e:Landroid/content/BroadcastReceiver;

    new-instance v0, Ljp/co/evangelion/nervhome/av;

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/av;-><init>(Ljp/co/evangelion/nervhome/Launcher;B)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->f:Landroid/content/BroadcastReceiver;

    new-instance v0, Ljp/co/evangelion/nervhome/ao;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/ao;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->g:Landroid/database/ContentObserver;

    new-instance v0, Ljp/co/evangelion/nervhome/ah;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/ah;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->h:Landroid/database/ContentObserver;

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->p:[I

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    iput-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->K:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->N:Z

    iput-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->R:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->T:Z

    iput-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    return-void
.end method

.method private A()V
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-nez v0, :cond_2d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    if-eqz v0, :cond_2d

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->a(Z)V

    :cond_12
    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->o()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/w;->a()V

    :cond_2d
    return-void
.end method

.method private B()V
    .registers 4

    const/4 v2, 0x1

    const v1, 0x7f09001c

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v0, :cond_79

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    if-eqz v0, :cond_79

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    :cond_1a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Landroid/view/View;->setNextFocusLeftId(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->f()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->f()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/w;->b()V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->k()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    :cond_79
    return-void
.end method

.method private C()Z
    .registers 2

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_3} :catch_5

    :goto_3
    const/4 v0, 0x0

    return v0

    :catch_5
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_3
.end method

.method static a()I
    .registers 2

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget v0, Ljp/co/evangelion/nervhome/Launcher;->c:I

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    return v0

    :catchall_7
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private a(Ljp/co/evangelion/nervhome/e;)Landroid/view/View;
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0, p1}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/Workspace;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/ac;)Ljp/co/evangelion/nervhome/ac;
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    return-object p1
.end method

.method private static a(Landroid/content/Context;Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;)Ljp/co/evangelion/nervhome/bu;
    .registers 15

    const/4 v8, 0x0

    const/4 v4, 0x0

    const-string v1, "android.intent.extra.livefolder.BASE_INTENT"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    const-string v2, "android.intent.extra.livefolder.NAME"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v2, "android.intent.extra.livefolder.ICON"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    if-eqz v3, :cond_95

    instance-of v2, v3, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v2, :cond_95

    :try_start_1c
    move-object v0, v3

    check-cast v0, Landroid/content/Intent$ShortcutIconResource;

    move-object v2, v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_20} :catch_77

    :try_start_20
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v6

    iget-object v7, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v6, v7}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v6

    iget-object v7, v2, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-virtual {v6, v7, v9, v10}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_35} :catch_91

    move-result-object v4

    move-object v11, v2

    move-object v2, v4

    move-object v4, v11

    :goto_39
    if-nez v2, :cond_93

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f020042

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    move-object v3, v2

    :goto_47
    new-instance v2, Ljp/co/evangelion/nervhome/bu;

    invoke-direct {v2}, Ljp/co/evangelion/nervhome/bu;-><init>()V

    iput-object v3, v2, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;

    iput-boolean v8, v2, Ljp/co/evangelion/nervhome/bu;->g:Z

    iput-object v5, v2, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iput-object v4, v2, Ljp/co/evangelion/nervhome/bu;->h:Landroid/content/Intent$ShortcutIconResource;

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v2, Ljp/co/evangelion/nervhome/bu;->d:Landroid/net/Uri;

    iput-object v1, v2, Ljp/co/evangelion/nervhome/bu;->c:Landroid/content/Intent;

    const-string v1, "android.intent.extra.livefolder.DISPLAY_MODE"

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, v2, Ljp/co/evangelion/nervhome/bu;->e:I

    const-wide/16 v3, -0x64

    iget v5, p2, Ljp/co/evangelion/nervhome/i;->f:I

    iget v6, p2, Ljp/co/evangelion/nervhome/i;->b:I

    iget v7, p2, Ljp/co/evangelion/nervhome/i;->c:I

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ac;)V

    return-object v2

    :catch_77
    move-exception v2

    move-object v2, v4

    :goto_79
    const-string v6, "MAGI"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "Could not load live folder icon: "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v11, v2

    move-object v2, v4

    move-object v4, v11

    goto :goto_39

    :catch_91
    move-exception v6

    goto :goto_79

    :cond_93
    move-object v3, v2

    goto :goto_47

    :cond_95
    move-object v2, v4

    goto :goto_39
.end method

.method private static a(Landroid/content/Context;Landroid/content/Intent;)Ljp/co/evangelion/nervhome/e;
    .registers 8

    const/4 v0, 0x0

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    const/4 v1, 0x0

    :try_start_a
    invoke-virtual {v3, v2, v1}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;
    :try_end_d
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_a .. :try_end_d} :catch_31

    move-result-object v1

    :goto_e
    if-eqz v1, :cond_30

    new-instance v0, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/e;-><init>()V

    invoke-virtual {v1, v3}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    iput-object v4, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    iget-object v4, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    if-nez v4, :cond_23

    iget-object v4, v1, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    iput-object v4, v0, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    :cond_23
    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/e;->a(Landroid/content/ComponentName;)V

    const-wide/16 v4, -0x1

    iput-wide v4, v0, Ljp/co/evangelion/nervhome/ad;->n:J

    invoke-static {v3, p0, v1}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/pm/PackageManager;Landroid/content/Context;Landroid/content/pm/ActivityInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    :cond_30
    return-object v0

    :catch_31
    move-exception v1

    const-string v4, "MAGI"

    const-string v5, "Couldn\'t find ActivityInfo for selected application"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v1, v0

    goto :goto_e
.end method

.method static a(Landroid/content/Context;Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)Ljp/co/evangelion/nervhome/e;
    .registers 12

    invoke-static {p0, p1}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Context;Landroid/content/Intent;)Ljp/co/evangelion/nervhome/e;

    move-result-object v1

    const-wide/16 v2, -0x64

    iget v4, p2, Ljp/co/evangelion/nervhome/i;->f:I

    iget v5, p2, Ljp/co/evangelion/nervhome/i;->b:I

    iget v6, p2, Ljp/co/evangelion/nervhome/i;->c:I

    move-object v0, p0

    move v7, p3

    invoke-static/range {v0 .. v7}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V

    return-object v1
.end method

.method static a(I)V
    .registers 3

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->b:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sput p0, Ljp/co/evangelion/nervhome/Launcher;->c:I

    monitor-exit v1
    :try_end_6
    .catchall {:try_start_3 .. :try_end_6} :catchall_7

    return-void

    :catchall_7
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private a(ILandroid/content/ComponentName;[I)V
    .registers 8

    const/4 v3, 0x1

    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.motorola.blur.home.ACTION_SET_WIDGET_SIZE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "spanX"

    const/4 v2, 0x0

    aget v2, p3, v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "spanY"

    aget v2, p3, v3

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "com.motorola.blur.home.EXTRA_NEW_WIDGET"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    new-instance v0, Landroid/content/Intent;

    const-string v1, "mobi.intuitit.android.hpp.ACTION_READY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_APPWIDGET_ID"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "appWidgetId"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mobi.intuitit.android.hpp.EXTRA_API_VERSION"

    const/4 v2, 0x2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private a(Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)V
    .registers 11

    const/4 v4, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    iput v0, p2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-direct {p0, p2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;)Z

    move-result v0

    if-nez v0, :cond_10

    :goto_f
    return-void

    :cond_10
    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Context;Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)Ljp/co/evangelion/nervhome/e;

    move-result-object v0

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    if-nez v1, :cond_31

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/e;)Landroid/view/View;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v2, p2, Ljp/co/evangelion/nervhome/i;->b:I

    iget v3, p2, Ljp/co/evangelion/nervhome/i;->c:I

    move v5, v4

    move v6, p3

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIZ)V

    :cond_2d
    :goto_2d
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    goto :goto_f

    :cond_31
    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/be;->b()Z

    move-result v1

    if-eqz v1, :cond_2d

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_2d
.end method

.method private static a(Landroid/view/View;Ljava/lang/String;)V
    .registers 8

    const/4 v5, 0x0

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Ljp/co/evangelion/nervhome/e;

    if-eqz v1, :cond_44

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v1, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v2

    iget v3, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    if-eqz v3, :cond_1a

    iget v3, v0, Ljp/co/evangelion/nervhome/ad;->m:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_44

    :cond_1a
    const-string v3, "android.intent.action.MAIN"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    if-eqz v2, :cond_44

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    instance-of v1, p0, Ljp/co/evangelion/nervhome/CounterImageView;

    if-eqz v1, :cond_3c

    move-object v1, p0

    check-cast v1, Ljp/co/evangelion/nervhome/CounterImageView;

    invoke-virtual {v1, v5, v5}, Ljp/co/evangelion/nervhome/CounterImageView;->a(II)V

    :cond_3c
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/be;->c(Ljp/co/evangelion/nervhome/ad;)V

    :cond_44
    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljava/lang/String;)V

    :cond_d
    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljava/util/ArrayList;II)V
    .registers 15

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-boolean v8, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    add-int/lit8 v1, p3, 0x6

    invoke-static {v1, p4}, Ljava/lang/Math;->min(II)I

    move-result v9

    :goto_a
    if-ge p3, v9, :cond_ae

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Ljp/co/evangelion/nervhome/ad;

    iget-wide v1, v4, Ljp/co/evangelion/nervhome/ad;->n:J

    long-to-int v1, v1

    sparse-switch v1, :sswitch_data_138

    iget v1, v4, Ljp/co/evangelion/nervhome/ad;->m:I

    packed-switch v1, :pswitch_data_14e

    :goto_1e
    add-int/lit8 p3, p3, 0x1

    goto :goto_a

    :sswitch_21
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_1e

    :sswitch_27
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_1e

    :sswitch_2d
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_1e

    :sswitch_33
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_1e

    :sswitch_39
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_1e

    :pswitch_3f
    move-object v1, v4

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/e;)Landroid/view/View;

    move-result-object v1

    iget v2, v4, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v3, v4, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v4, v4, Ljp/co/evangelion/nervhome/ad;->q:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    if-nez v8, :cond_55

    const/4 v7, 0x1

    :goto_51
    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    goto :goto_1e

    :cond_55
    const/4 v7, 0x0

    goto :goto_51

    :pswitch_57
    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    move-object v2, v4

    check-cast v2, Ljp/co/evangelion/nervhome/ca;

    invoke-static {p0, v1, v2}, Ljp/co/evangelion/nervhome/FolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/ca;)Ljp/co/evangelion/nervhome/FolderIcon;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    if-eqz v2, :cond_71

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/Typeface;)V

    :cond_71
    iget v2, v4, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v3, v4, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v4, v4, Ljp/co/evangelion/nervhome/ad;->q:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    if-nez v8, :cond_80

    const/4 v7, 0x1

    :goto_7c
    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    goto :goto_1e

    :cond_80
    const/4 v7, 0x0

    goto :goto_7c

    :pswitch_82
    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    move-object v2, v4

    check-cast v2, Ljp/co/evangelion/nervhome/bu;

    invoke-static {p0, v1, v2}, Ljp/co/evangelion/nervhome/LiveFolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/bu;)Ljp/co/evangelion/nervhome/LiveFolderIcon;

    move-result-object v1

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    if-eqz v2, :cond_9c

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/Typeface;)V

    :cond_9c
    iget v2, v4, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v3, v4, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v4, v4, Ljp/co/evangelion/nervhome/ad;->q:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    if-nez v8, :cond_ac

    const/4 v7, 0x1

    :goto_a7
    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    goto/16 :goto_1e

    :cond_ac
    const/4 v7, 0x0

    goto :goto_a7

    :cond_ae
    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    if-lt v9, p4, :cond_12c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    if-eqz v0, :cond_108

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_ce

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_ce
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    const-string v1, "launcher.user_folder"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLongArray(Ljava/lang/String;)[J

    move-result-object v1

    if-eqz v1, :cond_f7

    array-length v2, v1

    const/4 v0, 0x0

    :goto_da
    if-ge v0, v2, :cond_ec

    aget-wide v3, v1, v0

    sget-object v5, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v5, v3, v4}, Ljp/co/evangelion/nervhome/be;->a(J)Ljp/co/evangelion/nervhome/ac;

    move-result-object v3

    if-eqz v3, :cond_e9

    invoke-direct {p0, v3}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/ac;)V

    :cond_e9
    add-int/lit8 v0, v0, 0x1

    goto :goto_da

    :cond_ec
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v0

    if-eqz v0, :cond_f7

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_f7
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    const-string v1, "launcher.all_apps_folder"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_105

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->A()V

    :cond_105
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    :cond_108
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->B:Landroid/os/Bundle;

    if-eqz v0, :cond_114

    :try_start_10c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->B:Landroid/os/Bundle;

    invoke-super {p0, v0}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V
    :try_end_111
    .catch Ljava/lang/Exception; {:try_start_10c .. :try_end_111} :catch_135

    :goto_111
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->B:Landroid/os/Bundle;

    :cond_114
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v0, :cond_125

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/w;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_125

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/w;->requestFocus()Z

    :cond_125
    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/an;->b()V

    :goto_12b
    return-void

    :cond_12c
    const/4 v0, 0x1

    invoke-virtual {p1, v0, p3, p4}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_12b

    :catch_135
    move-exception v0

    goto :goto_111

    nop

    :sswitch_data_138
    .sparse-switch
        -0x2bc -> :sswitch_39
        -0x258 -> :sswitch_33
        -0x1f4 -> :sswitch_2d
        -0x190 -> :sswitch_27
        -0x12c -> :sswitch_21
    .end sparse-switch

    :pswitch_data_14e
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_3f
        :pswitch_57
        :pswitch_82
    .end packed-switch
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljava/util/LinkedList;)V
    .registers 14

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->R:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-boolean v7, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_57

    invoke-virtual {p2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, Ljp/co/evangelion/nervhome/bd;

    iget v9, v8, Ljp/co/evangelion/nervhome/bd;->a:I

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v1, v9}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v10

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v1, p0, v9, v10}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1

    iput-object v1, v8, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    iget-object v1, v8, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v9, v10}, Landroid/appwidget/AppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    iget-object v1, v8, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v8}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v1, v8, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    iget v2, v8, Ljp/co/evangelion/nervhome/ad;->o:I

    iget v3, v8, Ljp/co/evangelion/nervhome/ad;->p:I

    iget v4, v8, Ljp/co/evangelion/nervhome/ad;->q:I

    iget v5, v8, Ljp/co/evangelion/nervhome/ad;->r:I

    iget v6, v8, Ljp/co/evangelion/nervhome/ad;->s:I

    if-nez v7, :cond_67

    const/4 v7, 0x1

    :goto_3d
    invoke-virtual/range {v0 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIIZ)V

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    if-eqz v10, :cond_57

    iget-object v0, v10, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v1, 0x2

    new-array v1, v1, [I

    const/4 v2, 0x0

    iget v3, v8, Ljp/co/evangelion/nervhome/ad;->r:I

    aput v3, v1, v2

    const/4 v2, 0x1

    iget v3, v8, Ljp/co/evangelion/nervhome/ad;->s:I

    aput v3, v1, v2

    invoke-direct {p0, v9, v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(ILandroid/content/ComponentName;[I)V

    :cond_57
    invoke-virtual {p2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_69

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->R:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(Z)V

    :goto_66
    return-void

    :cond_67
    const/4 v7, 0x0

    goto :goto_3d

    :cond_69
    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_66
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/an;Ljp/co/evangelion/nervhome/f;)V
    .registers 4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p2, v0}, Ljp/co/evangelion/nervhome/f;->a(Landroid/view/ViewGroup;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0, p2}, Ljp/co/evangelion/nervhome/w;->a(Ljp/co/evangelion/nervhome/f;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/an;->c()V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervhome/Launcher;Z)Z
    .registers 2

    iput-boolean p1, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    return p1
.end method

.method private a(Ljp/co/evangelion/nervhome/i;)Z
    .registers 6

    const/4 v1, 0x0

    const/4 v0, 0x1

    const/4 v2, 0x2

    new-array v2, v2, [I

    invoke-direct {p0, p1, v2, v0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;[III)Z

    move-result v3

    if-eqz v3, :cond_14

    aget v1, v2, v1

    iput v1, p1, Ljp/co/evangelion/nervhome/i;->b:I

    aget v1, v2, v0

    iput v1, p1, Ljp/co/evangelion/nervhome/i;->c:I

    :goto_13
    return v0

    :cond_14
    move v0, v1

    goto :goto_13
.end method

.method private a(Ljp/co/evangelion/nervhome/i;[III)Z
    .registers 8

    const/4 v1, 0x0

    invoke-virtual {p1, p2, p3, p4}, Ljp/co/evangelion/nervhome/i;->a([III)Z

    move-result v0

    if-nez v0, :cond_31

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    if-eqz v0, :cond_2f

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    const-string v2, "launcher.add_occupied_cells"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBooleanArray(Ljava/lang/String;)[Z

    move-result-object v0

    :goto_13
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/Workspace;->a([Z)Ljp/co/evangelion/nervhome/i;

    move-result-object v0

    invoke-virtual {v0, p2, p3, p4}, Ljp/co/evangelion/nervhome/i;->a([III)Z

    move-result v0

    if-nez v0, :cond_31

    const v0, 0x7f080020

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move v0, v1

    :goto_2e
    return v0

    :cond_2f
    const/4 v0, 0x0

    goto :goto_13

    :cond_31
    const/4 v0, 0x1

    goto :goto_2e
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ac;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    return-object v0
.end method

.method private static b(Landroid/content/Context;Landroid/content/Intent;)Ljp/co/evangelion/nervhome/e;
    .registers 15

    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const-string v1, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    const-string v2, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v2, "android.intent.extra.shortcut.ICON"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_42

    new-instance v3, Ljp/co/evangelion/nervhome/z;

    invoke-static {v2, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/Bitmap;Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-direct {v3, v2}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    move v5, v4

    move-object v2, v3

    :goto_26
    if-nez v2, :cond_30

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/pm/PackageManager;->getDefaultActivityIcon()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    :cond_30
    new-instance v3, Ljp/co/evangelion/nervhome/e;

    invoke-direct {v3}, Ljp/co/evangelion/nervhome/e;-><init>()V

    iput-object v2, v3, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iput-boolean v4, v3, Ljp/co/evangelion/nervhome/e;->g:Z

    iput-object v7, v3, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    iput-object v1, v3, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    iput-boolean v5, v3, Ljp/co/evangelion/nervhome/e;->h:Z

    iput-object v6, v3, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    return-object v3

    :cond_42
    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v3

    if-eqz v3, :cond_9a

    instance-of v2, v3, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v2, :cond_9a

    :try_start_4e
    move-object v0, v3

    check-cast v0, Landroid/content/Intent$ShortcutIconResource;

    move-object v2, v0
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_52} :catch_7b

    :try_start_52
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    iget-object v9, v2, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v8

    iget-object v9, v2, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-virtual {v8, v9, v10, v11}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    const-string v8, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_71
    .catch Ljava/lang/Exception; {:try_start_52 .. :try_end_71} :catch_96

    move-result v3

    if-eqz v3, :cond_98

    move v3, v4

    :goto_75
    move v4, v5

    move v5, v3

    move-object v12, v2

    move-object v2, v6

    move-object v6, v12

    goto :goto_26

    :catch_7b
    move-exception v2

    move-object v2, v6

    :goto_7d
    const-string v4, "MAGI"

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Could not load shortcut icon: "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v4, v5

    move-object v12, v2

    move-object v2, v6

    move-object v6, v12

    goto :goto_26

    :catch_96
    move-exception v4

    goto :goto_7d

    :cond_98
    move v3, v5

    goto :goto_75

    :cond_9a
    move v4, v5

    move-object v2, v6

    goto :goto_26
.end method

.method static synthetic b(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_26

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/Workspace;->b(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljava/lang/String;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljava/lang/String;)V

    :cond_26
    return-void
.end method

.method private b(Ljp/co/evangelion/nervhome/ac;)V
    .registers 7

    instance-of v0, p1, Ljp/co/evangelion/nervhome/ca;

    if-eqz v0, :cond_69

    invoke-static {p0}, Ljp/co/evangelion/nervhome/UserFolder;->a(Landroid/content/Context;)Ljp/co/evangelion/nervhome/UserFolder;

    move-result-object v0

    :goto_8
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/r;)V

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/Folder;->a(Ljp/co/evangelion/nervhome/ac;)V

    const/4 v1, 0x1

    iput-boolean v1, p1, Ljp/co/evangelion/nervhome/ac;->a:Z

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0xc8

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3e

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x12c

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3e

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x190

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3e

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x1f4

    cmp-long v1, v1, v3

    if-eqz v1, :cond_3e

    iget-wide v1, p1, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x258

    cmp-long v1, v1, v3

    if-nez v1, :cond_72

    :cond_3e
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {}, Ljp/co/evangelion/nervhome/Workspace;->w()I

    move-result v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {}, Ljp/co/evangelion/nervhome/Workspace;->v()I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;III)V

    :goto_55
    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Folder;->e()V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    if-nez v1, :cond_63

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    :cond_63
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_68
    return-void

    :cond_69
    instance-of v0, p1, Ljp/co/evangelion/nervhome/bu;

    if-eqz v0, :cond_68

    invoke-static {p0, p1}, Ljp/co/evangelion/nervhome/LiveFolder;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ac;)Ljp/co/evangelion/nervhome/LiveFolder;

    move-result-object v0

    goto :goto_8

    :cond_72
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v2, p1, Ljp/co/evangelion/nervhome/ad;->o:I

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {}, Ljp/co/evangelion/nervhome/Workspace;->w()I

    move-result v3

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-static {}, Ljp/co/evangelion/nervhome/Workspace;->v()I

    move-result v4

    invoke-virtual {v1, v0, v2, v3, v4}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;III)V

    goto :goto_55
.end method

.method private b(Ljp/co/evangelion/nervhome/i;)V
    .registers 3

    const/4 v0, 0x1

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    invoke-virtual {p0, v0}, Landroid/app/Activity;->showDialog(I)V

    return-void
.end method

.method private b(Z)V
    .registers 4

    if-eqz p1, :cond_a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->H:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    return-void

    :cond_a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->H:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9
.end method

.method private c(Landroid/content/Intent;)V
    .registers 12

    const/4 v2, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x0

    const-string v1, "EXTRA_APPLICATIONINFO"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    :cond_b
    :goto_b
    return-void

    :cond_c
    const-string v1, "EXTRA_APPLICATIONINFO"

    const-wide/16 v5, 0x0

    invoke-virtual {p1, v1, v5, v6}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v5

    invoke-static {p0, v5, v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;J)Ljp/co/evangelion/nervhome/e;

    move-result-object v6

    if-eqz v6, :cond_b

    iput v2, v6, Ljp/co/evangelion/nervhome/ad;->m:I

    const-string v1, "origin_customed"

    invoke-virtual {p1, v1, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_92

    const-string v1, "android.intent.extra.shortcut.ICON"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-eqz v1, :cond_127

    new-instance v3, Ljp/co/evangelion/nervhome/z;

    invoke-direct {v3, v1}, Ljp/co/evangelion/nervhome/z;-><init>(Landroid/graphics/Bitmap;)V

    move v1, v2

    move-object v2, v3

    :goto_35
    move v5, v1

    move-object v3, v2

    :goto_37
    if-nez v3, :cond_124

    const-string v1, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    if-eqz v2, :cond_124

    instance-of v1, v2, Landroid/content/Intent$ShortcutIconResource;

    if-eqz v1, :cond_124

    :try_start_45
    move-object v0, v2

    check-cast v0, Landroid/content/Intent$ShortcutIconResource;

    move-object v1, v0
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_49} :catch_ca

    :try_start_49
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    iget-object v7, v1, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v4, v7}, Landroid/content/pm/PackageManager;->getResourcesForApplication(Ljava/lang/String;)Landroid/content/res/Resources;

    move-result-object v4

    iget-object v7, v1, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual {v4, v7, v8, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;
    :try_end_5e
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_5e} :catch_11e

    move-result-object v2

    move-object v4, v1

    move-object v1, v2

    :goto_61
    if-eqz v1, :cond_69

    iput-object v1, v6, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    iput-boolean v5, v6, Ljp/co/evangelion/nervhome/e;->h:Z

    iput-object v4, v6, Ljp/co/evangelion/nervhome/e;->k:Landroid/content/Intent$ShortcutIconResource;

    :cond_69
    const-string v1, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v6, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    const-string v1, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/content/Intent;

    iput-object v1, v6, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-static {p0, v6}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;)V

    iget-wide v1, v6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x2bc

    cmp-long v1, v1, v3

    if-nez v1, :cond_e4

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    :cond_8b
    :goto_8b
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/e;)V

    goto/16 :goto_b

    :cond_92
    const-string v1, "jp.co.evangelion.nervhome.action.launcheraction"

    iget-object v2, v6, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b7

    iget-object v1, v6, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    const-string v2, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljp/co/evangelion/nervhome/aw;->a(I)I

    move-result v1

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    :goto_b4
    move v5, v3

    move-object v3, v1

    goto :goto_37

    :cond_b7
    :try_start_b7
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, v6, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/Intent;)Landroid/graphics/drawable/Drawable;
    :try_end_c0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_b7 .. :try_end_c0} :catch_120

    move-result-object v1

    const/4 v2, 0x0

    :try_start_c2
    iput v2, v6, Ljp/co/evangelion/nervhome/ad;->m:I
    :try_end_c4
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_c2 .. :try_end_c4} :catch_c5

    goto :goto_b4

    :catch_c5
    move-exception v2

    :goto_c6
    invoke-virtual {v2}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_b4

    :catch_ca
    move-exception v1

    move-object v1, v4

    :goto_cc
    const-string v4, "MAGI"

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Could not load shortcut icon: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v1

    move-object v1, v3

    goto/16 :goto_61

    :cond_e4
    iget-wide v1, v6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x12c

    cmp-long v1, v1, v3

    if-nez v1, :cond_f2

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_8b

    :cond_f2
    iget-wide v1, v6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x1f4

    cmp-long v1, v1, v3

    if-nez v1, :cond_100

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_8b

    :cond_100
    iget-wide v1, v6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x190

    cmp-long v1, v1, v3

    if-nez v1, :cond_10f

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto/16 :goto_8b

    :cond_10f
    iget-wide v1, v6, Ljp/co/evangelion/nervhome/ad;->n:J

    const-wide/16 v3, -0x258

    cmp-long v1, v1, v3

    if-nez v1, :cond_8b

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v6}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto/16 :goto_8b

    :catch_11e
    move-exception v4

    goto :goto_cc

    :catch_120
    move-exception v1

    move-object v2, v1

    move-object v1, v4

    goto :goto_c6

    :cond_124
    move-object v1, v3

    goto/16 :goto_61

    :cond_127
    move v1, v3

    move-object v2, v4

    goto/16 :goto_35
.end method

.method private c(Z)V
    .registers 4

    if-eqz p1, :cond_a

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :goto_9
    return-void

    :cond_a
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_9
.end method

.method static synthetic c(Ljp/co/evangelion/nervhome/Launcher;)Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    return v0
.end method

.method static d()Ljp/co/evangelion/nervhome/be;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    return-object v0
.end method

.method static synthetic d(Ljp/co/evangelion/nervhome/Launcher;)Z
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    return v0
.end method

.method static synthetic e(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 6

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v2, 0x7f080018

    invoke-virtual {p0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "android.intent.extra.shortcut.NAME"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const v2, 0x7f020040

    invoke-static {p0, v2}, Landroid/content/Intent$ShortcutIconResource;->fromContext(Landroid/content/Context;I)Landroid/content/Intent$ShortcutIconResource;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "android.intent.extra.shortcut.ICON_RESOURCE"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.PICK_ACTIVITY"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.extra.INTENT"

    new-instance v3, Landroid/content/Intent;

    const-string v4, "android.intent.action.CREATE_SHORTCUT"

    invoke-direct {v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v2, "android.intent.extra.TITLE"

    const v3, 0x7f080024

    invoke-virtual {p0, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/CharSequence;)Landroid/content/Intent;

    invoke-virtual {v1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    const/4 v0, 0x7

    invoke-virtual {p0, v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method static synthetic f(Ljp/co/evangelion/nervhome/Launcher;)Landroid/appwidget/AppWidgetManager;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    return-object v0
.end method

.method static synthetic g(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/ba;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    return-object v0
.end method

.method static synthetic h(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 3

    const/4 v1, 0x0

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0, v1, p0, v1, v1}, Ljp/co/evangelion/nervhome/be;->a(ZLjp/co/evangelion/nervhome/Launcher;ZZ)V

    return-void
.end method

.method static synthetic i(Ljp/co/evangelion/nervhome/Launcher;)V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->startListening()V

    return-void
.end method

.method static synthetic j(Ljp/co/evangelion/nervhome/Launcher;)Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    return-object v0
.end method

.method static synthetic s()Ljp/co/evangelion/nervhome/be;
    .registers 1

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    return-object v0
.end method

.method private t()V
    .registers 6

    const/4 v1, 0x0

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->A:Z

    invoke-virtual {v0, p0, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/Launcher;Z)Z

    move-result v2

    sget-object v3, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->A:Z

    if-nez v0, :cond_18

    const/4 v0, 0x1

    :goto_10
    iget-boolean v4, p0, Ljp/co/evangelion/nervhome/Launcher;->A:Z

    invoke-virtual {v3, v0, p0, v4, v2}, Ljp/co/evangelion/nervhome/be;->a(ZLjp/co/evangelion/nervhome/Launcher;ZZ)V

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    return-void

    :cond_18
    move v0, v1

    goto :goto_10
.end method

.method private u()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->f()Z

    move-result v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(I)V

    :cond_13
    return-void
.end method

.method private v()V
    .registers 5

    :try_start_0
    const-string v0, "statusbar"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "expand"

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Object;

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1b} :catch_1c

    :cond_1b
    :goto_1b
    return-void

    :catch_1c
    move-exception v0

    goto :goto_1b
.end method

.method private w()V
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v0, :cond_1e

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->B()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0}, Ljp/co/evangelion/nervhome/w;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_1e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    :cond_1e
    return-void
.end method

.method private x()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->i()Ljp/co/evangelion/nervhome/Folder;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    :cond_b
    return-void
.end method

.method private y()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->y()V

    :cond_9
    return-void
.end method

.method private z()V
    .registers 4

    const/4 v2, 0x0

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    if-eqz v0, :cond_50

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->c(I)V

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/Launcher;->b(Z)V

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/Launcher;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->k()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/Workspace;->a(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->d(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_50
    return-void
.end method


# virtual methods
.method final a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    .registers 3

    invoke-static {p1, p0}, Ljp/co/evangelion/nervhome/cb;->b(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method final a(Ljp/co/evangelion/nervhome/ad;)Landroid/graphics/drawable/Drawable;
    .registers 7

    const v4, 0x7f020042

    const/4 v3, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-eqz p1, :cond_2d

    instance-of v1, p1, Ljp/co/evangelion/nervhome/e;

    if-eqz v1, :cond_3e

    move-object v0, p1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-boolean v0, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    if-nez v0, :cond_29

    move-object v0, p1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    move-object v1, p1

    check-cast v1, Ljp/co/evangelion/nervhome/e;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-static {v1, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    move-object v0, p1

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iput-boolean v3, v0, Ljp/co/evangelion/nervhome/e;->g:Z

    :cond_29
    check-cast p1, Ljp/co/evangelion/nervhome/e;

    iget-object v0, p1, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    :cond_2d
    :goto_2d
    if-nez v0, :cond_39

    const/high16 v0, 0x7f020000

    invoke-virtual {v2, v0}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    :cond_39
    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->b(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0

    :cond_3e
    instance-of v1, p1, Ljp/co/evangelion/nervhome/bu;

    if-eqz v1, :cond_56

    move-object v0, p1

    check-cast v0, Ljp/co/evangelion/nervhome/bu;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/bu;->f:Landroid/graphics/drawable/Drawable;

    if-nez v0, :cond_2d

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-static {v0, p0}, Ljp/co/evangelion/nervhome/cb;->a(Landroid/graphics/drawable/Drawable;Landroid/content/Context;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast p1, Ljp/co/evangelion/nervhome/bu;

    iput-boolean v3, p1, Ljp/co/evangelion/nervhome/bu;->g:Z

    goto :goto_2d

    :cond_56
    instance-of v1, p1, Ljp/co/evangelion/nervhome/ca;

    if-eqz v1, :cond_2d

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_2d
.end method

.method final a(Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/e;)Landroid/view/View;
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->i:Landroid/view/LayoutInflater;

    const v1, 0x7f030004

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/extended/ScreenItemView;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/Typeface;)V

    iget-object v1, p2, Ljp/co/evangelion/nervhome/e;->d:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Ljava/lang/CharSequence;)V

    iget-object v1, p2, Ljp/co/evangelion/nervhome/e;->f:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method final a(Landroid/content/Intent;)V
    .registers 7

    const/4 v4, 0x5

    const/4 v3, -0x1

    const-string v0, "appWidgetId"

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    :try_start_e
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v0, v0, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/16 v2, 0x80

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getReceiverInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageItemInfo;->metaData:Landroid/os/Bundle;

    if-eqz v0, :cond_6c

    const-string v1, "LauncherMetadata.Requirements.APIVersion"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6c

    const-string v1, "LauncherMetadata.Requirements.APIVersion"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_6c

    const/4 v0, 0x5

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1, p1}, Ljp/co/evangelion/nervhome/Launcher;->onActivityResult(IILandroid/content/Intent;)V

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080036

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f020067

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f0800fa

    invoke-virtual {p0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V
    :try_end_6a
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_6a} :catch_6b

    :goto_6a
    return-void

    :catch_6b
    move-exception v0

    :cond_6c
    const-string v0, "appWidgetId"

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v1, v0}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    iget-object v2, v1, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    if-eqz v2, :cond_91

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.appwidget.action.APPWIDGET_CONFIGURE"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Landroid/appwidget/AppWidgetProviderInfo;->configure:Landroid/content/ComponentName;

    invoke-virtual {v2, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    const-string v1, "appWidgetId"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-virtual {p0, v2, v4}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_6a

    :cond_91
    invoke-virtual {p0, v4, v3, p1}, Ljp/co/evangelion/nervhome/Launcher;->onActivityResult(IILandroid/content/Intent;)V

    goto :goto_6a
.end method

.method final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 8

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->w:Z

    if-eqz v0, :cond_5

    :cond_4
    :goto_4
    return-void

    :cond_5
    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-static {}, Ljp/co/evangelion/nervhome/be;->d()Ljp/co/evangelion/nervhome/f;

    move-result-object v2

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    if-eqz v2, :cond_4

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v3}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    const/4 v0, 0x0

    move v1, v0

    :goto_19
    if-ge v1, v4, :cond_28

    invoke-virtual {v3, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViewsInLayout()V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_19

    :cond_28
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    if-eqz v0, :cond_31

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/an;->a:Z

    :cond_31
    new-instance v0, Ljp/co/evangelion/nervhome/an;

    invoke-direct {v0, p0, p1, p2, v2}, Ljp/co/evangelion/nervhome/an;-><init>(Ljp/co/evangelion/nervhome/Launcher;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljp/co/evangelion/nervhome/f;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/an;->a()V

    goto :goto_4
.end method

.method final a(Ljp/co/evangelion/nervhome/Folder;)V
    .registers 4

    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/Folder;->d()Ljp/co/evangelion/nervhome/ac;

    move-result-object v0

    const/4 v1, 0x0

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/ac;->a:Z

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_12
    invoke-virtual {p1}, Ljp/co/evangelion/nervhome/Folder;->f()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    if-eqz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    :cond_26
    return-void
.end method

.method final a(Ljp/co/evangelion/nervhome/ac;)V
    .registers 3

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->showDialog(I)V

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervhome/ad;Landroid/view/View;)V
    .registers 5

    instance-of v0, p1, Ljp/co/evangelion/nervhome/bd;

    if-nez v0, :cond_c

    instance-of v0, p1, Ljp/co/evangelion/nervhome/cc;

    if-nez v0, :cond_c

    instance-of v0, p1, Ljp/co/evangelion/nervhome/ac;

    if-eqz v0, :cond_d

    :cond_c
    :goto_c
    return-void

    :cond_d
    new-instance v0, Ljp/co/evangelion/nervhome/extended/a;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/extended/a;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    const v0, 0x7f09000d

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {p2, v0, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    new-instance v1, Ljp/co/evangelion/nervhome/af;

    invoke-direct {v1, p0, p1}, Ljp/co/evangelion/nervhome/af;-><init>(Ljp/co/evangelion/nervhome/Launcher;Ljp/co/evangelion/nervhome/ad;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/extended/a;->a(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0, p2}, Ljp/co/evangelion/nervhome/extended/a;->a(Landroid/view/View;)V

    goto :goto_c
.end method

.method final a(Ljp/co/evangelion/nervhome/ca;)V
    .registers 6

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    if-eqz v0, :cond_25

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    const/4 v0, 0x0

    move v1, v0

    :goto_c
    if-ge v1, v2, :cond_25

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Z:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/Folder;

    iget-object v3, v0, Ljp/co/evangelion/nervhome/Folder;->e:Ljp/co/evangelion/nervhome/ac;

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26

    iget-boolean v1, p1, Ljp/co/evangelion/nervhome/ac;->a:Z

    if-eqz v1, :cond_25

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    :cond_25
    return-void

    :cond_26
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_c
.end method

.method final a(Z)V
    .registers 12

    const/4 v9, 0x1

    new-instance v1, Ljp/co/evangelion/nervhome/ca;

    invoke-direct {v1}, Ljp/co/evangelion/nervhome/ca;-><init>()V

    const v0, 0x7f08000d

    invoke-virtual {p0, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, v1, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    iget-object v8, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v0

    iput v0, v8, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-direct {p0, v8}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;)Z

    move-result v0

    if-nez v0, :cond_20

    :goto_1f
    return-void

    :cond_20
    const-wide/16 v2, -0x64

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v4

    iget v5, v8, Ljp/co/evangelion/nervhome/i;->b:I

    iget v6, v8, Ljp/co/evangelion/nervhome/i;->c:I

    const/4 v7, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ac;)V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-static {p0, v0, v1}, Ljp/co/evangelion/nervhome/FolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/ca;)Ljp/co/evangelion/nervhome/FolderIcon;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    if-eqz v0, :cond_59

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/extended/ScreenItemView;->a(Landroid/graphics/Typeface;)V

    :cond_59
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v2, v8, Ljp/co/evangelion/nervhome/i;->b:I

    iget v3, v8, Ljp/co/evangelion/nervhome/i;->c:I

    move v4, v9

    move v5, v9

    move v6, p1

    invoke-virtual/range {v0 .. v6}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIZ)V

    goto :goto_1f
.end method

.method public final b()Ljp/co/evangelion/nervhome/ba;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    return-object v0
.end method

.method public final b(I)V
    .registers 3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->T:Z

    if-eqz v0, :cond_5

    :cond_4
    :goto_4
    return-void

    :cond_5
    packed-switch p1, :pswitch_data_84

    goto :goto_4

    :pswitch_9
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->k()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->g()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->r()V

    goto :goto_4

    :pswitch_22
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->k()Z

    move-result v0

    if-nez v0, :cond_33

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->r()V

    goto :goto_4

    :cond_33
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    if-nez v0, :cond_3d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->i()V

    goto :goto_4

    :cond_3d
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    goto :goto_4

    :pswitch_41
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    if-nez v0, :cond_52

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v0, :cond_4c

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    :cond_4c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->i()V

    goto :goto_4

    :cond_52
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    goto :goto_4

    :pswitch_56
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v0, :cond_61

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    goto :goto_4

    :cond_61
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->A()V

    goto :goto_4

    :pswitch_65
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->v()V

    goto :goto_4

    :pswitch_6c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->k()Z

    move-result v0

    if-nez v0, :cond_7d

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->r()V

    goto :goto_4

    :cond_7d
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->v()V

    goto :goto_4

    :pswitch_data_84
    .packed-switch 0x1
        :pswitch_9
        :pswitch_22
        :pswitch_41
        :pswitch_56
        :pswitch_65
        :pswitch_6c
    .end packed-switch
.end method

.method public final b(Landroid/content/Intent;)V
    .registers 6

    const v3, 0x7f080011

    const/4 v2, 0x0

    const/high16 v0, 0x10000000

    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :try_start_9
    invoke-virtual {p0, p1}, Ljp/co/evangelion/nervhome/Launcher;->startActivity(Landroid/content/Intent;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(I)V
    :try_end_17
    .catch Landroid/content/ActivityNotFoundException; {:try_start_9 .. :try_end_17} :catch_18
    .catch Ljava/lang/SecurityException; {:try_start_9 .. :try_end_17} :catch_21

    :goto_17
    return-void

    :catch_18
    move-exception v0

    invoke-static {p0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_17

    :catch_21
    move-exception v0

    invoke-static {p0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    const-string v1, "MAGI"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Launcher does not have the permission to launch "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_17
.end method

.method final c()V
    .registers 2

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->closeAllPanels()V

    const/4 v0, 0x1

    :try_start_8
    invoke-virtual {p0, v0}, Landroid/app/Activity;->dismissDialog(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_10} :catch_2e

    :goto_10
    const/4 v0, 0x2

    :try_start_11
    invoke-virtual {p0, v0}, Landroid/app/Activity;->dismissDialog(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->n()V
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_19} :catch_2c

    :goto_19
    const/4 v0, 0x3

    :try_start_1a
    invoke-virtual {p0, v0}, Landroid/app/Activity;->dismissDialog(I)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1d} :catch_26

    :goto_1d
    const/4 v0, 0x4

    :try_start_1e
    invoke-virtual {p0, v0}, Landroid/app/Activity;->dismissDialog(I)V
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_21} :catch_28

    :goto_21
    const/4 v0, 0x5

    :try_start_22
    invoke-virtual {p0, v0}, Landroid/app/Activity;->dismissDialog(I)V
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_25} :catch_2a

    :goto_25
    return-void

    :catch_26
    move-exception v0

    goto :goto_1d

    :catch_28
    move-exception v0

    goto :goto_21

    :catch_2a
    move-exception v0

    goto :goto_25

    :catch_2c
    move-exception v0

    goto :goto_19

    :catch_2e
    move-exception v0

    goto :goto_10
.end method

.method public final c(I)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, p1}, Ljp/co/evangelion/nervhome/Workspace;->b(I)V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    return-void
.end method

.method public final dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .registers 4

    const/4 v0, 0x1

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    packed-switch v1, :pswitch_data_46

    :cond_e
    :goto_e
    invoke-super {p0, p1}, Landroid/app/Activity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v0

    :cond_12
    :goto_12
    :pswitch_12
    return v0

    :cond_13
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v0, :cond_e

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v1

    packed-switch v1, :pswitch_data_4e

    goto :goto_e

    :pswitch_21
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v1, :cond_3e

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    :cond_33
    :goto_33
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    if-eqz v1, :cond_3a

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    :cond_3a
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->r()V

    goto :goto_12

    :cond_3e
    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    if-nez v1, :cond_33

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->x()V

    goto :goto_33

    :pswitch_data_46
    .packed-switch 0x3
        :pswitch_12
        :pswitch_12
    .end packed-switch

    :pswitch_data_4e
    .packed-switch 0x3
        :pswitch_12
        :pswitch_21
    .end packed-switch
.end method

.method public final e()V
    .registers 1

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->B()V

    return-void
.end method

.method final f()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    return-object v0
.end method

.method final g()Ljp/co/evangelion/nervhome/Workspace;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    return-object v0
.end method

.method final h()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public final i()V
    .registers 3

    const/4 v1, 0x1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    if-eqz v0, :cond_4b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-lez v0, :cond_4b

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    if-nez v0, :cond_4b

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->A()Z

    move-result v0

    if-eqz v0, :cond_4b

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->L:Z

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->b(Z)V

    invoke-direct {p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->o()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Z)V

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->c(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    new-instance v1, Ljp/co/evangelion/nervhome/ag;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/ag;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_4b
    return-void
.end method

.method public final j()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->R:Z

    return v0
.end method

.method public final k()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->I:Ljp/co/evangelion/nervhome/DeleteZone;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->H:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    return-void
.end method

.method final l()Z
    .registers 2

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    return v0
.end method

.method public final m()Ljp/co/evangelion/nervhome/DesktopIndicator;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    return-object v0
.end method

.method public final n()Landroid/graphics/Typeface;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public final nextScreen(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->e()V

    return-void
.end method

.method public final o()V
    .registers 3

    const/4 v1, 0x0

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->H:Landroid/view/View;

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method protected final onActivityResult(IILandroid/content/Intent;)V
    .registers 18

    const/16 v1, 0xd

    if-eq p1, v1, :cond_8

    const/16 v1, 0xe

    if-ne p1, v1, :cond_b

    :cond_8
    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->T:Z

    :cond_b
    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    const/4 v1, -0x1

    move/from16 v0, p2

    if-ne v0, v1, :cond_20e

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    if-eqz v1, :cond_20e

    packed-switch p1, :pswitch_data_25e

    :cond_1d
    :goto_1d
    :pswitch_1d
    return-void

    :pswitch_1e
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_41

    const/4 v1, 0x1

    :goto_25
    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v3}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v3

    iput v3, v2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-direct {p0, v2}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;)Z

    move-result v3

    if-eqz v3, :cond_1d

    move-object/from16 v0, p3

    invoke-static {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Context;Landroid/content/Intent;)Ljp/co/evangelion/nervhome/e;

    move-result-object v3

    if-eqz v3, :cond_1d

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v4, v3, v2, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/e;Ljp/co/evangelion/nervhome/i;Z)V

    goto :goto_1d

    :cond_41
    const/4 v1, 0x0

    goto :goto_25

    :pswitch_43
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080018

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.shortcut.NAME"

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_7c

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7c

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.PICK_ACTIVITY"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.extra.INTENT"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v1, 0x6

    invoke-virtual {p0, v2, v1}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1d

    :cond_7c
    const/4 v1, 0x1

    move-object/from16 v0, p3

    invoke-virtual {p0, v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_1d

    :pswitch_83
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_90

    const/4 v1, 0x1

    :goto_8a
    move-object/from16 v0, p3

    invoke-direct {p0, v0, v2, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)V

    goto :goto_1d

    :cond_90
    const/4 v1, 0x0

    goto :goto_8a

    :pswitch_92
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08001c

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.shortcut.NAME"

    move-object/from16 v0, p3

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v1, :cond_b9

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b9

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_b7

    const/4 v1, 0x1

    :goto_b2
    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Z)V

    goto/16 :goto_1d

    :cond_b7
    const/4 v1, 0x0

    goto :goto_b2

    :cond_b9
    const/4 v1, 0x4

    move-object/from16 v0, p3

    invoke-virtual {p0, v0, v1}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_1d

    :pswitch_c1
    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_113

    const/4 v7, 0x1

    :goto_c8
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-direct {p0, v4}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;)Z

    move-result v1

    if-eqz v1, :cond_1d

    move-object/from16 v0, p3

    invoke-static {p0, v0, v4}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Context;Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;)Ljp/co/evangelion/nervhome/bu;

    move-result-object v2

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    if-nez v1, :cond_115

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v3}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    invoke-static {p0, v1, v2}, Ljp/co/evangelion/nervhome/LiveFolderIcon;->a(Ljp/co/evangelion/nervhome/Launcher;Landroid/view/ViewGroup;Ljp/co/evangelion/nervhome/bu;)Ljp/co/evangelion/nervhome/LiveFolderIcon;

    move-result-object v2

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    if-eqz v1, :cond_103

    move-object v1, v2

    check-cast v1, Landroid/widget/TextView;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_103
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v3, v4, Ljp/co/evangelion/nervhome/i;->b:I

    iget v4, v4, Ljp/co/evangelion/nervhome/i;->c:I

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual/range {v1 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIZ)V

    :cond_10e
    :goto_10e
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    goto/16 :goto_1d

    :cond_113
    const/4 v7, 0x0

    goto :goto_c8

    :cond_115
    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/be;->b()Z

    move-result v1

    if-eqz v1, :cond_10e

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/ad;)V

    goto :goto_10e

    :pswitch_123
    move-object/from16 v0, p3

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Intent;)V

    goto/16 :goto_1d

    :pswitch_12a
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_180

    const/4 v1, 0x1

    move v9, v1

    :goto_132
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "appWidgetId"

    const/4 v4, -0x1

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    invoke-virtual {v1, v10}, Landroid/appwidget/AppWidgetManager;->getAppWidgetInfo(I)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v11

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v3, v2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {v1, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Ljp/co/evangelion/nervhome/CellLayout;

    iget-object v3, v11, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    const/4 v4, 0x0

    invoke-static {p0, v3, v4}, Landroid/appwidget/AppWidgetHostView;->getDefaultPaddingForWidget(Landroid/content/Context;Landroid/content/ComponentName;Landroid/graphics/Rect;)Landroid/graphics/Rect;

    move-result-object v3

    iget v4, v11, Landroid/appwidget/AppWidgetProviderInfo;->minWidth:I

    iget v5, v3, Landroid/graphics/Rect;->left:I

    add-int/2addr v4, v5

    iget v5, v3, Landroid/graphics/Rect;->right:I

    add-int/2addr v4, v5

    iget v5, v11, Landroid/appwidget/AppWidgetProviderInfo;->minHeight:I

    iget v6, v3, Landroid/graphics/Rect;->top:I

    add-int/2addr v5, v6

    iget v3, v3, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, v5

    invoke-virtual {v1, v4, v3}, Ljp/co/evangelion/nervhome/CellLayout;->a(II)[I

    move-result-object v12

    iget-object v13, p0, Ljp/co/evangelion/nervhome/Launcher;->p:[I

    const/4 v1, 0x0

    aget v1, v12, v1

    const/4 v3, 0x1

    aget v3, v12, v3

    invoke-direct {p0, v2, v13, v1, v3}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/i;[III)Z

    move-result v1

    if-nez v1, :cond_183

    const/4 v1, -0x1

    if-eq v10, v1, :cond_1d

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v1, v10}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    goto/16 :goto_1d

    :cond_180
    const/4 v1, 0x0

    move v9, v1

    goto :goto_132

    :cond_183
    new-instance v2, Ljp/co/evangelion/nervhome/bd;

    invoke-direct {v2, v10}, Ljp/co/evangelion/nervhome/bd;-><init>(I)V

    const/4 v1, 0x0

    aget v1, v12, v1

    iput v1, v2, Ljp/co/evangelion/nervhome/ad;->r:I

    const/4 v1, 0x1

    aget v1, v12, v1

    iput v1, v2, Ljp/co/evangelion/nervhome/ad;->s:I

    const-wide/16 v3, -0x64

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v5

    const/4 v1, 0x0

    aget v6, v13, v1

    const/4 v1, 0x1

    aget v7, v13, v1

    const/4 v8, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v8}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljp/co/evangelion/nervhome/ad;JIIIZ)V

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    if-nez v1, :cond_1df

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/bd;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v1, p0, v10, v11}, Landroid/appwidget/AppWidgetHost;->createView(Landroid/content/Context;ILandroid/appwidget/AppWidgetProviderInfo;)Landroid/appwidget/AppWidgetHostView;

    move-result-object v1

    iput-object v1, v2, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    iget-object v1, v2, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v10, v11}, Landroid/appwidget/AppWidgetHostView;->setAppWidget(ILandroid/appwidget/AppWidgetProviderInfo;)V

    iget-object v1, v2, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    invoke-virtual {v1, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v7, v2, Ljp/co/evangelion/nervhome/bd;->b:Landroid/appwidget/AppWidgetHostView;

    const/4 v3, 0x0

    aget v3, v13, v3

    const/4 v4, 0x1

    aget v4, v13, v4

    iget v5, v2, Ljp/co/evangelion/nervhome/ad;->r:I

    iget v6, v2, Ljp/co/evangelion/nervhome/ad;->s:I

    move-object v2, v7

    move v7, v9

    invoke-virtual/range {v1 .. v7}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;IIIIZ)V

    :cond_1d3
    :goto_1d3
    if-eqz v11, :cond_1da

    iget-object v1, v11, Landroid/appwidget/AppWidgetProviderInfo;->provider:Landroid/content/ComponentName;

    invoke-direct {p0, v10, v1, v12}, Ljp/co/evangelion/nervhome/Launcher;->a(ILandroid/content/ComponentName;[I)V

    :cond_1da
    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->q()V

    goto/16 :goto_1d

    :cond_1df
    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/be;->b()Z

    move-result v1

    if-eqz v1, :cond_1d3

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, v2}, Ljp/co/evangelion/nervhome/be;->a(Ljp/co/evangelion/nervhome/bd;)V

    goto :goto_1d3

    :pswitch_1ed
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-nez v1, :cond_1fb

    const/4 v1, 0x1

    :goto_1f4
    move-object/from16 v0, p3

    invoke-direct {p0, v0, v2, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)V

    goto/16 :goto_1d

    :cond_1fb
    const/4 v1, 0x0

    goto :goto_1f4

    :pswitch_1fd
    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Landroid/content/Intent;)V

    goto/16 :goto_1d

    :pswitch_204
    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Landroid/content/Intent;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    goto/16 :goto_1d

    :cond_20e
    const/4 v1, -0x1

    move/from16 v0, p2

    if-ne v0, v1, :cond_230

    packed-switch p1, :pswitch_data_27c

    goto/16 :goto_1d

    :pswitch_218
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->A()V

    goto/16 :goto_1d

    :pswitch_21f
    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Landroid/content/Intent;)V

    goto/16 :goto_1d

    :pswitch_226
    move-object/from16 v0, p3

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->c(Landroid/content/Intent;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    goto/16 :goto_1d

    :cond_230
    const/16 v1, 0x9

    if-eq p1, v1, :cond_237

    const/4 v1, 0x5

    if-ne p1, v1, :cond_24e

    :cond_237
    if-nez p2, :cond_24e

    if-eqz p3, :cond_24e

    const-string v1, "appWidgetId"

    const/4 v2, -0x1

    move-object/from16 v0, p3

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1d

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v2, v1}, Landroid/appwidget/AppWidgetHost;->deleteAppWidgetId(I)V

    goto/16 :goto_1d

    :cond_24e
    const/16 v1, 0xd

    if-eq p1, v1, :cond_256

    const/16 v1, 0xe

    if-ne p1, v1, :cond_1d

    :cond_256
    if-nez p2, :cond_1d

    const/4 v1, 0x0

    iput-boolean v1, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    goto/16 :goto_1d

    nop

    :pswitch_data_25e
    .packed-switch 0x1
        :pswitch_83
        :pswitch_1d
        :pswitch_1d
        :pswitch_c1
        :pswitch_12a
        :pswitch_1e
        :pswitch_43
        :pswitch_92
        :pswitch_123
        :pswitch_1ed
        :pswitch_1d
        :pswitch_1fd
        :pswitch_204
    .end packed-switch

    :pswitch_data_27c
    .packed-switch 0xb
        :pswitch_218
        :pswitch_21f
        :pswitch_226
    .end packed-switch
.end method

.method public final onClick(Landroid/view/View;)V
    .registers 9

    const/4 v3, 0x0

    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_16

    instance-of v1, p1, Ljp/co/evangelion/nervhome/ActionButton;

    if-eqz v1, :cond_16

    const v0, 0x7f080088

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_15
    :goto_15
    return-void

    :cond_16
    instance-of v1, v0, Ljp/co/evangelion/nervhome/e;

    if-eqz v1, :cond_5c

    check-cast v0, Ljp/co/evangelion/nervhome/e;

    iget-object v0, v0, Ljp/co/evangelion/nervhome/e;->e:Landroid/content/Intent;

    const-string v1, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_34

    const-string v1, "DefaultLauncherAction.EXTRA_BINDINGVALUE"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(I)V

    goto :goto_15

    :cond_34
    const/4 v1, 0x2

    new-array v1, v1, [I

    invoke-virtual {p1, v1}, Landroid/view/View;->getLocationOnScreen([I)V

    :try_start_3a
    new-instance v2, Landroid/graphics/Rect;

    const/4 v3, 0x0

    aget v3, v1, v3

    const/4 v4, 0x1

    aget v4, v1, v4

    const/4 v5, 0x0

    aget v5, v1, v5

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v6

    add-int/2addr v5, v6

    const/4 v6, 0x1

    aget v1, v1, v6

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v6

    add-int/2addr v1, v6

    invoke-direct {v2, v3, v4, v5, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setSourceBounds(Landroid/graphics/Rect;)V
    :try_end_58
    .catch Ljava/lang/NoSuchMethodError; {:try_start_3a .. :try_end_58} :catch_8d

    :goto_58
    invoke-virtual {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Landroid/content/Intent;)V

    goto :goto_15

    :cond_5c
    instance-of v1, v0, Ljp/co/evangelion/nervhome/ac;

    if-eqz v1, :cond_15

    check-cast v0, Ljp/co/evangelion/nervhome/ac;

    iget-boolean v1, v0, Ljp/co/evangelion/nervhome/ac;->a:Z

    if-nez v1, :cond_6d

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->x()V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/ac;)V

    goto :goto_15

    :cond_6d
    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Workspace;->b(Ljava/lang/Object;)Ljp/co/evangelion/nervhome/Folder;

    move-result-object v1

    if-eqz v1, :cond_15

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Landroid/view/View;)I

    move-result v2

    invoke-virtual {p0, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Ljp/co/evangelion/nervhome/Folder;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    if-eq v2, v1, :cond_15

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->x()V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/ac;)V

    goto :goto_15

    :catch_8d
    move-exception v1

    goto :goto_58
.end method

.method protected final onCreate(Landroid/os/Bundle;)V
    .registers 16

    const/4 v1, 0x0

    const/4 v12, -0x1

    const v11, 0x7f09001c

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sget-object v4, Ljp/co/evangelion/nervhome/Launcher;->U:Ljava/util/Locale;

    if-eqz v4, :cond_1a

    sget-object v4, Ljp/co/evangelion/nervhome/Launcher;->U:Ljava/util/Locale;

    invoke-virtual {v4, v0}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    invoke-static {}, Ljp/co/evangelion/nervhome/f;->a()V

    :cond_1a
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/Launcher;->U:Ljava/util/Locale;

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->i:Landroid/view/LayoutInflater;

    invoke-static {}, Ljp/co/evangelion/nervhome/aw;->a()Ljp/co/evangelion/nervhome/aw;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/aw;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    invoke-static {p0}, Landroid/appwidget/AppWidgetManager;->getInstance(Landroid/content/Context;)Landroid/appwidget/AppWidgetManager;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->l:Landroid/appwidget/AppWidgetManager;

    new-instance v0, Ljp/co/evangelion/nervhome/ba;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/ba;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->startListening()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->y()V

    new-instance v4, Ljp/co/evangelion/nervhome/ap;

    invoke-direct {v4, v2}, Ljp/co/evangelion/nervhome/ap;-><init>(B)V

    :try_start_4a
    new-instance v0, Ljava/io/DataInputStream;

    const-string v5, "launcher.preferences"

    invoke-virtual {p0, v5}, Landroid/content/ContextWrapper;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_55
    .catch Ljava/io/FileNotFoundException; {:try_start_4a .. :try_end_55} :catch_3d2
    .catch Ljava/io/IOException; {:try_start_4a .. :try_end_55} :catch_3de
    .catchall {:try_start_4a .. :try_end_55} :catchall_3ea

    :try_start_55
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Ljp/co/evangelion/nervhome/ap;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    iput v5, v4, Ljp/co/evangelion/nervhome/ap;->b:I

    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v5

    iput v5, v4, Ljp/co/evangelion/nervhome/ap;->c:I
    :try_end_67
    .catch Ljava/io/FileNotFoundException; {:try_start_55 .. :try_end_67} :catch_446
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_67} :catch_444
    .catchall {:try_start_55 .. :try_end_67} :catchall_43f

    :try_start_67
    invoke-virtual {v0}, Ljava/io/FilterInputStream;->close()V
    :try_end_6a
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_6a} :catch_42b

    :cond_6a
    :goto_6a
    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget-object v5, v4, Ljp/co/evangelion/nervhome/ap;->a:Ljava/lang/String;

    iget-object v6, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    invoke-virtual {v6}, Ljava/util/Locale;->toString()Ljava/lang/String;

    move-result-object v6

    iget v7, v4, Ljp/co/evangelion/nervhome/ap;->b:I

    iget v8, v0, Landroid/content/res/Configuration;->mcc:I

    iget v9, v4, Ljp/co/evangelion/nervhome/ap;->c:I

    iget v10, v0, Landroid/content/res/Configuration;->mnc:I

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8c

    if-ne v8, v7, :cond_8c

    if-eq v10, v9, :cond_3f1

    :cond_8c
    move v0, v3

    :goto_8d
    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->A:Z

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->A:Z

    if-eqz v0, :cond_ba

    iput-object v6, v4, Ljp/co/evangelion/nervhome/ap;->a:Ljava/lang/String;

    iput v8, v4, Ljp/co/evangelion/nervhome/ap;->b:I

    iput v10, v4, Ljp/co/evangelion/nervhome/ap;->c:I

    :try_start_99
    new-instance v0, Ljava/io/DataOutputStream;

    const-string v5, "launcher.preferences"

    const/4 v6, 0x0

    invoke-virtual {p0, v5, v6}, Landroid/content/ContextWrapper;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object v5

    invoke-direct {v0, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_a5
    .catch Ljava/io/FileNotFoundException; {:try_start_99 .. :try_end_a5} :catch_3f4
    .catch Ljava/io/IOException; {:try_start_99 .. :try_end_a5} :catch_3ff
    .catchall {:try_start_99 .. :try_end_a5} :catchall_414

    :try_start_a5
    iget-object v1, v4, Ljp/co/evangelion/nervhome/ap;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeUTF(Ljava/lang/String;)V

    iget v1, v4, Ljp/co/evangelion/nervhome/ap;->b:I

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    iget v1, v4, Ljp/co/evangelion/nervhome/ap;->c:I

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    invoke-virtual {v0}, Ljava/io/DataOutputStream;->flush()V
    :try_end_b7
    .catch Ljava/io/FileNotFoundException; {:try_start_a5 .. :try_end_b7} :catch_43c
    .catch Ljava/io/IOException; {:try_start_a5 .. :try_end_b7} :catch_43a
    .catchall {:try_start_a5 .. :try_end_b7} :catchall_435

    :try_start_b7
    invoke-virtual {v0}, Ljava/io/FilterOutputStream;->close()V
    :try_end_ba
    .catch Ljava/io/IOException; {:try_start_b7 .. :try_end_ba} :catch_430

    :cond_ba
    :goto_ba
    const-string v0, "wallpaper"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/WallpaperManager;

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Display;->getWidth()I

    move-result v1

    invoke-virtual {v6}, Landroid/view/Display;->getHeight()I

    move-result v4

    if-ge v1, v4, :cond_41b

    move v5, v3

    :goto_d5
    if-eqz v5, :cond_41e

    invoke-virtual {v6}, Landroid/view/Display;->getWidth()I

    move-result v1

    move v4, v1

    :goto_dc
    if-eqz v5, :cond_425

    invoke-virtual {v6}, Landroid/view/Display;->getHeight()I

    move-result v1

    :goto_e2
    mul-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, v4, v1}, Landroid/app/WallpaperManager;->suggestDesiredDimensions(II)V

    const v0, 0x7f03000d

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    invoke-virtual {p0, v11}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/DragLayer;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->j:Ljp/co/evangelion/nervhome/DragLayer;

    const v0, 0x7f09001e

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/Workspace;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    new-instance v0, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervhome/extended/drawer/MagiDrawer;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    const v0, 0x7f090026

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/DeleteZone;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->I:Ljp/co/evangelion/nervhome/DeleteZone;

    const v0, 0x7f090022

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ActionButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervhome/w;->a(Ljp/co/evangelion/nervhome/r;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    invoke-interface {v0, p0}, Ljp/co/evangelion/nervhome/w;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    invoke-virtual {v4, p0}, Ljp/co/evangelion/nervhome/Workspace;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/r;)V

    invoke-virtual {v4, p0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->I:Ljp/co/evangelion/nervhome/DeleteZone;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/DeleteZone;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->I:Ljp/co/evangelion/nervhome/DeleteZone;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/DeleteZone;->a(Ljp/co/evangelion/nervhome/DragLayer;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    check-cast v0, Landroid/view/View;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Landroid/view/View;)V

    invoke-virtual {v1, v4}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/u;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->I:Ljp/co/evangelion/nervhome/DeleteZone;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    const v0, 0x7f090020

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ActionButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    const v4, 0x7f020006

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Ljp/co/evangelion/nervhome/ActionButton;->b(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    const v0, 0x7f090024

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ActionButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    const v4, 0x7f020007

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervhome/ActionButton;->a(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    const/4 v4, 0x2

    invoke-virtual {v0, v4}, Ljp/co/evangelion/nervhome/ActionButton;->b(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f090021

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ActionButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    const v0, 0x7f090023

    invoke-virtual {v1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/ActionButton;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/Launcher;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/DragLayer;->a(Ljp/co/evangelion/nervhome/s;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, p0}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/b;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/r;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/r;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/r;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/r;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/ActionButton;->a(Ljp/co/evangelion/nervhome/r;)V

    const v0, 0x7f09001f

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->H:Landroid/view/View;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusLeftId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusUpId(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v11}, Landroid/view/View;->setNextFocusLeftId(I)V

    const v0, 0x7f090025

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/DesktopIndicator;

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v3}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Bd.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->O:Landroid/graphics/Typeface;

    const v0, 0x7f09001d

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->W:Landroid/view/View;

    sget v1, Ljp/co/evangelion/nervhome/Launcher;->X:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->y()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setVisibility(I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ActionButton;->e()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    if-eqz v0, :cond_2c7

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->M:Ljp/co/evangelion/nervhome/DesktopIndicator;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/DesktopIndicator;->a()V

    :cond_2c7
    const v0, 0x7f09001b

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/selector/ScreenSelector;

    move-object v1, v0

    check-cast v1, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    iput-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    invoke-virtual {v1, p0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a(Ljp/co/evangelion/nervhome/selector/a;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/selector/ScreenSelector;)V

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.PACKAGE_ADDED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.PACKAGE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "package"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.EXTERNAL_APPLICATIONS_AVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    const-string v1, "android.intent.action.EXTERNAL_APPLICATIONS_UNAVAILABLE"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Landroid/content/ContextWrapper;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->g:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    sget-object v1, Ljp/co/evangelion/nervhome/LauncherProvider;->a:Landroid/net/Uri;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->h:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    iput-object p1, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->u:Landroid/os/Bundle;

    if-eqz v0, :cond_3b2

    const-string v1, "launcher.current_screen"

    invoke-virtual {v0, v1, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_34e

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v4, v1}, Ljp/co/evangelion/nervhome/Workspace;->b(I)V

    :cond_34e
    const-string v1, "launcher.add_screen"

    invoke-virtual {v0, v1, v12}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_39a

    new-instance v4, Ljp/co/evangelion/nervhome/i;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/i;-><init>()V

    iput-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-object v4, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iput-boolean v3, v4, Ljp/co/evangelion/nervhome/i;->g:Z

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->f:I

    const-string v1, "launcher.add_cellX"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->b:I

    const-string v1, "launcher.add_cellY"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->c:I

    const-string v1, "launcher.add_spanX"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->d:I

    const-string v1, "launcher.add_spanY"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    iput v1, v4, Ljp/co/evangelion/nervhome/i;->e:I

    const-string v1, "launcher.add_occupied_cells"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBooleanArray(Ljava/lang/String;)[Z

    move-result-object v1

    const-string v5, "launcher.add_countX"

    invoke-virtual {v0, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "launcher.add_countY"

    invoke-virtual {v0, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v4, v1, v5, v6}, Ljp/co/evangelion/nervhome/i;->a([ZII)V

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    :cond_39a
    const-string v1, "launcher.rename_folder"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_3b2

    const-string v1, "launcher.rename_folder_id"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    sget-object v4, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v4, p0, v0, v1}, Ljp/co/evangelion/nervhome/be;->b(Landroid/content/Context;J)Ljp/co/evangelion/nervhome/ac;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    iput-boolean v3, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    :cond_3b2
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    if-nez v0, :cond_3b9

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->t()V

    :cond_3b9
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-static {v0, v2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "screen_stereo"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    return-void

    :catch_3d2
    move-exception v0

    move-object v0, v1

    :goto_3d4
    if-eqz v0, :cond_6a

    :try_start_3d6
    invoke-virtual {v0}, Ljava/io/FilterInputStream;->close()V
    :try_end_3d9
    .catch Ljava/io/IOException; {:try_start_3d6 .. :try_end_3d9} :catch_3db

    goto/16 :goto_6a

    :catch_3db
    move-exception v0

    goto/16 :goto_6a

    :catch_3de
    move-exception v0

    move-object v0, v1

    :goto_3e0
    if-eqz v0, :cond_6a

    :try_start_3e2
    invoke-virtual {v0}, Ljava/io/FilterInputStream;->close()V
    :try_end_3e5
    .catch Ljava/io/IOException; {:try_start_3e2 .. :try_end_3e5} :catch_3e7

    goto/16 :goto_6a

    :catch_3e7
    move-exception v0

    goto/16 :goto_6a

    :catchall_3ea
    move-exception v0

    :goto_3eb
    if-eqz v1, :cond_3f0

    :try_start_3ed
    invoke-virtual {v1}, Ljava/io/FilterInputStream;->close()V
    :try_end_3f0
    .catch Ljava/io/IOException; {:try_start_3ed .. :try_end_3f0} :catch_42e

    :cond_3f0
    :goto_3f0
    throw v0

    :cond_3f1
    move v0, v2

    goto/16 :goto_8d

    :catch_3f4
    move-exception v0

    :goto_3f5
    if-eqz v1, :cond_ba

    :try_start_3f7
    invoke-virtual {v1}, Ljava/io/FilterOutputStream;->close()V
    :try_end_3fa
    .catch Ljava/io/IOException; {:try_start_3f7 .. :try_end_3fa} :catch_3fc

    goto/16 :goto_ba

    :catch_3fc
    move-exception v0

    goto/16 :goto_ba

    :catch_3ff
    move-exception v0

    move-object v0, v1

    :goto_401
    :try_start_401
    const-string v1, "launcher.preferences"

    invoke-virtual {p0, v1}, Landroid/content/ContextWrapper;->getFileStreamPath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_40a
    .catchall {:try_start_401 .. :try_end_40a} :catchall_435

    if-eqz v0, :cond_ba

    :try_start_40c
    invoke-virtual {v0}, Ljava/io/FilterOutputStream;->close()V
    :try_end_40f
    .catch Ljava/io/IOException; {:try_start_40c .. :try_end_40f} :catch_411

    goto/16 :goto_ba

    :catch_411
    move-exception v0

    goto/16 :goto_ba

    :catchall_414
    move-exception v0

    :goto_415
    if-eqz v1, :cond_41a

    :try_start_417
    invoke-virtual {v1}, Ljava/io/FilterOutputStream;->close()V
    :try_end_41a
    .catch Ljava/io/IOException; {:try_start_417 .. :try_end_41a} :catch_433

    :cond_41a
    :goto_41a
    throw v0

    :cond_41b
    move v5, v2

    goto/16 :goto_d5

    :cond_41e
    invoke-virtual {v6}, Landroid/view/Display;->getHeight()I

    move-result v1

    move v4, v1

    goto/16 :goto_dc

    :cond_425
    invoke-virtual {v6}, Landroid/view/Display;->getWidth()I

    move-result v1

    goto/16 :goto_e2

    :catch_42b
    move-exception v0

    goto/16 :goto_6a

    :catch_42e
    move-exception v1

    goto :goto_3f0

    :catch_430
    move-exception v0

    goto/16 :goto_ba

    :catch_433
    move-exception v1

    goto :goto_41a

    :catchall_435
    move-exception v1

    move-object v13, v1

    move-object v1, v0

    move-object v0, v13

    goto :goto_415

    :catch_43a
    move-exception v1

    goto :goto_401

    :catch_43c
    move-exception v1

    move-object v1, v0

    goto :goto_3f5

    :catchall_43f
    move-exception v1

    move-object v13, v1

    move-object v1, v0

    move-object v0, v13

    goto :goto_3eb

    :catch_444
    move-exception v5

    goto :goto_3e0

    :catch_446
    move-exception v5

    goto :goto_3d4
.end method

.method protected final onCreateDialog(I)Landroid/app/Dialog;
    .registers 4

    const/4 v1, 0x0

    packed-switch p1, :pswitch_data_1e

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    :goto_8
    return-object v0

    :pswitch_9
    new-instance v0, Ljp/co/evangelion/nervhome/ak;

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/ak;-><init>(Ljp/co/evangelion/nervhome/Launcher;B)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/ak;->a()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_8

    :pswitch_13
    new-instance v0, Ljp/co/evangelion/nervhome/aq;

    invoke-direct {v0, p0, v1}, Ljp/co/evangelion/nervhome/aq;-><init>(Ljp/co/evangelion/nervhome/Launcher;B)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/aq;->a()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_8

    nop

    :pswitch_data_1e
    .packed-switch 0x1
        :pswitch_9
        :pswitch_13
    .end packed-switch
.end method

.method public final onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 9

    const/high16 v6, 0x10200000

    const/4 v1, 0x1

    const/4 v5, 0x2

    const/4 v0, 0x0

    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-eqz v2, :cond_e

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->B:Landroid/os/Bundle;

    if-nez v2, :cond_e

    :goto_d
    return v0

    :cond_e
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    const v2, 0x7f080026

    invoke-interface {p1, v1, v5, v0, v2}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    const v3, 0x7f020075

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v3, 0x41

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x3

    const v3, 0x7f080029

    invoke-interface {p1, v5, v2, v0, v3}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    const v3, 0x7f020077

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v3, 0x57

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    const/4 v2, 0x4

    const v3, 0x7f080116

    invoke-interface {p1, v5, v2, v0, v3}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v2

    const v3, 0x7f020074

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v2

    const/16 v3, 0x45

    invoke-interface {v2, v3}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.settings.SETTINGS"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v3, 0x5

    const v4, 0x7f08002b

    invoke-interface {p1, v5, v3, v0, v4}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v3

    const v4, 0x7f020076

    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v3

    const/16 v4, 0x50

    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setAlphabeticShortcut(C)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.BROWSABLE"

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "http://www.evangelion.co.jp/nerv_keitai/help/"

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    invoke-virtual {v2, v6}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const/4 v3, 0x7

    const v4, 0x7f08011e

    invoke-interface {p1, v5, v3, v0, v4}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v3

    const v4, 0x7f0200a3

    invoke-interface {v3, v4}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3, v2}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;

    const/4 v2, 0x6

    const v3, 0x7f080118

    invoke-interface {p1, v5, v2, v0, v3}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    const v2, 0x7f02008f

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move v0, v1

    goto/16 :goto_d
.end method

.method public final onDestroy()V
    .registers 4

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->w:Z

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    :try_start_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->m:Ljp/co/evangelion/nervhome/ba;

    invoke-virtual {v0}, Landroid/appwidget/AppWidgetHost;->stopListening()V
    :try_end_b
    .catch Ljava/lang/NullPointerException; {:try_start_6 .. :try_end_b} :catch_50

    :goto_b
    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/method/TextKeyListener;->release()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljp/co/evangelion/nervhome/w;->a(Ljp/co/evangelion/nervhome/f;)V

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/be;->c()V

    sget-object v0, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/be;->a()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->x()V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->g:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->h:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->d:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->e:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->f:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Landroid/content/ContextWrapper;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Lmobi/intuitit/android/widget/WidgetSpace;->E()V

    return-void

    :catch_50
    move-exception v0

    const-string v1, "MAGI"

    const-string v2, "problem while stopping AppWidgetHost during Launcher destruction"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_b
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 7

    const/4 v1, 0x1

    const/16 v0, 0x52

    if-ne p1, v0, :cond_d

    invoke-virtual {p2}, Landroid/view/KeyEvent;->isLongPress()Z

    move-result v0

    if-eqz v0, :cond_d

    move v0, v1

    :goto_c
    return v0

    :cond_d
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v2

    if-nez v2, :cond_48

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->isFullscreenMode()Z

    move-result v0

    if-nez v0, :cond_46

    :goto_21
    if-eqz v1, :cond_48

    const/16 v0, 0x42

    if-eq p1, v0, :cond_48

    invoke-static {}, Landroid/text/method/TextKeyListener;->getInstance()Landroid/text/method/TextKeyListener;

    move-result-object v0

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0, v1, v3, p1, p2}, Landroid/text/method/TextKeyListener;->onKeyDown(Landroid/view/View;Landroid/text/Editable;ILandroid/view/KeyEvent;)Z

    move-result v0

    if-eqz v0, :cond_48

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    if-eqz v0, :cond_48

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_48

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->onSearchRequested()Z

    move-result v0

    goto :goto_c

    :cond_46
    const/4 v1, 0x0

    goto :goto_21

    :cond_48
    move v0, v2

    goto :goto_c
.end method

.method public final onLongClick(Landroid/view/View;)Z
    .registers 5

    const/4 v1, 0x1

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->t:Z

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    :goto_6
    return v0

    :cond_7
    instance-of v0, p1, Ljp/co/evangelion/nervhome/CellLayout;

    if-nez v0, :cond_41

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    :goto_11
    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/i;

    if-nez v0, :cond_1b

    move v0, v1

    goto :goto_6

    :cond_1b
    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Workspace;->p()Z

    move-result v2

    if-eqz v2, :cond_33

    iget-object v2, v0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    if-nez v2, :cond_35

    iget-boolean v2, v0, Ljp/co/evangelion/nervhome/i;->g:Z

    if-eqz v2, :cond_33

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2}, Ljp/co/evangelion/nervhome/Workspace;->q()V

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/i;)V

    :cond_33
    :goto_33
    move v0, v1

    goto :goto_6

    :cond_35
    iget-object v2, v0, Ljp/co/evangelion/nervhome/i;->a:Landroid/view/View;

    instance-of v2, v2, Ljp/co/evangelion/nervhome/Folder;

    if-nez v2, :cond_33

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v2, v0}, Ljp/co/evangelion/nervhome/Workspace;->a(Ljp/co/evangelion/nervhome/i;)V

    goto :goto_33

    :cond_41
    move-object v0, p1

    goto :goto_11
.end method

.method protected final onNewIntent(Landroid/content/Intent;)V
    .registers 6

    const/high16 v3, 0x400000

    const/4 v2, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_51

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->c()V

    invoke-virtual {p0}, Ljp/co/evangelion/nervhome/Launcher;->r()V

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->x:Z

    invoke-virtual {p1}, Landroid/content/Intent;->getFlags()I

    move-result v0

    and-int/2addr v0, v3

    if-eq v0, v3, :cond_52

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-nez v0, :cond_2e

    invoke-virtual {p0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-virtual {p0, v2}, Ljp/co/evangelion/nervhome/Launcher;->b(I)V

    :cond_2e
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->peekDecorView()Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_51

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v0

    if-eqz v0, :cond_51

    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_51
    :goto_51
    return-void

    :cond_52
    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    goto :goto_51
.end method

.method public final onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 9

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    packed-switch v0, :pswitch_data_8e

    :pswitch_9
    invoke-super {p0, p1}, Landroid/app/Activity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result v1

    :goto_d
    return v1

    :pswitch_e
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->o:Ljp/co/evangelion/nervhome/i;

    invoke-direct {p0, v0}, Ljp/co/evangelion/nervhome/Launcher;->b(Ljp/co/evangelion/nervhome/i;)V

    goto :goto_d

    :pswitch_14
    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.SET_WALLPAPER"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const v3, 0x7f08000e

    invoke-virtual {p0, v3}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v3

    const-string v0, "wallpaper"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/WallpaperManager;

    invoke-virtual {v0}, Landroid/app/WallpaperManager;->getWallpaperInfo()Landroid/app/WallpaperInfo;

    move-result-object v0

    if-eqz v0, :cond_5a

    invoke-virtual {v0}, Landroid/app/WallpaperInfo;->getSettingsActivity()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5a

    new-instance v4, Landroid/content/pm/LabeledIntent;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getPackageName()Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f080012

    invoke-direct {v4, v5, v6, v2}, Landroid/content/pm/LabeledIntent;-><init>(Ljava/lang/String;II)V

    invoke-virtual {v0}, Landroid/app/WallpaperInfo;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0}, Landroid/app/WallpaperInfo;->getSettingsActivity()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.INITIAL_INTENTS"

    new-array v5, v1, [Landroid/content/Intent;

    aput-object v4, v5, v2

    invoke-virtual {v3, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Landroid/os/Parcelable;)Landroid/content/Intent;

    :cond_5a
    invoke-virtual {p0, v3}, Ljp/co/evangelion/nervhome/Launcher;->startActivity(Landroid/content/Intent;)V

    goto :goto_d

    :pswitch_5e
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    if-nez v0, :cond_7f

    move v0, v1

    :goto_67
    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "screen_stereo"

    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->Y:Z

    invoke-virtual {v0, v2}, Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;->a(Z)V

    goto :goto_d

    :cond_7f
    move v0, v2

    goto :goto_67

    :pswitch_81
    new-instance v0, Landroid/content/Intent;

    const-class v2, Ljp/co/evangelion/nervhome/LicenseActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v2, 0xe

    invoke-virtual {p0, v0, v2}, Ljp/co/evangelion/nervhome/Launcher;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_d

    :pswitch_data_8e
    .packed-switch 0x2
        :pswitch_e
        :pswitch_14
        :pswitch_5e
        :pswitch_9
        :pswitch_81
    .end packed-switch
.end method

.method protected final onPause()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->z()V

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->u()V

    return-void
.end method

.method protected final onPrepareDialog(ILandroid/app/Dialog;)V
    .registers 6

    packed-switch p1, :pswitch_data_22

    :cond_3
    :goto_3
    :pswitch_3
    return-void

    :pswitch_4
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    if-eqz v0, :cond_3

    const v0, 0x7f09002d

    invoke-virtual {p2, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    iget-object v1, v1, Ljp/co/evangelion/nervhome/ac;->b:Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x0

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/EditText;->setSelection(II)V

    goto :goto_3

    nop

    :pswitch_data_22
    .packed-switch 0x1
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public final onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .registers 7

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    if-eqz v0, :cond_4e

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_4c

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V

    move v0, v1

    :goto_17
    const/4 v3, 0x0

    iput-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    :goto_1a
    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v3}, Ljp/co/evangelion/nervhome/Workspace;->m()Ljp/co/evangelion/nervhome/i;

    move-result-object v3

    iput-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->o:Ljp/co/evangelion/nervhome/i;

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->o:Ljp/co/evangelion/nervhome/i;

    if-eqz v3, :cond_4a

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->o:Ljp/co/evangelion/nervhome/i;

    iget-boolean v3, v3, Ljp/co/evangelion/nervhome/i;->g:Z

    if-eqz v3, :cond_4a

    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-nez v3, :cond_4a

    iget-boolean v3, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    if-nez v3, :cond_4a

    if-nez v0, :cond_4a

    move v3, v1

    :goto_37
    invoke-interface {p1, v1, v3}, Landroid/view/Menu;->setGroupVisible(IZ)V

    const/4 v3, 0x2

    iget-boolean v4, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-nez v4, :cond_46

    iget-boolean v4, p0, Ljp/co/evangelion/nervhome/Launcher;->Q:Z

    if-nez v4, :cond_46

    if-nez v0, :cond_46

    move v2, v1

    :cond_46
    invoke-interface {p1, v3, v2}, Landroid/view/Menu;->setGroupVisible(IZ)V

    return v1

    :cond_4a
    move v3, v2

    goto :goto_37

    :cond_4c
    move v0, v2

    goto :goto_17

    :cond_4e
    move v0, v2

    goto :goto_1a
.end method

.method protected final onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 6

    const/4 v0, -0x1

    const-string v1, "android:viewHierarchyState"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    const/4 v1, 0x0

    if-eqz v2, :cond_20

    const-string v1, "android:views"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getSparseParcelableArray(Ljava/lang/String;)Landroid/util/SparseArray;

    move-result-object v1

    const-string v3, "android:views"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    const-string v3, "android:focusedViewId"

    invoke-virtual {v2, v3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    const-string v3, "android:focusedViewId"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_20
    invoke-super {p0, p1}, Landroid/app/Activity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    if-eqz v2, :cond_34

    const-string v3, "android:views"

    invoke-virtual {v2, v3, v1}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    const-string v1, "android:focusedViewId"

    invoke-virtual {v2, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v0, "android:Panels"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_34
    iput-object p1, p0, Ljp/co/evangelion/nervhome/Launcher;->B:Landroid/os/Bundle;

    return-void
.end method

.method protected final onResume()V
    .registers 4

    const/4 v2, 0x0

    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->T:Z

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->C()Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->s:Ljp/co/evangelion/nervhome/w;

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->y:Z

    if-eqz v0, :cond_16

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->t()V

    :cond_16
    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->x:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    new-instance v1, Ljp/co/evangelion/nervhome/ae;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervhome/ae;-><init>(Ljp/co/evangelion/nervhome/Launcher;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_24
    iput-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->x:Z

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->h()V

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->R:Z

    if-eqz v0, :cond_32

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->u()V

    :cond_32
    return-void
.end method

.method public final onRetainNonConfigurationInstance()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    if-eqz v0, :cond_9

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->C:Ljp/co/evangelion/nervhome/an;

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/nervhome/an;->a:Z

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method protected final onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 11

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/app/Activity;->closeOptionsMenu()V

    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string v0, "launcher.current_screen"

    iget-object v3, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v3}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v3

    invoke-virtual {p1, v0, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    if-eqz v0, :cond_43

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->j()Ljava/util/ArrayList;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_43

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-array v6, v5, [J

    move v3, v2

    :goto_2a
    if-ge v3, v5, :cond_3e

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/Folder;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Folder;->d()Ljp/co/evangelion/nervhome/ac;

    move-result-object v0

    iget-wide v7, v0, Ljp/co/evangelion/nervhome/ad;->l:J

    aput-wide v7, v6, v3

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2a

    :cond_3e
    const-string v0, "launcher.user_folder"

    invoke-virtual {p1, v0, v6}, Landroid/os/Bundle;->putLongArray(Ljava/lang/String;[J)V

    :cond_43
    invoke-virtual {p0}, Landroid/app/Activity;->getChangingConfigurations()I

    move-result v0

    if-eqz v0, :cond_c4

    move v0, v1

    :goto_4a
    iget-boolean v2, p0, Ljp/co/evangelion/nervhome/Launcher;->J:Z

    if-eqz v2, :cond_55

    if-eqz v0, :cond_55

    const-string v0, "launcher.all_apps_folder"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_55
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    if-eqz v0, :cond_ad

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-boolean v0, v0, Ljp/co/evangelion/nervhome/i;->g:Z

    if-eqz v0, :cond_ad

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    if-eqz v0, :cond_ad

    iget-object v2, p0, Ljp/co/evangelion/nervhome/Launcher;->n:Ljp/co/evangelion/nervhome/i;

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget v3, v2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {v0, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervhome/CellLayout;

    const-string v3, "launcher.add_screen"

    iget v4, v2, Ljp/co/evangelion/nervhome/i;->f:I

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v3, "launcher.add_cellX"

    iget v4, v2, Ljp/co/evangelion/nervhome/i;->b:I

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v3, "launcher.add_cellY"

    iget v4, v2, Ljp/co/evangelion/nervhome/i;->c:I

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v3, "launcher.add_spanX"

    iget v4, v2, Ljp/co/evangelion/nervhome/i;->d:I

    invoke-virtual {p1, v3, v4}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v3, "launcher.add_spanY"

    iget v2, v2, Ljp/co/evangelion/nervhome/i;->e:I

    invoke-virtual {p1, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "launcher.add_countX"

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->a()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "launcher.add_countY"

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->b()I

    move-result v3

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string v2, "launcher.add_occupied_cells"

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/CellLayout;->c()[Z

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putBooleanArray(Ljava/lang/String;[Z)V

    :cond_ad
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    if-eqz v0, :cond_c3

    iget-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    if-eqz v0, :cond_c3

    const-string v0, "launcher.rename_folder"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    const-string v0, "launcher.rename_folder_id"

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->q:Ljp/co/evangelion/nervhome/ac;

    iget-wide v1, v1, Ljp/co/evangelion/nervhome/ad;->l:J

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Bundle;->putLong(Ljava/lang/String;J)V

    :cond_c3
    return-void

    :cond_c4
    move v0, v2

    goto :goto_4a
.end method

.method public final onSearchRequested()Z
    .registers 4

    const/4 v2, 0x0

    const/4 v1, 0x1

    const/4 v0, 0x0

    invoke-virtual {p0, v2, v0, v2, v1}, Ljp/co/evangelion/nervhome/Launcher;->startSearch(Ljava/lang/String;ZLandroid/os/Bundle;Z)V

    return v1
.end method

.method protected final onStart()V
    .registers 2

    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->B()V

    return-void
.end method

.method protected final onStop()V
    .registers 1

    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    return-void
.end method

.method public final onWindowFocusChanged(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->S:Z

    return-void
.end method

.method public final p()Z
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    :goto_5
    return v0

    :cond_6
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->P:Ljp/co/evangelion/nervhome/selector/StereoScreenSelector;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/selector/ScreenSelector;->a()Z

    move-result v0

    goto :goto_5
.end method

.method public final previousScreen(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/Workspace;->d()V

    return-void
.end method

.method public final q()V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1}, Ljp/co/evangelion/nervhome/Workspace;->l()I

    move-result v1

    invoke-virtual {v0, v1}, Ljp/co/evangelion/nervhome/Workspace;->d(I)V

    return-void
.end method

.method final r()V
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    if-eqz v0, :cond_14

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_11

    :try_start_c
    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    invoke-virtual {v0}, Landroid/widget/PopupWindow;->dismiss()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_11} :catch_15

    :cond_11
    :goto_11
    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->V:Ljp/co/evangelion/nervhome/extended/a;

    :cond_14
    return-void

    :catch_15
    move-exception v0

    goto :goto_11
.end method

.method public final startActivity(Landroid/content/Intent;)V
    .registers 6
    invoke-static {p1}, Ljp/co/evangelion/nervhome/PortFix;->fix(Landroid/content/Intent;)Landroid/content/Intent;
    move-result-object p1

    const v3, 0x7f080011

    const/4 v2, 0x0

    invoke-virtual {p1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;

    move-result-object v0

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_39

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_39

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->k:Ljp/co/evangelion/nervhome/Workspace;

    invoke-virtual {v1, v0}, Ljp/co/evangelion/nervhome/Workspace;->c(Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->r:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->D:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->E:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->F:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    iget-object v1, p0, Ljp/co/evangelion/nervhome/Launcher;->G:Ljp/co/evangelion/nervhome/ActionButton;

    invoke-static {v1, v0}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/view/View;Ljava/lang/String;)V

    sget-object v1, Ljp/co/evangelion/nervhome/Launcher;->a:Ljp/co/evangelion/nervhome/be;

    invoke-virtual {v1, p0, v0}, Ljp/co/evangelion/nervhome/be;->e(Ljp/co/evangelion/nervhome/Launcher;Ljava/lang/String;)V

    :cond_39
    :try_start_39
    invoke-super {p0, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_3c
    .catch Landroid/content/ActivityNotFoundException; {:try_start_39 .. :try_end_3c} :catch_3d
    .catch Ljava/lang/SecurityException; {:try_start_39 .. :try_end_3c} :catch_46

    :goto_3c
    return-void

    :catch_3d
    move-exception v0

    invoke-static {p0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_3c

    :catch_46
    move-exception v0

    invoke-static {p0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    const-string v1, "MAGI"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Launcher does not have the permission to launch "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_3c
.end method

.method public final startActivityForResult(Landroid/content/Intent;I)V
    .registers 5

    if-nez p1, :cond_3

    :goto_2
    return-void

    :cond_3
    const/16 v0, 0xb

    if-eq p2, v0, :cond_16

    const-string v0, "jp.co.evangelion.nervhome.action.launcheraction"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    :cond_16
    if-ltz p2, :cond_1b

    const/4 v0, 0x1

    iput-boolean v0, p0, Ljp/co/evangelion/nervhome/Launcher;->z:Z

    :cond_1b
    :try_start_1b
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1e} :catch_1f

    goto :goto_2

    :catch_1f
    move-exception v0

    const v0, 0x7f080011

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    goto :goto_2
.end method

.method public final startSearch(Ljava/lang/String;ZLandroid/os/Bundle;Z)V
    .registers 11

    invoke-direct {p0}, Ljp/co/evangelion/nervhome/Launcher;->w()V

    if-nez p1, :cond_3d

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clear()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->clearSpans()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/Launcher;->v:Landroid/text/SpannableStringBuilder;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;I)V

    :goto_1b
    if-nez p3, :cond_3b

    new-instance v4, Landroid/os/Bundle;

    invoke-direct {v4}, Landroid/os/Bundle;-><init>()V

    const-string v0, "source"

    const-string v2, "launcher-search"

    invoke-virtual {v4, v0, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :goto_29
    const-string v0, "search"

    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/SearchManager;

    invoke-virtual {p0}, Landroid/app/Activity;->getComponentName()Landroid/content/ComponentName;

    move-result-object v3

    move v2, p2

    move v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/app/SearchManager;->startSearch(Ljava/lang/String;ZLandroid/content/ComponentName;Landroid/os/Bundle;Z)V

    return-void

    :cond_3b
    move-object v4, p3

    goto :goto_29

    :cond_3d
    move-object v1, p1

    goto :goto_1b
.end method
