.class public final Ljp/co/evangelion/nervagentapps/c/w;
.super Landroid/app/Dialog;


# static fields
.field private static synthetic c:[I


# instance fields
.field private a:Ljp/co/evangelion/nervagentapps/c/q;

.field private b:Ljp/co/evangelion/nervagentapps/f/a/d;


# direct methods
.method public constructor <init>(Ljp/co/evangelion/nervagentapps/b;)V
    .registers 4

    invoke-interface {p1}, Ljp/co/evangelion/nervagentapps/b;->a()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x7f090000

    invoke-direct {p0, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/c/w;->a:Ljp/co/evangelion/nervagentapps/c/q;

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v0, 0x7f030008

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setContentView(I)V

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/w;)Ljp/co/evangelion/nervagentapps/c/q;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/w;->a:Ljp/co/evangelion/nervagentapps/c/q;

    return-object v0
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/c/w;Ljp/co/evangelion/nervagentapps/f/a/d;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/w;->b:Ljp/co/evangelion/nervagentapps/f/a/d;

    return-void
.end method

.method private static synthetic b()[I
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/c/w;->c:[I

    if-eqz v0, :cond_5

    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/a/d;->values()[Ljp/co/evangelion/nervagentapps/f/a/d;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/d;->a:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_44

    :goto_15
    :try_start_15
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/d;->b:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_42

    :goto_1e
    :try_start_1e
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/d;->e:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_27
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_27} :catch_40

    :goto_27
    :try_start_27
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/d;->c:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_30
    .catch Ljava/lang/NoSuchFieldError; {:try_start_27 .. :try_end_30} :catch_3e

    :goto_30
    :try_start_30
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/d;->d:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_39
    .catch Ljava/lang/NoSuchFieldError; {:try_start_30 .. :try_end_39} :catch_3c

    :goto_39
    sput-object v0, Ljp/co/evangelion/nervagentapps/c/w;->c:[I

    goto :goto_4

    :catch_3c
    move-exception v1

    goto :goto_39

    :catch_3e
    move-exception v1

    goto :goto_30

    :catch_40
    move-exception v1

    goto :goto_27

    :catch_42
    move-exception v1

    goto :goto_1e

    :catch_44
    move-exception v1

    goto :goto_15
.end method


# virtual methods
.method public final a()Ljp/co/evangelion/nervagentapps/f/a/d;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/c/w;->b:Ljp/co/evangelion/nervagentapps/f/a/d;

    return-object v0
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/c/q;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/w;->a:Ljp/co/evangelion/nervagentapps/c/q;

    return-void
.end method

.method public final a(Ljp/co/evangelion/nervagentapps/f/a/d;)V
    .registers 4

    invoke-virtual {p0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    :cond_9
    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/c/w;->b:Ljp/co/evangelion/nervagentapps/f/a/d;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/c/w;->b()[I

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    aget v0, v0, v1

    packed-switch v0, :pswitch_data_6e

    :pswitch_18
    const v0, 0x7f070096

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    :goto_21
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    const v0, 0x7f07007c

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/x;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/c/x;-><init>(Ljp/co/evangelion/nervagentapps/c/w;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f07007d

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Ljp/co/evangelion/nervagentapps/c/y;

    invoke-direct {v1, p0}, Ljp/co/evangelion/nervagentapps/c/y;-><init>(Ljp/co/evangelion/nervagentapps/c/w;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Ljp/co/evangelion/nervagentapps/c/z;

    invoke-direct {v0, p0}, Ljp/co/evangelion/nervagentapps/c/z;-><init>(Ljp/co/evangelion/nervagentapps/c/w;)V

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->setOnCancelListener(Landroid/content/DialogInterface$OnCancelListener;)V

    invoke-virtual {p0}, Landroid/app/Dialog;->show()V

    return-void

    :pswitch_4f
    const v0, 0x7f070095

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    goto :goto_21

    :pswitch_59
    const v0, 0x7f070097

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    goto :goto_21

    :pswitch_63
    const v0, 0x7f070098

    invoke-virtual {p0, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    goto :goto_21

    nop

    :pswitch_data_6e
    .packed-switch 0x1
        :pswitch_4f
        :pswitch_18
        :pswitch_59
        :pswitch_18
        :pswitch_63
    .end packed-switch
.end method
