.class public Ljp/co/evangelion/nervhome/selector/a/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-class v0, Ljp/co/evangelion/nervhome/selector/a/i;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ljp/co/evangelion/nervhome/selector/a/i;->a:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final a()Ljp/co/evangelion/nervhome/a/b;
    .registers 3

    const/16 v2, 0x90

    new-instance v0, Ljp/co/evangelion/nervhome/a/b;

    invoke-direct {v0}, Ljp/co/evangelion/nervhome/a/b;-><init>()V

    const/4 v1, 0x4

    iput v1, v0, Ljp/co/evangelion/nervhome/a/b;->d:I

    new-array v1, v2, [F

    fill-array-data v1, :array_2a

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->a:[F

    new-array v1, v2, [S

    fill-array-data v1, :array_14e

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    const/16 v1, 0x60

    new-array v1, v1, [F

    fill-array-data v1, :array_1e2

    iput-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->c:[F

    iget-object v1, v0, Ljp/co/evangelion/nervhome/a/b;->b:[S

    array-length v1, v1

    iput v1, v0, Ljp/co/evangelion/nervhome/a/b;->e:I

    invoke-virtual {v0}, Ljp/co/evangelion/nervhome/a/b;->a()V

    return-object v0

    :array_2a
    .array-data 4
        -0x40a1f9cf
        -0x80000000
        -0x80000000
        -0x408b7532
        0x3e15182b    # 0.1456f
        -0x80000000
        -0x40a98a87    # -0.83773f
        0x0
        0x3e65db34
        -0x4093ca64
        0x3e15182b    # 0.1456f
        0x3e7d2b2c    # 0.247235f
        -0x4182d4d4    # -0.247235f
        0x3e15182b    # 0.1456f
        -0x4093ca64
        -0x410b7500
        0x3e15182b    # 0.1456f
        -0x40ac385c
        -0x4121f9cf
        -0x80000000
        -0x40bfb8b2
        -0x419a24cc
        -0x80000000
        -0x40a98a87    # -0.83773f
        0x0
        0x3e15182b    # 0.1456f
        0x3f748ace
        0x3e65db34
        0x0
        0x3f567579    # 0.83773f
        0x0
        0x0
        0x3f5e0631
        0x3e7d2b2c    # 0.247235f
        0x3e15182b    # 0.1456f
        0x3f6c359c
        0x3f748ace
        0x3e15182b    # 0.1456f
        -0x80000000
        0x3f567579    # 0.83773f
        -0x80000000
        -0x419a24cc
        0x3f5e0631
        -0x80000000
        -0x80000000
        0x3f6c359c
        0x3e15182b    # 0.1456f
        -0x4182d4d4    # -0.247235f
        -0x40a98a87    # -0.83773f
        -0x80000000
        -0x419a24cc
        -0x4093ca64
        0x3e15182b    # 0.1456f
        -0x4182d4d4    # -0.247235f
        0x0
        0x3e15182b    # 0.1456f
        -0x408b7532
        0x0
        -0x80000000
        -0x40a1f9cf
        -0x419a24cc
        0x0
        0x3f567579    # 0.83773f
        -0x4182d4d4    # -0.247235f
        0x3e15182b    # 0.1456f
        0x3f6c359c
        0x3f567579    # 0.83773f
        0x0
        0x3e65db34
        0x3f6c359c
        0x3e15182b    # 0.1456f
        0x3e7d2b2c    # 0.247235f
        0x3e7d2b2c    # 0.247235f
        0x3e15182b    # 0.1456f
        -0x4093ca64
        0x3e65db34
        -0x80000000
        -0x40a98a87    # -0.83773f
        -0x4121f9cf
        0x0
        0x3f40474e
        -0x410b7500
        0x3e15182b    # 0.1456f
        0x3f53c7a4
        -0x40bfb8b2
        -0x80000000
        -0x4121f9cf
        -0x40ac385c
        0x3e15182b    # 0.1456f
        -0x410b7500
        0x3f40474e
        0x0
        0x3ede0631
        0x3f53c7a4
        0x3e15182b    # 0.1456f
        0x3ef48b00
        0x3ede0631
        -0x80000000
        -0x40bfb8b2
        0x3ef48b00
        0x3e15182b    # 0.1456f
        -0x40ac385c
        -0x40d3151e
        0x3e15182b    # 0.1456f
        0x3f2ceae2
        -0x40e30143
        0x0
        0x3f1cfebd
        0x3f1cfebd
        0x0
        0x3f1cfebd
        0x3f2ceae2
        0x3e15182b    # 0.1456f
        0x3f2ceae2
        0x3f2ceae2
        0x3e15182b    # 0.1456f
        -0x40d3151e
        0x3f1cfebd
        -0x80000000
        -0x40e30143
        -0x40bfb8b2
        0x0
        0x3ede0631
        -0x40ac385c
        0x3e15182b    # 0.1456f
        0x3ef48b00
        -0x40d3151e
        0x3e15182b    # 0.1456f
        -0x40d3151e
        -0x40e30143
        -0x80000000
        -0x40e30143
        0x3ede0631
        0x0
        0x3f40474e
        0x3ef48b00
        0x3e15182b    # 0.1456f
        0x3f53c7a4
        0x3f40474e
        -0x80000000
        -0x4121f9cf
        0x3f53c7a4
        0x3e15182b    # 0.1456f
        -0x410b7500
    .end array-data

    :array_14e
    .array-data 2
        0x0s
        0x1s
        0x2s
        0x1s
        0x3s
        0x2s
        0x4s
        0x5s
        0x6s
        0x7s
        0x4s
        0x6s
        0x8s
        0x9s
        0xas
        0x8s
        0xbs
        0x9s
        0xcs
        0xds
        0xes
        0xcs
        0xfs
        0xds
        0x1s
        0x0s
        0x10s
        0x11s
        0x1s
        0x10s
        0x12s
        0x4s
        0x7s
        0x13s
        0x12s
        0x7s
        0x14s
        0x8s
        0xas
        0x15s
        0x8s
        0x14s
        0xcs
        0xes
        0x16s
        0x17s
        0xcs
        0x16s
        0x18s
        0x12s
        0x19s
        0x12s
        0x13s
        0x19s
        0x1as
        0x15s
        0x14s
        0x1bs
        0x15s
        0x1as
        0x1cs
        0x11s
        0x10s
        0x1ds
        0x11s
        0x1cs
        0x17s
        0x16s
        0x1es
        0x1fs
        0x17s
        0x1es
        0x18s
        0x19s
        0x20s
        0x21s
        0x18s
        0x20s
        0x22s
        0x1bs
        0x1as
        0x23s
        0x22s
        0x1as
        0x1fs
        0x1es
        0x24s
        0x25s
        0x1fs
        0x24s
        0x26s
        0x21s
        0x20s
        0x26s
        0x20s
        0x27s
        0x28s
        0x29s
        0x23s
        0x29s
        0x22s
        0x23s
        0x2as
        0x1ds
        0x1cs
        0x2bs
        0x2as
        0x1cs
        0x25s
        0x24s
        0x2cs
        0x2ds
        0x25s
        0x2cs
        0x26s
        0x27s
        0x2es
        0x2fs
        0x26s
        0x2es
        0x3s
        0x29s
        0x28s
        0x2s
        0x3s
        0x28s
        0x6s
        0x2as
        0x2bs
        0x5s
        0x2as
        0x6s
        0xbs
        0x2ds
        0x2cs
        0xbs
        0x2cs
        0x9s
        0xfs
        0x2fs
        0x2es
        0xfs
        0x2es
        0xds
    .end array-data

    :array_1e2
    .array-data 4
        0x3e1f255f
        0x3f000000    # 0.5f
        0x3db09c80    # 0.086236f
        0x3f000000    # 0.5f
        0x3e2b2b77
        0x3f16d4d4    # 0.589185f
        0x3dcd7c70
        0x3f1b6a40    # 0.60709f
        0x3ec92b80    # 0.39291f
        0x3dcd7c70
        0x3e961390    # 0.293118f
        0x3e1111f1    # 0.14167f
        0x3ea7c958
        0x3e4e6b83    # 0.201582f
        0x3ed25658    # 0.410815f
        0x3e2b2b77
        0x3f000000    # 0.5f
        0x3f69ec70    # 0.913764f
        0x3f16d4d4    # 0.589185f
        0x3f553522
        0x3f000000    # 0.5f
        0x3f5836a8
        0x3f1b6a40    # 0.60709f
        0x3f665072
        0x3f69ec70    # 0.913764f
        0x3f000000    # 0.5f
        0x3f553522
        0x3ed25658    # 0.410815f
        0x3f5836a8
        0x3f000000    # 0.5f
        0x3f665072
        0x3ec92b80    # 0.39291f
        0x3e2b2b77
        0x3ed25658    # 0.410815f
        0x3dcd7c70
        0x3ec92b80    # 0.39291f
        0x3f000000    # 0.5f
        0x3db09c80    # 0.086236f
        0x3f000000    # 0.5f
        0x3e1f255f
        0x3ed25658    # 0.410815f
        0x3f553522
        0x3ec92b80    # 0.39291f
        0x3f665072
        0x3f553522
        0x3f16d4d4    # 0.589185f
        0x3f665072
        0x3f1b6a40    # 0.60709f
        0x3f1b6a40    # 0.60709f
        0x3dcd7c70
        0x3f16d4d4    # 0.589185f
        0x3e2b2b77
        0x3ea7c958
        0x3f4c651f
        0x3e961390    # 0.293118f
        0x3f5bbb84
        0x3e4e6b83    # 0.201582f
        0x3ea7c958
        0x3e1111f1    # 0.14167f
        0x3e961390    # 0.293118f
        0x3f4c651f
        0x3f2c1b54
        0x3f5bbb84
        0x3f34f638    # 0.706882f
        0x3f2c1b54
        0x3e4e6b83    # 0.201582f
        0x3f34f638    # 0.706882f
        0x3e1111f1    # 0.14167f
        0x3e546738
        0x3f4ae632
        0x3e833f64
        0x3f3e604e
        0x3f3e604e
        0x3f3e604e
        0x3f4ae632
        0x3f4ae632
        0x3f4ae632
        0x3e546738
        0x3f3e604e
        0x3e833f64
        0x3e4e6b83    # 0.201582f
        0x3f2c1b54
        0x3e1111f1    # 0.14167f
        0x3f34f638    # 0.706882f
        0x3e546738
        0x3e546738
        0x3e833f64
        0x3e833f64
        0x3f2c1b54
        0x3f4c651f
        0x3f34f638    # 0.706882f
        0x3f5bbb84
        0x3f4c651f
        0x3ea7c958
        0x3f5bbb84
        0x3e961390    # 0.293118f
    .end array-data
.end method
