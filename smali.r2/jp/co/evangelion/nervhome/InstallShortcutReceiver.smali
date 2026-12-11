.class public Ljp/co/evangelion/nervhome/InstallShortcutReceiver;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field private final a:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    const/4 v0, 0x2

    new-array v0, v0, [I

    iput-object v0, p0, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a:[I

    return-void
.end method

.method private a(Landroid/content/Context;Landroid/content/Intent;I)Z
    .registers 10

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v0, "android.intent.extra.shortcut.NAME"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a:[I

    invoke-static {p1, v0, p3}, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a(Landroid/content/Context;[II)Z

    move-result v0

    if-eqz v0, :cond_6e

    new-instance v4, Ljp/co/evangelion/nervhome/i;

    invoke-direct {v4}, Ljp/co/evangelion/nervhome/i;-><init>()V

    iget-object v0, p0, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a:[I

    aget v0, v0, v2

    iput v0, v4, Ljp/co/evangelion/nervhome/i;->b:I

    iget-object v0, p0, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a:[I

    aget v0, v0, v1

    iput v0, v4, Ljp/co/evangelion/nervhome/i;->c:I

    iput p3, v4, Ljp/co/evangelion/nervhome/i;->f:I

    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_36

    const-string v5, "android.intent.action.VIEW"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :cond_36
    const-string v5, "duplicate"

    invoke-virtual {p2, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_44

    invoke-static {p1, v3, v0}, Ljp/co/evangelion/nervhome/be;->a(Landroid/content/Context;Ljava/lang/String;Landroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_5b

    :cond_44
    invoke-static {p1, p2, v4, v1}, Ljp/co/evangelion/nervhome/Launcher;->a(Landroid/content/Context;Landroid/content/Intent;Ljp/co/evangelion/nervhome/i;Z)Ljp/co/evangelion/nervhome/e;

    const v0, 0x7f080021

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-virtual {p1, v0, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_59
    move v0, v1

    :goto_5a
    return v0

    :cond_5b
    const v0, 0x7f080023

    new-array v4, v1, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-virtual {p1, v0, v4}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_59

    :cond_6e
    const v0, 0x7f080020

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    move v0, v2

    goto :goto_5a
.end method

.method private static a(Landroid/content/Context;[II)Z
    .registers 17

    const/4 v0, 0x4

    const/4 v1, 0x4

    filled-new-array {v0, v1}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    move-object v6, v0

    check-cast v6, [[Z

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Ljp/co/evangelion/nervhome/bo;->a:Landroid/net/Uri;

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "cellX"

    aput-object v4, v2, v3

    const/4 v3, 0x1

    const-string v4, "cellY"

    aput-object v4, v2, v3

    const/4 v3, 0x2

    const-string v4, "spanX"

    aput-object v4, v2, v3

    const/4 v3, 0x3

    const-string v4, "spanY"

    aput-object v4, v2, v3

    const-string v3, "screen=?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static/range {p2 .. p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v5

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    const-string v0, "cellX"

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    const-string v0, "cellY"

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    const-string v0, "spanX"

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    const-string v0, "spanY"

    invoke-interface {v4, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    :cond_55
    :try_start_55
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_87

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v1

    invoke-interface {v4, v8}, Landroid/database/Cursor;->getInt(I)I

    move-result v10

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getInt(I)I

    move-result v11

    move v2, v3

    :goto_6c
    add-int v0, v3, v10

    if-ge v2, v0, :cond_55

    const/4 v0, 0x4

    if-ge v2, v0, :cond_55

    move v0, v1

    :goto_74
    add-int v12, v1, v11

    if-ge v0, v12, :cond_83

    const/4 v12, 0x4

    if-ge v0, v12, :cond_83

    aget-object v12, v6, v2

    const/4 v13, 0x1

    aput-boolean v13, v12, v0
    :try_end_80
    .catch Ljava/lang/Exception; {:try_start_55 .. :try_end_80} :catch_8f
    .catchall {:try_start_55 .. :try_end_80} :catchall_95

    add-int/lit8 v0, v0, 0x1

    goto :goto_74

    :cond_83
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_6c

    :cond_87
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    invoke-static {p1, v6}, Ljp/co/evangelion/nervhome/CellLayout;->a([I[[Z)Z

    move-result v0

    :goto_8e
    return v0

    :catch_8f
    move-exception v0

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    const/4 v0, 0x0

    goto :goto_8e

    :catchall_95
    move-exception v0

    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    throw v0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 6

    const-string v0, "com.android.launcher.action.INSTALL_SHORTCUT"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    :cond_c
    return-void

    :cond_d
    invoke-static {}, Ljp/co/evangelion/nervhome/Launcher;->a()I

    move-result v1

    invoke-direct {p0, p1, p2, v1}, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a(Landroid/content/Context;Landroid/content/Intent;I)Z

    move-result v0

    if-nez v0, :cond_c

    const/4 v0, 0x0

    :goto_18
    const/4 v2, 0x7

    if-ge v0, v2, :cond_c

    if-eq v0, v1, :cond_23

    invoke-direct {p0, p1, p2, v0}, Ljp/co/evangelion/nervhome/InstallShortcutReceiver;->a(Landroid/content/Context;Landroid/content/Intent;I)Z

    move-result v2

    if-nez v2, :cond_c

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_18
.end method
