.class public abstract Lcom/kousei/framework/i;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final a:Ljava/io/File;

.field public static final b:Ljava/io/File;

.field public static final c:Ljava/io/File;

.field public static volatile d:[B

.field public static volatile e:[B

.field public static volatile f:Z

.field public static volatile g:Z

.field public static volatile h:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "/data/adb/tricky_store"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/kousei/framework/i;->a:Ljava/io/File;

    .line 9
    .line 10
    new-instance v1, Ljava/io/File;

    .line 11
    .line 12
    const-string v2, "boot_key"

    .line 13
    .line 14
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    sput-object v1, Lcom/kousei/framework/i;->b:Ljava/io/File;

    .line 18
    .line 19
    new-instance v1, Ljava/io/File;

    .line 20
    .line 21
    const-string v2, "hbk"

    .line 22
    .line 23
    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    sput-object v1, Lcom/kousei/framework/i;->c:Ljava/io/File;

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    sput-boolean v0, Lcom/kousei/framework/i;->f:Z

    .line 30
    .line 31
    return-void
.end method

.method public static a(Z)I
    .locals 9

    .line 1
    sget-object v0, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    .line 2
    .line 3
    const/4 v1, 0x2

    .line 4
    const/4 v2, 0x1

    .line 5
    :try_start_0
    const-string v3, "-"

    .line 6
    .line 7
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    array-length v4, v3

    .line 12
    if-lt v4, v1, :cond_3

    .line 13
    .line 14
    const/4 v4, 0x0

    .line 15
    aget-object v5, v3, v4

    .line 16
    .line 17
    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 18
    .line 19
    .line 20
    move-result v5

    .line 21
    aget-object v6, v3, v2

    .line 22
    .line 23
    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    array-length v7, v3

    .line 28
    const/4 v8, 0x3

    .line 29
    if-lt v7, v8, :cond_0

    .line 30
    .line 31
    aget-object v3, v3, v1

    .line 32
    .line 33
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    move-result v3

    .line 37
    goto :goto_0

    .line 38
    :cond_0
    move v3, v2

    .line 39
    :goto_0
    if-lt v5, v2, :cond_1

    .line 40
    .line 41
    if-lt v6, v2, :cond_1

    .line 42
    .line 43
    const/16 v7, 0xc

    .line 44
    .line 45
    if-gt v6, v7, :cond_1

    .line 46
    .line 47
    if-lt v3, v2, :cond_1

    .line 48
    .line 49
    invoke-static {v5, v6}, Ljava/time/YearMonth;->of(II)Ljava/time/YearMonth;

    .line 50
    .line 51
    .line 52
    move-result-object v7

    .line 53
    invoke-virtual {v7}, Ljava/time/YearMonth;->lengthOfMonth()I

    .line 54
    .line 55
    .line 56
    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 57
    if-gt v3, v7, :cond_1

    .line 58
    .line 59
    move v4, v2

    .line 60
    :cond_1
    if-eqz v4, :cond_3

    .line 61
    .line 62
    if-eqz p0, :cond_2

    .line 63
    .line 64
    mul-int/lit16 v5, v5, 0x2710

    .line 65
    .line 66
    mul-int/lit8 v6, v6, 0x64

    .line 67
    .line 68
    add-int/2addr v6, v5

    .line 69
    add-int/2addr v6, v3

    .line 70
    return v6

    .line 71
    :cond_2
    mul-int/lit8 v5, v5, 0x64

    .line 72
    .line 73
    add-int/2addr v5, v6

    .line 74
    return v5

    .line 75
    :catch_0
    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    .line 76
    .line 77
    const-string v4, "Invalid patch level format: "

    .line 78
    .line 79
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v0

    .line 89
    const-string v3, "AttestationUtils"

    .line 90
    .line 91
    invoke-static {v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 92
    .line 93
    .line 94
    const-string v0, "UTC"

    .line 95
    .line 96
    invoke-static {v0}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 97
    .line 98
    .line 99
    move-result-object v0

    .line 100
    invoke-static {v0}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 101
    .line 102
    .line 103
    move-result-object v0

    .line 104
    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    .line 105
    .line 106
    .line 107
    move-result v3

    .line 108
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    .line 109
    .line 110
    .line 111
    move-result v0

    .line 112
    add-int/2addr v0, v2

    .line 113
    if-eqz p0, :cond_4

    .line 114
    .line 115
    mul-int/lit16 v3, v3, 0x2710

    .line 116
    .line 117
    mul-int/lit8 v0, v0, 0x64

    .line 118
    .line 119
    add-int/2addr v0, v3

    .line 120
    add-int/2addr v0, v2

    .line 121
    goto :goto_1

    .line 122
    :cond_4
    mul-int/lit8 v3, v3, 0x64

    .line 123
    .line 124
    add-int/2addr v0, v3

    .line 125
    :goto_1
    return v0
.end method

.method public static b()[B
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    invoke-virtual {v1}, Lcom/kousei/framework/v0;->f()Lcom/kousei/framework/g0;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-eqz v1, :cond_3

    .line 11
    .line 12
    iget-object v2, v1, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    const-string v2, "EC"

    .line 22
    .line 23
    invoke-virtual {v1, v2}, Lcom/kousei/framework/g0;->a(Ljava/lang/String;)Lcom/kousei/framework/f0;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-nez v2, :cond_1

    .line 28
    .line 29
    const-string v2, "RSA"

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Lcom/kousei/framework/g0;->a(Ljava/lang/String;)Lcom/kousei/framework/f0;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    goto :goto_0

    .line 36
    :catch_0
    move-exception v1

    .line 37
    goto :goto_2

    .line 38
    :cond_1
    :goto_0
    if-eqz v2, :cond_3

    .line 39
    .line 40
    iget-object v1, v2, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_2

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    const-string v2, "SHA-256"

    .line 50
    .line 51
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    const-string v3, "boothash"

    .line 56
    .line 57
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 58
    .line 59
    invoke-virtual {v3, v4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 60
    .line 61
    .line 62
    move-result-object v3

    .line 63
    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->update([B)V

    .line 64
    .line 65
    .line 66
    const/4 v3, 0x0

    .line 67
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 68
    .line 69
    .line 70
    move-result-object v1

    .line 71
    check-cast v1, Ljava/security/cert/Certificate;

    .line 72
    .line 73
    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 74
    .line 75
    .line 76
    move-result-object v1

    .line 77
    invoke-virtual {v2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    .line 78
    .line 79
    .line 80
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    :cond_3
    :goto_1
    return-object v0

    .line 82
    :goto_2
    const-string v2, "AttestationUtils"

    .line 83
    .line 84
    const-string v3, "Failed to derive boot hash from keybox"

    .line 85
    .line 86
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 87
    .line 88
    .line 89
    return-object v0
.end method

.method public static c()[B
    .locals 13

    .line 1
    const-string v0, "AndroidKeyStore"

    .line 2
    .line 3
    const-string v1, "Failed to remove temporary TEE probe key"

    .line 4
    .line 5
    const-string v2, "AttestationUtils"

    .line 6
    .line 7
    const-string v3, "trickystore_attestation_key"

    .line 8
    .line 9
    const/4 v4, 0x0

    .line 10
    :try_start_0
    invoke-static {v0}, Ljava/security/KeyStore;->getInstance(Ljava/lang/String;)Ljava/security/KeyStore;

    .line 11
    .line 12
    .line 13
    move-result-object v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_8
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 14
    :try_start_1
    invoke-virtual {v5, v4}, Ljava/security/KeyStore;->load(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 15
    .line 16
    .line 17
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 18
    .line 19
    .line 20
    move-result v6

    .line 21
    if-eqz v6, :cond_0

    .line 22
    .line 23
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception v0

    .line 28
    move-object v4, v5

    .line 29
    goto/16 :goto_10

    .line 30
    .line 31
    :catch_0
    move-exception v0

    .line 32
    goto/16 :goto_e

    .line 33
    .line 34
    :cond_0
    :goto_0
    const-string v6, "EC"

    .line 35
    .line 36
    invoke-static {v6, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    .line 37
    .line 38
    .line 39
    move-result-object v0

    .line 40
    new-instance v6, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 41
    .line 42
    const/16 v7, 0xc

    .line 43
    .line 44
    invoke-direct {v6, v3, v7}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 45
    .line 46
    .line 47
    const-string v7, "SHA-256"

    .line 48
    .line 49
    filled-new-array {v7}, [Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v7

    .line 53
    invoke-virtual {v6, v7}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    const/16 v7, 0x20

    .line 58
    .line 59
    new-array v8, v7, [B

    .line 60
    .line 61
    invoke-virtual {v6, v8}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAttestationChallenge([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    invoke-virtual {v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    .line 66
    .line 67
    .line 68
    move-result-object v6

    .line 69
    invoke-virtual {v0, v6}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 70
    .line 71
    .line 72
    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->getCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    if-eqz v0, :cond_e

    .line 80
    .line 81
    array-length v6, v0

    .line 82
    if-eqz v6, :cond_e

    .line 83
    .line 84
    const/4 v6, 0x0

    .line 85
    aget-object v0, v0, v6

    .line 86
    .line 87
    instance-of v8, v0, Ljava/security/cert/X509Certificate;

    .line 88
    .line 89
    if-nez v8, :cond_1

    .line 90
    .line 91
    goto/16 :goto_c

    .line 92
    .line 93
    :cond_1
    check-cast v0, Ljava/security/cert/X509Certificate;

    .line 94
    .line 95
    const-string v8, "1.3.6.1.4.1.11129.2.1.17"

    .line 96
    .line 97
    invoke-interface {v0, v8}, Ljava/security/cert/X509Extension;->getExtensionValue(Ljava/lang/String;)[B

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    if-nez v0, :cond_3

    .line 102
    .line 103
    const-string v0, "TEE probe leaf has no attestation extension"

    .line 104
    .line 105
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 106
    .line 107
    .line 108
    :try_start_2
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 109
    .line 110
    .line 111
    move-result v0

    .line 112
    if-eqz v0, :cond_2

    .line 113
    .line 114
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 115
    .line 116
    .line 117
    return-object v4

    .line 118
    :catch_1
    move-exception v0

    .line 119
    goto :goto_1

    .line 120
    :cond_2
    return-object v4

    .line 121
    :goto_1
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    .line 123
    .line 124
    return-object v4

    .line 125
    :cond_3
    :try_start_3
    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;

    .line 126
    .line 127
    invoke-direct {v8, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 128
    .line 129
    .line 130
    :try_start_4
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Primitive;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    .line 135
    .line 136
    .line 137
    move-result-object v0

    .line 138
    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;

    .line 139
    .line 140
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    .line 141
    .line 142
    .line 143
    move-result-object v0

    .line 144
    invoke-direct {v9, v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;-><init>([B)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 145
    .line 146
    .line 147
    :try_start_5
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->readObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Primitive;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    .line 152
    .line 153
    .line 154
    move-result-object v0

    .line 155
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    .line 156
    .line 157
    .line 158
    move-result v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 159
    const/16 v11, 0x8

    .line 160
    .line 161
    if-ge v10, v11, :cond_5

    .line 162
    .line 163
    :try_start_6
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 164
    .line 165
    .line 166
    :try_start_7
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 167
    .line 168
    .line 169
    :try_start_8
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 170
    .line 171
    .line 172
    move-result v0

    .line 173
    if-eqz v0, :cond_4

    .line 174
    .line 175
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 176
    .line 177
    .line 178
    return-object v4

    .line 179
    :catch_2
    move-exception v0

    .line 180
    goto :goto_2

    .line 181
    :cond_4
    return-object v4

    .line 182
    :goto_2
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 183
    .line 184
    .line 185
    return-object v4

    .line 186
    :catchall_1
    move-exception v0

    .line 187
    goto/16 :goto_a

    .line 188
    .line 189
    :cond_5
    const/4 v10, 0x7

    .line 190
    :try_start_9
    invoke-virtual {v0, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 191
    .line 192
    .line 193
    move-result-object v0

    .line 194
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    :goto_3
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    .line 199
    .line 200
    .line 201
    move-result v10

    .line 202
    if-ge v6, v10, :cond_c

    .line 203
    .line 204
    invoke-virtual {v0, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 205
    .line 206
    .line 207
    move-result-object v10

    .line 208
    invoke-static {v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;

    .line 209
    .line 210
    .line 211
    move-result-object v10

    .line 212
    invoke-virtual {v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getTagNo()I

    .line 213
    .line 214
    .line 215
    move-result v11

    .line 216
    const/16 v12, 0x2c0

    .line 217
    .line 218
    if-eq v11, v12, :cond_6

    .line 219
    .line 220
    add-int/lit8 v6, v6, 0x1

    .line 221
    .line 222
    goto :goto_3

    .line 223
    :cond_6
    invoke-virtual {v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1TaggedObject;->getBaseObject()Lcom/android/internal/org/bouncycastle/asn1/ASN1Object;

    .line 224
    .line 225
    .line 226
    move-result-object v0

    .line 227
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;

    .line 228
    .line 229
    .line 230
    move-result-object v0

    .line 231
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->size()I

    .line 232
    .line 233
    .line 234
    move-result v6

    .line 235
    const/4 v10, 0x4

    .line 236
    if-ge v6, v10, :cond_8

    .line 237
    .line 238
    const-string v0, "Older Keymaster attestation has no verifiedBootHash"

    .line 239
    .line 240
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 241
    .line 242
    .line 243
    :try_start_a
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 244
    .line 245
    .line 246
    :try_start_b
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 247
    .line 248
    .line 249
    :try_start_c
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 250
    .line 251
    .line 252
    move-result v0

    .line 253
    if-eqz v0, :cond_7

    .line 254
    .line 255
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_3

    .line 256
    .line 257
    .line 258
    return-object v4

    .line 259
    :catch_3
    move-exception v0

    .line 260
    goto :goto_4

    .line 261
    :cond_7
    return-object v4

    .line 262
    :goto_4
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 263
    .line 264
    .line 265
    return-object v4

    .line 266
    :catchall_2
    move-exception v0

    .line 267
    goto :goto_8

    .line 268
    :cond_8
    const/4 v6, 0x3

    .line 269
    :try_start_d
    invoke-virtual {v0, v6}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Sequence;->getObjectAt(I)Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 270
    .line 271
    .line 272
    move-result-object v0

    .line 273
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;

    .line 274
    .line 275
    .line 276
    move-result-object v0

    .line 277
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;->getOctets()[B

    .line 278
    .line 279
    .line 280
    move-result-object v0

    .line 281
    array-length v6, v0

    .line 282
    if-eq v6, v7, :cond_a

    .line 283
    .line 284
    new-instance v6, Ljava/lang/StringBuilder;

    .line 285
    .line 286
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 287
    .line 288
    .line 289
    const-string v7, "Unexpected verifiedBootHash length: "

    .line 290
    .line 291
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 292
    .line 293
    .line 294
    array-length v0, v0

    .line 295
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 296
    .line 297
    .line 298
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 299
    .line 300
    .line 301
    move-result-object v0

    .line 302
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 303
    .line 304
    .line 305
    :try_start_e
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 306
    .line 307
    .line 308
    :try_start_f
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    .line 309
    .line 310
    .line 311
    :try_start_10
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 312
    .line 313
    .line 314
    move-result v0

    .line 315
    if-eqz v0, :cond_9

    .line 316
    .line 317
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_4

    .line 318
    .line 319
    .line 320
    return-object v4

    .line 321
    :catch_4
    move-exception v0

    .line 322
    goto :goto_5

    .line 323
    :cond_9
    return-object v4

    .line 324
    :goto_5
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 325
    .line 326
    .line 327
    return-object v4

    .line 328
    :cond_a
    :try_start_11
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 329
    .line 330
    .line 331
    :try_start_12
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_0
    .catchall {:try_start_12 .. :try_end_12} :catchall_0

    .line 332
    .line 333
    .line 334
    :try_start_13
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 335
    .line 336
    .line 337
    move-result v4

    .line 338
    if-eqz v4, :cond_b

    .line 339
    .line 340
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_5

    .line 341
    .line 342
    .line 343
    return-object v0

    .line 344
    :catch_5
    move-exception v3

    .line 345
    goto :goto_6

    .line 346
    :cond_b
    return-object v0

    .line 347
    :goto_6
    invoke-static {v2, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 348
    .line 349
    .line 350
    return-object v0

    .line 351
    :cond_c
    :try_start_14
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_1

    .line 352
    .line 353
    .line 354
    :try_start_15
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V

    .line 355
    .line 356
    .line 357
    const-string v0, "TEE attestation did not expose a RootOfTrust"

    .line 358
    .line 359
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_0
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    .line 360
    .line 361
    .line 362
    :try_start_16
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 363
    .line 364
    .line 365
    move-result v0

    .line 366
    if-eqz v0, :cond_d

    .line 367
    .line 368
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_6

    .line 369
    .line 370
    .line 371
    return-object v4

    .line 372
    :catch_6
    move-exception v0

    .line 373
    goto :goto_7

    .line 374
    :cond_d
    return-object v4

    .line 375
    :goto_7
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 376
    .line 377
    .line 378
    return-object v4

    .line 379
    :goto_8
    :try_start_17
    invoke-virtual {v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_3

    .line 380
    .line 381
    .line 382
    goto :goto_9

    .line 383
    :catchall_3
    move-exception v6

    .line 384
    :try_start_18
    invoke-virtual {v0, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 385
    .line 386
    .line 387
    :goto_9
    throw v0
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    .line 388
    :goto_a
    :try_start_19
    invoke-virtual {v8}, Lcom/android/internal/org/bouncycastle/asn1/ASN1InputStream;->close()V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_4

    .line 389
    .line 390
    .line 391
    goto :goto_b

    .line 392
    :catchall_4
    move-exception v6

    .line 393
    :try_start_1a
    invoke-virtual {v0, v6}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 394
    .line 395
    .line 396
    :goto_b
    throw v0

    .line 397
    :cond_e
    :goto_c
    const-string v0, "TEE probe did not return an X.509 leaf"

    .line 398
    .line 399
    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_0
    .catchall {:try_start_1a .. :try_end_1a} :catchall_0

    .line 400
    .line 401
    .line 402
    :try_start_1b
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 403
    .line 404
    .line 405
    move-result v0

    .line 406
    if-eqz v0, :cond_f

    .line 407
    .line 408
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_7

    .line 409
    .line 410
    .line 411
    return-object v4

    .line 412
    :catch_7
    move-exception v0

    .line 413
    goto :goto_d

    .line 414
    :cond_f
    return-object v4

    .line 415
    :goto_d
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 416
    .line 417
    .line 418
    return-object v4

    .line 419
    :catchall_5
    move-exception v0

    .line 420
    goto :goto_10

    .line 421
    :catch_8
    move-exception v0

    .line 422
    move-object v5, v4

    .line 423
    :goto_e
    :try_start_1c
    const-string v6, "TEE boot hash probe failed"

    .line 424
    .line 425
    invoke-static {v2, v6, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_0

    .line 426
    .line 427
    .line 428
    if-eqz v5, :cond_10

    .line 429
    .line 430
    :try_start_1d
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 431
    .line 432
    .line 433
    move-result v0

    .line 434
    if-eqz v0, :cond_10

    .line 435
    .line 436
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_9

    .line 437
    .line 438
    .line 439
    goto :goto_f

    .line 440
    :catch_9
    move-exception v0

    .line 441
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 442
    .line 443
    .line 444
    :cond_10
    :goto_f
    return-object v4

    .line 445
    :goto_10
    if-eqz v4, :cond_11

    .line 446
    .line 447
    :try_start_1e
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 448
    .line 449
    .line 450
    move-result v5

    .line 451
    if-eqz v5, :cond_11

    .line 452
    .line 453
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_a

    .line 454
    .line 455
    .line 456
    goto :goto_11

    .line 457
    :catch_a
    move-exception v3

    .line 458
    invoke-static {v2, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 459
    .line 460
    .line 461
    :cond_11
    :goto_11
    throw v0
.end method

.method public static d()[B
    .locals 5

    .line 1
    sget-object v0, Lcom/kousei/framework/i;->e:[B

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    const-class v0, Lcom/kousei/framework/i;

    .line 7
    .line 8
    monitor-enter v0

    .line 9
    :try_start_0
    sget-object v1, Lcom/kousei/framework/i;->e:[B

    .line 10
    .line 11
    if-nez v1, :cond_7

    .line 12
    .line 13
    const-string v1, "ro.boot.vbmeta.digest"

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    if-eqz v1, :cond_2

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    if-nez v3, :cond_2

    .line 27
    .line 28
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 29
    .line 30
    .line 31
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    const/16 v4, 0x40

    .line 33
    .line 34
    if-eq v3, v4, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    :try_start_1
    invoke-static {v1}, Lcom/kousei/framework/i;->h(Ljava/lang/String;)[B

    .line 38
    .line 39
    .line 40
    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    .line 43
    :try_start_2
    const-string v3, "AttestationUtils"

    .line 44
    .line 45
    const-string v4, "Failed to parse vbmeta.digest"

    .line 46
    .line 47
    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    :cond_2
    :goto_0
    if-nez v2, :cond_3

    .line 51
    .line 52
    sget-object v1, Lcom/kousei/framework/i;->c:Ljava/io/File;

    .line 53
    .line 54
    invoke-static {v1}, Lcom/kousei/framework/i;->j(Ljava/io/File;)[B

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    goto :goto_1

    .line 59
    :catchall_0
    move-exception v1

    .line 60
    goto :goto_2

    .line 61
    :cond_3
    :goto_1
    if-nez v2, :cond_4

    .line 62
    .line 63
    sget-boolean v1, Lcom/kousei/framework/i;->f:Z

    .line 64
    .line 65
    if-nez v1, :cond_4

    .line 66
    .line 67
    invoke-static {}, Lcom/kousei/framework/i;->c()[B

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    if-eqz v2, :cond_4

    .line 72
    .line 73
    sget-object v1, Lcom/kousei/framework/i;->c:Ljava/io/File;

    .line 74
    .line 75
    invoke-static {v1, v2}, Lcom/kousei/framework/i;->k(Ljava/io/File;[B)V

    .line 76
    .line 77
    .line 78
    :cond_4
    const/4 v1, 0x0

    .line 79
    if-nez v2, :cond_5

    .line 80
    .line 81
    invoke-static {}, Lcom/kousei/framework/i;->b()[B

    .line 82
    .line 83
    .line 84
    move-result-object v2

    .line 85
    if-eqz v2, :cond_5

    .line 86
    .line 87
    const/4 v1, 0x1

    .line 88
    :cond_5
    if-nez v2, :cond_6

    .line 89
    .line 90
    const-string v2, "AttestationUtils"

    .line 91
    .line 92
    const-string v3, "Failed to get boot hash from prop, disk, TEE, and keybox, using random bytes"

    .line 93
    .line 94
    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 95
    .line 96
    .line 97
    const/16 v2, 0x20

    .line 98
    .line 99
    new-array v2, v2, [B

    .line 100
    .line 101
    new-instance v3, Ljava/security/SecureRandom;

    .line 102
    .line 103
    invoke-direct {v3}, Ljava/security/SecureRandom;-><init>()V

    .line 104
    .line 105
    .line 106
    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 107
    .line 108
    .line 109
    sget-object v3, Lcom/kousei/framework/i;->c:Ljava/io/File;

    .line 110
    .line 111
    invoke-static {v3, v2}, Lcom/kousei/framework/i;->k(Ljava/io/File;[B)V

    .line 112
    .line 113
    .line 114
    :cond_6
    sput-boolean v1, Lcom/kousei/framework/i;->h:Z

    .line 115
    .line 116
    sput-object v2, Lcom/kousei/framework/i;->e:[B

    .line 117
    .line 118
    move-object v1, v2

    .line 119
    :cond_7
    monitor-exit v0

    .line 120
    return-object v1

    .line 121
    :goto_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 122
    throw v1
.end method

.method public static e()[B
    .locals 5

    .line 1
    sget-object v0, Lcom/kousei/framework/i;->d:[B

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    const-class v0, Lcom/kousei/framework/i;

    .line 7
    .line 8
    monitor-enter v0

    .line 9
    :try_start_0
    sget-object v1, Lcom/kousei/framework/i;->d:[B

    .line 10
    .line 11
    if-nez v1, :cond_6

    .line 12
    .line 13
    const-string v1, "ro.boot.vbmeta.public_key_digest"

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-static {v1, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    if-eqz v1, :cond_2

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    if-nez v3, :cond_2

    .line 27
    .line 28
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 29
    .line 30
    .line 31
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 32
    const/16 v4, 0x40

    .line 33
    .line 34
    if-eq v3, v4, :cond_1

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_1
    :try_start_1
    invoke-static {v1}, Lcom/kousei/framework/i;->h(Ljava/lang/String;)[B

    .line 38
    .line 39
    .line 40
    move-result-object v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 41
    goto :goto_0

    .line 42
    :catch_0
    move-exception v1

    .line 43
    :try_start_2
    const-string v3, "AttestationUtils"

    .line 44
    .line 45
    const-string v4, "Failed to parse vbmeta.public_key_digest"

    .line 46
    .line 47
    invoke-static {v3, v4, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    :cond_2
    :goto_0
    const/4 v1, 0x0

    .line 51
    if-nez v2, :cond_3

    .line 52
    .line 53
    invoke-static {}, Lcom/kousei/framework/i;->f()[B

    .line 54
    .line 55
    .line 56
    move-result-object v2

    .line 57
    if-eqz v2, :cond_3

    .line 58
    .line 59
    const/4 v1, 0x1

    .line 60
    goto :goto_1

    .line 61
    :catchall_0
    move-exception v1

    .line 62
    goto :goto_3

    .line 63
    :cond_3
    :goto_1
    if-nez v2, :cond_5

    .line 64
    .line 65
    sget-object v2, Lcom/kousei/framework/i;->b:Ljava/io/File;

    .line 66
    .line 67
    invoke-static {v2}, Lcom/kousei/framework/i;->j(Ljava/io/File;)[B

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    if-eqz v3, :cond_4

    .line 72
    .line 73
    goto :goto_2

    .line 74
    :cond_4
    const/16 v3, 0x20

    .line 75
    .line 76
    new-array v3, v3, [B

    .line 77
    .line 78
    new-instance v4, Ljava/security/SecureRandom;

    .line 79
    .line 80
    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v4, v3}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 84
    .line 85
    .line 86
    invoke-static {v2, v3}, Lcom/kousei/framework/i;->k(Ljava/io/File;[B)V

    .line 87
    .line 88
    .line 89
    :goto_2
    move-object v2, v3

    .line 90
    :cond_5
    sput-boolean v1, Lcom/kousei/framework/i;->g:Z

    .line 91
    .line 92
    sput-object v2, Lcom/kousei/framework/i;->d:[B

    .line 93
    .line 94
    move-object v1, v2

    .line 95
    :cond_6
    monitor-exit v0

    .line 96
    return-object v1

    .line 97
    :goto_3
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 98
    throw v1
.end method

.method public static f()[B
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    invoke-virtual {v1}, Lcom/kousei/framework/v0;->f()Lcom/kousei/framework/g0;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-eqz v1, :cond_3

    .line 11
    .line 12
    iget-object v2, v1, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 13
    .line 14
    invoke-virtual {v2}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_0
    const-string v2, "EC"

    .line 22
    .line 23
    invoke-virtual {v1, v2}, Lcom/kousei/framework/g0;->a(Ljava/lang/String;)Lcom/kousei/framework/f0;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    if-nez v2, :cond_1

    .line 28
    .line 29
    const-string v2, "RSA"

    .line 30
    .line 31
    invoke-virtual {v1, v2}, Lcom/kousei/framework/g0;->a(Ljava/lang/String;)Lcom/kousei/framework/f0;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    goto :goto_0

    .line 36
    :catch_0
    move-exception v1

    .line 37
    goto :goto_2

    .line 38
    :cond_1
    :goto_0
    if-eqz v2, :cond_3

    .line 39
    .line 40
    iget-object v1, v2, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eqz v2, :cond_2

    .line 47
    .line 48
    goto :goto_1

    .line 49
    :cond_2
    const-string v2, "SHA-256"

    .line 50
    .line 51
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    const/4 v3, 0x0

    .line 56
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v1

    .line 60
    check-cast v1, Ljava/security/cert/Certificate;

    .line 61
    .line 62
    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    invoke-virtual {v2, v1}, Ljava/security/MessageDigest;->digest([B)[B

    .line 67
    .line 68
    .line 69
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 70
    :cond_3
    :goto_1
    return-object v0

    .line 71
    :goto_2
    const-string v2, "AttestationUtils"

    .line 72
    .line 73
    const-string v3, "Failed to derive boot key from keybox issuer"

    .line 74
    .line 75
    invoke-static {v2, v3, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 76
    .line 77
    .line 78
    return-object v0
.end method

.method public static g([Ljava/lang/String;)[I
    .locals 11

    .line 1
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 6
    .line 7
    .line 8
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 9
    .line 10
    .line 11
    move-result-wide v1

    .line 12
    iget-wide v3, v0, Lcom/kousei/framework/v0;->i:J

    .line 13
    .line 14
    const-wide/16 v5, 0x0

    .line 15
    .line 16
    cmp-long v3, v3, v5

    .line 17
    .line 18
    const-wide/16 v7, 0x1388

    .line 19
    .line 20
    if-eqz v3, :cond_0

    .line 21
    .line 22
    iget-wide v3, v0, Lcom/kousei/framework/v0;->i:J

    .line 23
    .line 24
    sub-long/2addr v1, v3

    .line 25
    cmp-long v1, v1, v7

    .line 26
    .line 27
    if-gez v1, :cond_0

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_0
    iget-object v1, v0, Lcom/kousei/framework/v0;->g:Ljava/lang/Object;

    .line 31
    .line 32
    monitor-enter v1

    .line 33
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 34
    .line 35
    .line 36
    move-result-wide v2

    .line 37
    iget-wide v9, v0, Lcom/kousei/framework/v0;->i:J

    .line 38
    .line 39
    cmp-long v4, v9, v5

    .line 40
    .line 41
    if-eqz v4, :cond_1

    .line 42
    .line 43
    iget-wide v4, v0, Lcom/kousei/framework/v0;->i:J

    .line 44
    .line 45
    sub-long v4, v2, v4

    .line 46
    .line 47
    cmp-long v4, v4, v7

    .line 48
    .line 49
    if-ltz v4, :cond_2

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    goto/16 :goto_7

    .line 54
    .line 55
    :cond_1
    :goto_0
    iput-wide v2, v0, Lcom/kousei/framework/v0;->i:J

    .line 56
    .line 57
    invoke-virtual {v0}, Lcom/kousei/framework/v0;->q()V

    .line 58
    .line 59
    .line 60
    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    :goto_1
    iget-object v0, v0, Lcom/kousei/framework/v0;->j:Lcom/kousei/framework/u0;

    .line 62
    .line 63
    const/4 v1, 0x0

    .line 64
    if-eqz p0, :cond_4

    .line 65
    .line 66
    array-length v2, p0

    .line 67
    move v3, v1

    .line 68
    :goto_2
    if-ge v3, v2, :cond_4

    .line 69
    .line 70
    aget-object v4, p0, v3

    .line 71
    .line 72
    iget-object v5, v0, Lcom/kousei/framework/u0;->b:Ljava/util/Map;

    .line 73
    .line 74
    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    check-cast v4, Lcom/kousei/framework/s0;

    .line 79
    .line 80
    if-eqz v4, :cond_3

    .line 81
    .line 82
    goto :goto_3

    .line 83
    :cond_3
    add-int/lit8 v3, v3, 0x1

    .line 84
    .line 85
    goto :goto_2

    .line 86
    :cond_4
    iget-object v4, v0, Lcom/kousei/framework/u0;->a:Lcom/kousei/framework/s0;

    .line 87
    .line 88
    :goto_3
    if-eqz v4, :cond_5

    .line 89
    .line 90
    iget-object p0, v4, Lcom/kousei/framework/s0;->a:Ljava/lang/String;

    .line 91
    .line 92
    if-eqz p0, :cond_5

    .line 93
    .line 94
    invoke-static {p0, v1}, Lcom/kousei/framework/i;->i(Ljava/lang/String;Z)Ljava/lang/Integer;

    .line 95
    .line 96
    .line 97
    move-result-object p0

    .line 98
    if-eqz p0, :cond_5

    .line 99
    .line 100
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    .line 101
    .line 102
    .line 103
    move-result p0

    .line 104
    goto :goto_4

    .line 105
    :cond_5
    sget-object p0, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    .line 106
    .line 107
    invoke-static {v1}, Lcom/kousei/framework/i;->a(Z)I

    .line 108
    .line 109
    .line 110
    move-result p0

    .line 111
    :goto_4
    const/4 v0, 0x1

    .line 112
    if-eqz v4, :cond_6

    .line 113
    .line 114
    iget-object v1, v4, Lcom/kousei/framework/s0;->b:Ljava/lang/String;

    .line 115
    .line 116
    if-eqz v1, :cond_6

    .line 117
    .line 118
    invoke-static {v1, v0}, Lcom/kousei/framework/i;->i(Ljava/lang/String;Z)Ljava/lang/Integer;

    .line 119
    .line 120
    .line 121
    move-result-object v1

    .line 122
    if-eqz v1, :cond_6

    .line 123
    .line 124
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 125
    .line 126
    .line 127
    move-result v1

    .line 128
    goto :goto_5

    .line 129
    :cond_6
    sget-object v1, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    .line 130
    .line 131
    invoke-static {v0}, Lcom/kousei/framework/i;->a(Z)I

    .line 132
    .line 133
    .line 134
    move-result v1

    .line 135
    :goto_5
    if-eqz v4, :cond_7

    .line 136
    .line 137
    iget-object v2, v4, Lcom/kousei/framework/s0;->c:Ljava/lang/String;

    .line 138
    .line 139
    if-eqz v2, :cond_7

    .line 140
    .line 141
    invoke-static {v2, v0}, Lcom/kousei/framework/i;->i(Ljava/lang/String;Z)Ljava/lang/Integer;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    if-eqz v2, :cond_7

    .line 146
    .line 147
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 148
    .line 149
    .line 150
    move-result v0

    .line 151
    goto :goto_6

    .line 152
    :cond_7
    sget-object v2, Landroid/os/Build$VERSION;->SECURITY_PATCH:Ljava/lang/String;

    .line 153
    .line 154
    invoke-static {v0}, Lcom/kousei/framework/i;->a(Z)I

    .line 155
    .line 156
    .line 157
    move-result v0

    .line 158
    :goto_6
    filled-new-array {p0, v1, v0}, [I

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    return-object p0

    .line 163
    :goto_7
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 164
    throw p0
.end method

.method public static h(Ljava/lang/String;)[B
    .locals 6

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    and-int/lit8 v1, v0, 0x1

    .line 6
    .line 7
    if-nez v1, :cond_2

    .line 8
    .line 9
    div-int/lit8 v1, v0, 0x2

    .line 10
    .line 11
    new-array v1, v1, [B

    .line 12
    .line 13
    const/4 v2, 0x0

    .line 14
    :goto_0
    if-ge v2, v0, :cond_1

    .line 15
    .line 16
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    .line 17
    .line 18
    .line 19
    move-result v3

    .line 20
    const/16 v4, 0x10

    .line 21
    .line 22
    invoke-static {v3, v4}, Ljava/lang/Character;->digit(CI)I

    .line 23
    .line 24
    .line 25
    move-result v3

    .line 26
    add-int/lit8 v5, v2, 0x1

    .line 27
    .line 28
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    .line 29
    .line 30
    .line 31
    move-result v5

    .line 32
    invoke-static {v5, v4}, Ljava/lang/Character;->digit(CI)I

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-ltz v3, :cond_0

    .line 37
    .line 38
    if-ltz v4, :cond_0

    .line 39
    .line 40
    div-int/lit8 v5, v2, 0x2

    .line 41
    .line 42
    shl-int/lit8 v3, v3, 0x4

    .line 43
    .line 44
    or-int/2addr v3, v4

    .line 45
    int-to-byte v3, v3

    .line 46
    aput-byte v3, v1, v5

    .line 47
    .line 48
    add-int/lit8 v2, v2, 0x2

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 52
    .line 53
    const-string v0, "Invalid hexadecimal character"

    .line 54
    .line 55
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    throw p0

    .line 59
    :cond_1
    return-object v1

    .line 60
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 61
    .line 62
    const-string v0, "Odd hexadecimal length"

    .line 63
    .line 64
    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p0
.end method

.method public static i(Ljava/lang/String;Z)Ljava/lang/Integer;
    .locals 10

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_8

    .line 3
    .line 4
    const-string v1, "no"

    .line 5
    .line 6
    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 7
    .line 8
    .line 9
    move-result v1

    .line 10
    if-nez v1, :cond_8

    .line 11
    .line 12
    const-string v1, "prop"

    .line 13
    .line 14
    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    goto/16 :goto_5

    .line 21
    .line 22
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    const-string v2, "-"

    .line 27
    .line 28
    const-string v3, ""

    .line 29
    .line 30
    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    const/4 v3, 0x2

    .line 39
    const/4 v4, 0x0

    .line 40
    const/4 v5, 0x1

    .line 41
    const/4 v6, 0x6

    .line 42
    const/16 v7, 0x8

    .line 43
    .line 44
    if-eq v2, v7, :cond_2

    .line 45
    .line 46
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v2

    .line 50
    if-eq v2, v6, :cond_2

    .line 51
    .line 52
    :cond_1
    :goto_0
    move-object v6, v0

    .line 53
    goto :goto_3

    .line 54
    :cond_2
    move v2, v4

    .line 55
    :goto_1
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 56
    .line 57
    .line 58
    move-result v8

    .line 59
    if-ge v2, v8, :cond_4

    .line 60
    .line 61
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    .line 62
    .line 63
    .line 64
    move-result v8

    .line 65
    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    .line 66
    .line 67
    .line 68
    move-result v8

    .line 69
    if-nez v8, :cond_3

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_4
    const/4 v2, 0x4

    .line 76
    invoke-virtual {v1, v4, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v8

    .line 80
    invoke-static {v8}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 81
    .line 82
    .line 83
    move-result v8

    .line 84
    invoke-virtual {v1, v2, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    .line 93
    .line 94
    .line 95
    move-result v9

    .line 96
    if-ne v9, v7, :cond_5

    .line 97
    .line 98
    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v1

    .line 102
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    goto :goto_2

    .line 107
    :cond_5
    move v1, v5

    .line 108
    :goto_2
    if-lt v8, v5, :cond_1

    .line 109
    .line 110
    if-lt v2, v5, :cond_1

    .line 111
    .line 112
    const/16 v6, 0xc

    .line 113
    .line 114
    if-gt v2, v6, :cond_1

    .line 115
    .line 116
    if-lt v1, v5, :cond_1

    .line 117
    .line 118
    invoke-static {v8, v2}, Ljava/time/YearMonth;->of(II)Ljava/time/YearMonth;

    .line 119
    .line 120
    .line 121
    move-result-object v6

    .line 122
    invoke-virtual {v6}, Ljava/time/YearMonth;->lengthOfMonth()I

    .line 123
    .line 124
    .line 125
    move-result v6

    .line 126
    if-gt v1, v6, :cond_1

    .line 127
    .line 128
    const/4 v6, 0x3

    .line 129
    new-array v6, v6, [I

    .line 130
    .line 131
    aput v8, v6, v4

    .line 132
    .line 133
    aput v2, v6, v5

    .line 134
    .line 135
    aput v1, v6, v3

    .line 136
    .line 137
    :goto_3
    if-nez v6, :cond_6

    .line 138
    .line 139
    const-string p1, "Invalid patch level: "

    .line 140
    .line 141
    invoke-virtual {p1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    const-string p1, "AttestationUtils"

    .line 146
    .line 147
    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 148
    .line 149
    .line 150
    return-object v0

    .line 151
    :cond_6
    if-eqz p1, :cond_7

    .line 152
    .line 153
    aget p0, v6, v4

    .line 154
    .line 155
    mul-int/lit16 p0, p0, 0x2710

    .line 156
    .line 157
    aget p1, v6, v5

    .line 158
    .line 159
    mul-int/lit8 p1, p1, 0x64

    .line 160
    .line 161
    add-int/2addr p1, p0

    .line 162
    aget p0, v6, v3

    .line 163
    .line 164
    add-int/2addr p1, p0

    .line 165
    goto :goto_4

    .line 166
    :cond_7
    aget p0, v6, v4

    .line 167
    .line 168
    mul-int/lit8 p0, p0, 0x64

    .line 169
    .line 170
    aget p1, v6, v5

    .line 171
    .line 172
    add-int/2addr p1, p0

    .line 173
    :goto_4
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 174
    .line 175
    .line 176
    move-result-object p0

    .line 177
    return-object p0

    .line 178
    :cond_8
    :goto_5
    return-object v0
.end method

.method public static j(Ljava/io/File;)[B
    .locals 6

    .line 1
    const-string v0, "AttestationUtils"

    .line 2
    .line 3
    const-string v1, "Persisted value at "

    .line 4
    .line 5
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    const/4 v3, 0x0

    .line 10
    if-nez v2, :cond_0

    .line 11
    .line 12
    return-object v3

    .line 13
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 14
    .line 15
    .line 16
    move-result-object v2

    .line 17
    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    .line 18
    .line 19
    .line 20
    move-result-object v2

    .line 21
    array-length v4, v2

    .line 22
    const/16 v5, 0x20

    .line 23
    .line 24
    if-ne v4, v5, :cond_1

    .line 25
    .line 26
    return-object v2

    .line 27
    :cond_1
    new-instance v4, Ljava/lang/StringBuilder;

    .line 28
    .line 29
    invoke-direct {v4, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    const-string v1, " has unexpected length "

    .line 36
    .line 37
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    array-length v1, v2

    .line 41
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string v1, ", ignoring"

    .line 45
    .line 46
    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v1

    .line 53
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    .line 55
    .line 56
    goto :goto_0

    .line 57
    :catch_0
    move-exception v1

    .line 58
    new-instance v2, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    const-string v4, "Failed to read persisted value from "

    .line 61
    .line 62
    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    invoke-static {v0, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 73
    .line 74
    .line 75
    :goto_0
    return-object v3
.end method

.method public static k(Ljava/io/File;[B)V
    .locals 6

    .line 1
    const-string v0, "AttestationUtils"

    .line 2
    .line 3
    const-string v1, "Failed to rename "

    .line 4
    .line 5
    const-string v2, "Failed to create "

    .line 6
    .line 7
    :try_start_0
    sget-object v3, Lcom/kousei/framework/i;->a:Ljava/io/File;

    .line 8
    .line 9
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    .line 10
    .line 11
    .line 12
    move-result v4

    .line 13
    if-nez v4, :cond_0

    .line 14
    .line 15
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 16
    .line 17
    .line 18
    move-result v4

    .line 19
    if-nez v4, :cond_0

    .line 20
    .line 21
    new-instance p1, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 34
    .line 35
    .line 36
    return-void

    .line 37
    :catch_0
    move-exception p1

    .line 38
    goto :goto_1

    .line 39
    :cond_0
    new-instance v2, Ljava/io/File;

    .line 40
    .line 41
    new-instance v4, Ljava/lang/StringBuilder;

    .line 42
    .line 43
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 44
    .line 45
    .line 46
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v5

    .line 50
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string v5, ".tmp"

    .line 54
    .line 55
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v4

    .line 62
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    new-instance v3, Ljava/io/FileOutputStream;

    .line 66
    .line 67
    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 68
    .line 69
    .line 70
    :try_start_1
    invoke-virtual {v3, p1}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 71
    .line 72
    .line 73
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v2, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 77
    .line 78
    .line 79
    move-result p1

    .line 80
    if-nez p1, :cond_1

    .line 81
    .line 82
    new-instance p1, Ljava/lang/StringBuilder;

    .line 83
    .line 84
    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 88
    .line 89
    .line 90
    const-string v1, " to "

    .line 91
    .line 92
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 103
    .line 104
    .line 105
    return-void

    .line 106
    :cond_1
    const/4 p1, 0x1

    .line 107
    invoke-virtual {p0, p1, p1}, Ljava/io/File;->setReadable(ZZ)Z

    .line 108
    .line 109
    .line 110
    invoke-virtual {p0, p1, p1}, Ljava/io/File;->setWritable(ZZ)Z
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 111
    .line 112
    .line 113
    return-void

    .line 114
    :catchall_0
    move-exception p1

    .line 115
    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 116
    .line 117
    .line 118
    goto :goto_0

    .line 119
    :catchall_1
    move-exception v1

    .line 120
    :try_start_4
    invoke-virtual {p1, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 124
    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 125
    .line 126
    const-string v2, "Failed to persist value to "

    .line 127
    .line 128
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 132
    .line 133
    .line 134
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 135
    .line 136
    .line 137
    move-result-object p0

    .line 138
    invoke-static {v0, p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 139
    .line 140
    .line 141
    return-void
.end method
