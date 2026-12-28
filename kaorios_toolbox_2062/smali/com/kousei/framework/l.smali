.class public final Lcom/kousei/framework/l;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Lcom/android/internal/org/bouncycastle/crypto/signers/DSAKCalculator;


# instance fields
.field public final a:Ljavax/crypto/Mac;

.field public b:[B

.field public c:[B

.field public d:Ljava/math/BigInteger;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x20

    .line 5
    .line 6
    new-array v1, v0, [B

    .line 7
    .line 8
    iput-object v1, p0, Lcom/kousei/framework/l;->b:[B

    .line 9
    .line 10
    new-array v0, v0, [B

    .line 11
    .line 12
    iput-object v0, p0, Lcom/kousei/framework/l;->c:[B

    .line 13
    .line 14
    :try_start_0
    const-string v0, "HmacSHA256"

    .line 15
    .line 16
    invoke-static {v0}, Ljavax/crypto/Mac;->getInstance(Ljava/lang/String;)Ljavax/crypto/Mac;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iput-object v0, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 21
    .line 22
    return-void

    .line 23
    :catch_0
    move-exception p0

    .line 24
    new-instance v0, Ljava/lang/RuntimeException;

    .line 25
    .line 26
    invoke-direct {v0, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 27
    .line 28
    .line 29
    throw v0
.end method


# virtual methods
.method public final a([B)V
    .locals 2

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 2
    .line 3
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    .line 4
    .line 5
    const-string v1, "HmacSHA256"

    .line 6
    .line 7
    invoke-direct {v0, p1, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {p0, v0}, Ljavax/crypto/Mac;->init(Ljava/security/Key;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    .line 12
    .line 13
    return-void

    .line 14
    :catch_0
    move-exception p0

    .line 15
    new-instance p1, Ljava/lang/RuntimeException;

    .line 16
    .line 17
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 18
    .line 19
    .line 20
    throw p1
.end method

.method public final init(Ljava/math/BigInteger;Ljava/math/BigInteger;[B)V
    .locals 6

    .line 1
    iput-object p1, p0, Lcom/kousei/framework/l;->d:Ljava/math/BigInteger;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/kousei/framework/l;->c:[B

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/kousei/framework/l;->b:[B

    .line 10
    .line 11
    const/4 v2, 0x0

    .line 12
    invoke-static {v0, v2}, Ljava/util/Arrays;->fill([BB)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1}, Ljava/math/BigInteger;->bitLength()I

    .line 16
    .line 17
    .line 18
    move-result p1

    .line 19
    add-int/lit8 p1, p1, 0x7

    .line 20
    .line 21
    div-int/lit8 p1, p1, 0x8

    .line 22
    .line 23
    invoke-virtual {p2}, Ljava/math/BigInteger;->toByteArray()[B

    .line 24
    .line 25
    .line 26
    move-result-object p2

    .line 27
    array-length v0, p2

    .line 28
    if-ne v0, p1, :cond_0

    .line 29
    .line 30
    goto :goto_1

    .line 31
    :cond_0
    aget-byte v0, p2, v2

    .line 32
    .line 33
    if-nez v0, :cond_1

    .line 34
    .line 35
    move v0, v1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    move v0, v2

    .line 38
    :goto_0
    array-length v3, p2

    .line 39
    sub-int/2addr v3, v0

    .line 40
    if-gt v3, p1, :cond_4

    .line 41
    .line 42
    new-array v4, p1, [B

    .line 43
    .line 44
    sub-int v5, p1, v3

    .line 45
    .line 46
    invoke-static {p2, v0, v4, v5, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 47
    .line 48
    .line 49
    move-object p2, v4

    .line 50
    :goto_1
    array-length v0, p3

    .line 51
    if-ne v0, p1, :cond_2

    .line 52
    .line 53
    goto :goto_3

    .line 54
    :cond_2
    new-array v0, p1, [B

    .line 55
    .line 56
    array-length v3, p3

    .line 57
    if-le v3, p1, :cond_3

    .line 58
    .line 59
    invoke-static {p3, v2, v0, v2, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 60
    .line 61
    .line 62
    :goto_2
    move-object p3, v0

    .line 63
    goto :goto_3

    .line 64
    :cond_3
    array-length v3, p3

    .line 65
    sub-int/2addr p1, v3

    .line 66
    array-length v3, p3

    .line 67
    invoke-static {p3, v2, v0, p1, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 68
    .line 69
    .line 70
    goto :goto_2

    .line 71
    :goto_3
    iget-object p1, p0, Lcom/kousei/framework/l;->b:[B

    .line 72
    .line 73
    invoke-virtual {p0, p1}, Lcom/kousei/framework/l;->a([B)V

    .line 74
    .line 75
    .line 76
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 77
    .line 78
    iget-object v0, p0, Lcom/kousei/framework/l;->c:[B

    .line 79
    .line 80
    invoke-virtual {p1, v0}, Ljavax/crypto/Mac;->update([B)V

    .line 81
    .line 82
    .line 83
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 84
    .line 85
    invoke-virtual {p1, v2}, Ljavax/crypto/Mac;->update(B)V

    .line 86
    .line 87
    .line 88
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 89
    .line 90
    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->update([B)V

    .line 91
    .line 92
    .line 93
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 94
    .line 95
    invoke-virtual {p1, p3}, Ljavax/crypto/Mac;->update([B)V

    .line 96
    .line 97
    .line 98
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 99
    .line 100
    invoke-virtual {p1}, Ljavax/crypto/Mac;->doFinal()[B

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    iput-object p1, p0, Lcom/kousei/framework/l;->b:[B

    .line 105
    .line 106
    invoke-virtual {p0, p1}, Lcom/kousei/framework/l;->a([B)V

    .line 107
    .line 108
    .line 109
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 110
    .line 111
    iget-object v0, p0, Lcom/kousei/framework/l;->c:[B

    .line 112
    .line 113
    invoke-virtual {p1, v0}, Ljavax/crypto/Mac;->doFinal([B)[B

    .line 114
    .line 115
    .line 116
    move-result-object p1

    .line 117
    iput-object p1, p0, Lcom/kousei/framework/l;->c:[B

    .line 118
    .line 119
    iget-object p1, p0, Lcom/kousei/framework/l;->b:[B

    .line 120
    .line 121
    invoke-virtual {p0, p1}, Lcom/kousei/framework/l;->a([B)V

    .line 122
    .line 123
    .line 124
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 125
    .line 126
    iget-object v0, p0, Lcom/kousei/framework/l;->c:[B

    .line 127
    .line 128
    invoke-virtual {p1, v0}, Ljavax/crypto/Mac;->update([B)V

    .line 129
    .line 130
    .line 131
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 132
    .line 133
    invoke-virtual {p1, v1}, Ljavax/crypto/Mac;->update(B)V

    .line 134
    .line 135
    .line 136
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 137
    .line 138
    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->update([B)V

    .line 139
    .line 140
    .line 141
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 142
    .line 143
    invoke-virtual {p1, p3}, Ljavax/crypto/Mac;->update([B)V

    .line 144
    .line 145
    .line 146
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 147
    .line 148
    invoke-virtual {p1}, Ljavax/crypto/Mac;->doFinal()[B

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    iput-object p1, p0, Lcom/kousei/framework/l;->b:[B

    .line 153
    .line 154
    invoke-virtual {p0, p1}, Lcom/kousei/framework/l;->a([B)V

    .line 155
    .line 156
    .line 157
    iget-object p1, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 158
    .line 159
    iget-object p2, p0, Lcom/kousei/framework/l;->c:[B

    .line 160
    .line 161
    invoke-virtual {p1, p2}, Ljavax/crypto/Mac;->doFinal([B)[B

    .line 162
    .line 163
    .line 164
    move-result-object p1

    .line 165
    iput-object p1, p0, Lcom/kousei/framework/l;->c:[B

    .line 166
    .line 167
    return-void

    .line 168
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 169
    .line 170
    const-string p1, "standard length exceeded"

    .line 171
    .line 172
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    throw p0
.end method

.method public final init(Ljava/math/BigInteger;Ljava/security/SecureRandom;)V
    .locals 0

    .line 176
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "Operation not supported"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public final isDeterministic()Z
    .locals 0

    .line 1
    const/4 p0, 0x1

    .line 2
    return p0
.end method

.method public final nextK()Ljava/math/BigInteger;
    .locals 6

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/l;->d:Ljava/math/BigInteger;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/math/BigInteger;->bitLength()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    add-int/lit8 v0, v0, 0x7

    .line 8
    .line 9
    div-int/lit8 v0, v0, 0x8

    .line 10
    .line 11
    new-array v1, v0, [B

    .line 12
    .line 13
    :goto_0
    const/4 v2, 0x0

    .line 14
    move v3, v2

    .line 15
    :goto_1
    if-ge v3, v0, :cond_0

    .line 16
    .line 17
    iget-object v4, p0, Lcom/kousei/framework/l;->b:[B

    .line 18
    .line 19
    invoke-virtual {p0, v4}, Lcom/kousei/framework/l;->a([B)V

    .line 20
    .line 21
    .line 22
    iget-object v4, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 23
    .line 24
    iget-object v5, p0, Lcom/kousei/framework/l;->c:[B

    .line 25
    .line 26
    invoke-virtual {v4, v5}, Ljavax/crypto/Mac;->doFinal([B)[B

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    iput-object v4, p0, Lcom/kousei/framework/l;->c:[B

    .line 31
    .line 32
    sub-int v5, v0, v3

    .line 33
    .line 34
    array-length v4, v4

    .line 35
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    .line 36
    .line 37
    .line 38
    move-result v4

    .line 39
    iget-object v5, p0, Lcom/kousei/framework/l;->c:[B

    .line 40
    .line 41
    invoke-static {v5, v2, v1, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 42
    .line 43
    .line 44
    add-int/2addr v3, v4

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    iget-object v3, p0, Lcom/kousei/framework/l;->d:Ljava/math/BigInteger;

    .line 47
    .line 48
    invoke-virtual {v3}, Ljava/math/BigInteger;->bitLength()I

    .line 49
    .line 50
    .line 51
    move-result v3

    .line 52
    new-instance v4, Ljava/math/BigInteger;

    .line 53
    .line 54
    const/4 v5, 0x1

    .line 55
    invoke-direct {v4, v5, v1}, Ljava/math/BigInteger;-><init>(I[B)V

    .line 56
    .line 57
    .line 58
    mul-int/lit8 v5, v0, 0x8

    .line 59
    .line 60
    if-le v5, v3, :cond_1

    .line 61
    .line 62
    sub-int/2addr v5, v3

    .line 63
    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->shiftRight(I)Ljava/math/BigInteger;

    .line 64
    .line 65
    .line 66
    move-result-object v4

    .line 67
    :cond_1
    sget-object v3, Ljava/math/BigInteger;->ZERO:Ljava/math/BigInteger;

    .line 68
    .line 69
    invoke-virtual {v4, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    if-lez v3, :cond_2

    .line 74
    .line 75
    iget-object v3, p0, Lcom/kousei/framework/l;->d:Ljava/math/BigInteger;

    .line 76
    .line 77
    invoke-virtual {v4, v3}, Ljava/math/BigInteger;->compareTo(Ljava/math/BigInteger;)I

    .line 78
    .line 79
    .line 80
    move-result v3

    .line 81
    if-gez v3, :cond_2

    .line 82
    .line 83
    return-object v4

    .line 84
    :cond_2
    iget-object v3, p0, Lcom/kousei/framework/l;->b:[B

    .line 85
    .line 86
    invoke-virtual {p0, v3}, Lcom/kousei/framework/l;->a([B)V

    .line 87
    .line 88
    .line 89
    iget-object v3, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 90
    .line 91
    iget-object v4, p0, Lcom/kousei/framework/l;->c:[B

    .line 92
    .line 93
    invoke-virtual {v3, v4}, Ljavax/crypto/Mac;->update([B)V

    .line 94
    .line 95
    .line 96
    iget-object v3, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 97
    .line 98
    invoke-virtual {v3, v2}, Ljavax/crypto/Mac;->update(B)V

    .line 99
    .line 100
    .line 101
    iget-object v2, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 102
    .line 103
    invoke-virtual {v2}, Ljavax/crypto/Mac;->doFinal()[B

    .line 104
    .line 105
    .line 106
    move-result-object v2

    .line 107
    iput-object v2, p0, Lcom/kousei/framework/l;->b:[B

    .line 108
    .line 109
    invoke-virtual {p0, v2}, Lcom/kousei/framework/l;->a([B)V

    .line 110
    .line 111
    .line 112
    iget-object v2, p0, Lcom/kousei/framework/l;->a:Ljavax/crypto/Mac;

    .line 113
    .line 114
    iget-object v3, p0, Lcom/kousei/framework/l;->c:[B

    .line 115
    .line 116
    invoke-virtual {v2, v3}, Ljavax/crypto/Mac;->doFinal([B)[B

    .line 117
    .line 118
    .line 119
    move-result-object v2

    .line 120
    iput-object v2, p0, Lcom/kousei/framework/l;->c:[B

    .line 121
    .line 122
    goto :goto_0
.end method
