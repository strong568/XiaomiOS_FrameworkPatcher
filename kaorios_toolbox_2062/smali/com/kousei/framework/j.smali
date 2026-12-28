.class public final Lcom/kousei/framework/j;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# instance fields
.field public a:I

.field public b:I

.field public c:Ljava/math/BigInteger;

.field public d:Ljava/util/Date;

.field public e:Ljava/util/Date;

.field public f:Ljavax/security/auth/x500/X500Principal;

.field public g:Ljava/math/BigInteger;

.field public h:Ljava/lang/String;

.field public i:Ljava/util/ArrayList;

.field public j:Ljava/util/ArrayList;

.field public k:Ljava/util/ArrayList;

.field public l:Ljava/util/ArrayList;

.field public m:[Ljava/lang/String;

.field public n:[B

.field public o:[B

.field public p:[B

.field public q:[B

.field public r:[B

.field public s:[B


# virtual methods
.method public final a()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/j;->h:Ljava/lang/String;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    iget p0, p0, Lcom/kousei/framework/j;->a:I

    .line 7
    .line 8
    const/16 v0, 0xe0

    .line 9
    .line 10
    if-eq p0, v0, :cond_3

    .line 11
    .line 12
    const/16 v0, 0x180

    .line 13
    .line 14
    if-eq p0, v0, :cond_2

    .line 15
    .line 16
    const/16 v0, 0x209

    .line 17
    .line 18
    if-eq p0, v0, :cond_1

    .line 19
    .line 20
    const-string p0, "secp256r1"

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    const-string p0, "secp521r1"

    .line 24
    .line 25
    return-object p0

    .line 26
    :cond_2
    const-string p0, "secp384r1"

    .line 27
    .line 28
    return-object p0

    .line 29
    :cond_3
    const-string p0, "secp224r1"

    .line 30
    .line 31
    return-object p0
.end method
