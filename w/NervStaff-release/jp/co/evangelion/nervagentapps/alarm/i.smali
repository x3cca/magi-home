.class public final Ljp/co/evangelion/nervagentapps/alarm/i;
.super Landroid/widget/ArrayAdapter;


# static fields
.field private static synthetic d:[I


# instance fields
.field a:Ljp/co/evangelion/nervagentapps/f/h;

.field private b:Landroid/view/LayoutInflater;

.field private c:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->c:Landroid/content/Context;

    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/m;->b()Ljp/co/evangelion/nervagentapps/f/h;

    move-result-object v0

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->a:Ljp/co/evangelion/nervagentapps/f/h;

    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->b:Landroid/view/LayoutInflater;

    iput-object p1, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->c:Landroid/content/Context;

    return-void
.end method

.method static synthetic a(Ljp/co/evangelion/nervagentapps/alarm/i;)Landroid/content/Context;
    .registers 2

    iget-object v0, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->c:Landroid/content/Context;

    return-object v0
.end method

.method private static synthetic a()[I
    .registers 3

    sget-object v0, Ljp/co/evangelion/nervagentapps/alarm/i;->d:[I

    if-eqz v0, :cond_5

    :goto_4
    return-object v0

    :cond_5
    invoke-static {}, Ljp/co/evangelion/nervagentapps/f/a/e;->values()[Ljp/co/evangelion/nervagentapps/f/a/e;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    :try_start_c
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->e:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_15
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c .. :try_end_15} :catch_72

    :goto_15
    :try_start_15
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->a:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_1e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_15 .. :try_end_1e} :catch_70

    :goto_1e
    :try_start_1e
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->i:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1e .. :try_end_28} :catch_6e

    :goto_28
    :try_start_28
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->f:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_31
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_31} :catch_6c

    :goto_31
    :try_start_31
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->g:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_3a
    .catch Ljava/lang/NoSuchFieldError; {:try_start_31 .. :try_end_3a} :catch_6a

    :goto_3a
    :try_start_3a
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->d:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_43
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3a .. :try_end_43} :catch_68

    :goto_43
    :try_start_43
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->b:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_4c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_43 .. :try_end_4c} :catch_66

    :goto_4c
    :try_start_4c
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->c:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_55
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4c .. :try_end_55} :catch_64

    :goto_55
    :try_start_55
    sget-object v1, Ljp/co/evangelion/nervagentapps/f/a/e;->h:Ljp/co/evangelion/nervagentapps/f/a/e;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_5f
    .catch Ljava/lang/NoSuchFieldError; {:try_start_55 .. :try_end_5f} :catch_62

    :goto_5f
    sput-object v0, Ljp/co/evangelion/nervagentapps/alarm/i;->d:[I

    goto :goto_4

    :catch_62
    move-exception v1

    goto :goto_5f

    :catch_64
    move-exception v1

    goto :goto_55

    :catch_66
    move-exception v1

    goto :goto_4c

    :catch_68
    move-exception v1

    goto :goto_43

    :catch_6a
    move-exception v1

    goto :goto_3a

    :catch_6c
    move-exception v1

    goto :goto_31

    :catch_6e
    move-exception v1

    goto :goto_28

    :catch_70
    move-exception v1

    goto :goto_1e

    :catch_72
    move-exception v1

    goto :goto_15
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 13

    const v8, 0x7f070019

    const/4 v7, -0x2

    const/4 v2, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljp/co/evangelion/nervagentapps/alarm/k;

    if-nez p2, :cond_17

    iget-object v1, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->b:Landroid/view/LayoutInflater;

    const v3, 0x7f030001

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    :cond_17
    const v1, 0x7f070015

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/alarm/k;->a()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f070017

    invoke-virtual {p2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/CheckBox;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->g()Z

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/CompoundButton;->setChecked(Z)V

    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Landroid/view/View;->setClickable(Z)V

    new-instance v3, Ljp/co/evangelion/nervagentapps/alarm/j;

    invoke-direct {v3, p0}, Ljp/co/evangelion/nervagentapps/alarm/j;-><init>(Ljp/co/evangelion/nervagentapps/alarm/i;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->h()Ljp/co/evangelion/nervagentapps/f/a/c;

    move-result-object v3

    invoke-virtual {v3}, Ljp/co/evangelion/nervagentapps/f/a/c;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0}, Ljp/co/evangelion/nervagentapps/f/a;->i()Ljp/co/evangelion/nervagentapps/f/a/g;

    move-result-object v1

    const v0, 0x7f07001a

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    invoke-virtual {v1}, Ljp/co/evangelion/nervagentapps/f/a/g;->a()[Ljp/co/evangelion/nervagentapps/f/a/f;

    move-result-object v3

    move v1, v2

    :goto_6c
    array-length v4, v3

    if-lt v1, v4, :cond_86

    invoke-virtual {p2, v8}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-gtz v3, :cond_f0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    :goto_85
    return-object p2

    :cond_86
    aget-object v4, v3, v1

    invoke-virtual {v4}, Ljp/co/evangelion/nervagentapps/f/a/f;->a()Z

    move-result v4

    if-eqz v4, :cond_a8

    new-instance v4, Landroid/widget/ImageView;

    iget-object v5, p0, Ljp/co/evangelion/nervagentapps/alarm/i;->c:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    invoke-static {}, Ljp/co/evangelion/nervagentapps/alarm/i;->a()[I

    move-result-object v5

    aget-object v6, v3, v1

    invoke-virtual {v6}, Ljp/co/evangelion/nervagentapps/f/a/f;->b()Ljp/co/evangelion/nervagentapps/f/a/e;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Enum;->ordinal()I

    move-result v6

    aget v5, v5, v6

    packed-switch v5, :pswitch_data_fa

    :cond_a8
    :goto_a8
    add-int/lit8 v1, v1, 0x1

    goto :goto_6c

    :pswitch_ab
    const v5, 0x7f020031

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    :goto_b1
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v5, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/4 v5, 0x2

    invoke-virtual {v4, v2, v2, v5, v2}, Landroid/view/View;->setPadding(IIII)V

    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_a8

    :pswitch_c6
    const v5, 0x7f020048

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :pswitch_cd
    const v5, 0x7f020049

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :pswitch_d4
    const v5, 0x7f02003b

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :pswitch_db
    const v5, 0x7f020030

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :pswitch_e2
    const v5, 0x7f020034

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :pswitch_e9
    const v5, 0x7f02003a

    invoke-virtual {v4, v5}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_b1

    :cond_f0
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    const/16 v0, 0x50

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setGravity(I)V

    goto :goto_85

    nop

    :pswitch_data_fa
    .packed-switch 0x1
        :pswitch_ab
        :pswitch_c6
        :pswitch_cd
        :pswitch_d4
        :pswitch_db
        :pswitch_e2
        :pswitch_e9
    .end packed-switch
.end method
