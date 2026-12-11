.class final Ljp/co/evangelion/antennareceiver/b;
.super Landroid/telephony/PhoneStateListener;


# instance fields
.field final synthetic a:Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;


# direct methods
.method constructor <init>(Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;)V
    .registers 2

    iput-object p1, p0, Ljp/co/evangelion/antennareceiver/b;->a:Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    return-void
.end method


# virtual methods
.method public final onSignalStrengthChanged(I)V
    .registers 3

    iget-object v0, p0, Ljp/co/evangelion/antennareceiver/b;->a:Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;

    invoke-static {v0, p1}, Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;->a(Ljp/co/evangelion/antennareceiver/EvaAntennaLevelService;I)I

    return-void
.end method
