.class public final Ljp/co/evangelion/nervagentapps/a/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Landroid/graphics/Typeface;

.field public static final b:Landroid/graphics/Typeface;

.field public static final c:Landroid/graphics/Typeface;

.field public static final d:Landroid/graphics/Typeface;

.field public static final e:Landroid/graphics/Typeface;

.field public static final f:Landroid/graphics/Typeface;

.field public static final g:Landroid/graphics/Typeface;

.field public static final h:Landroid/graphics/Typeface;

.field public static final i:Landroid/graphics/Typeface;

.field public static final j:Landroid/graphics/Typeface;

.field public static final k:Landroid/graphics/Typeface;

.field private static l:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v2, 0x0

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->l:Landroid/graphics/Typeface;

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->a:Landroid/graphics/Typeface;

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->b:Landroid/graphics/Typeface;

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->c:Landroid/graphics/Typeface;

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->d:Landroid/graphics/Typeface;

    const-string v0, "SH-LCMincho-MP"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->e:Landroid/graphics/Typeface;

    const-string v0, "SH-LCMincho-MP"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->f:Landroid/graphics/Typeface;

    sput-object v2, Ljp/co/evangelion/nervagentapps/a/c;->g:Landroid/graphics/Typeface;

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/c;->a:Landroid/graphics/Typeface;

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->h:Landroid/graphics/Typeface;

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/c;->e:Landroid/graphics/Typeface;

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->i:Landroid/graphics/Typeface;

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/c;->f:Landroid/graphics/Typeface;

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->j:Landroid/graphics/Typeface;

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/c;->e:Landroid/graphics/Typeface;

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->k:Landroid/graphics/Typeface;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 4

    const/4 v2, 0x0

    sget-object v0, Ljp/co/evangelion/nervagentapps/a/c;->l:Landroid/graphics/Typeface;

    if-nez v0, :cond_18

    :try_start_5
    const-string v0, "jp.co.evangelion.nervhome"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->createPackageContext(Ljava/lang/String;I)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "HelveticaNeueLTPro-Bd.otf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->l:Landroid/graphics/Typeface;
    :try_end_18
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_5 .. :try_end_18} :catch_19

    :cond_18
    :goto_18
    return-void

    :catch_19
    move-exception v0

    invoke-static {v2}, Landroid/graphics/Typeface;->defaultFromStyle(I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervagentapps/a/c;->l:Landroid/graphics/Typeface;

    goto :goto_18
.end method
