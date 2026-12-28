.class public final Lcom/kousei/framework/n;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Lcom/android/internal/org/bouncycastle/operator/ContentSigner;


# instance fields
.field public final a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field public final b:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

.field public final c:Ljava/io/ByteArrayOutputStream;


# direct methods
.method public constructor <init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/kousei/framework/n;->a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/kousei/framework/n;->b:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

    .line 7
    .line 8
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lcom/kousei/framework/n;->c:Ljava/io/ByteArrayOutputStream;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final getAlgorithmIdentifier()Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/kousei/framework/n;->a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getOutputStream()Ljava/io/OutputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/kousei/framework/n;->c:Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getSignature()[B
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/kousei/framework/n;->c:Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;

    .line 8
    .line 9
    new-instance v2, Lcom/android/internal/org/bouncycastle/crypto/digests/SHA256Digest;

    .line 10
    .line 11
    invoke-direct {v2}, Lcom/android/internal/org/bouncycastle/crypto/digests/SHA256Digest;-><init>()V

    .line 12
    .line 13
    .line 14
    invoke-direct {v1, v2}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;-><init>(Lcom/android/internal/org/bouncycastle/crypto/Digest;)V

    .line 15
    .line 16
    .line 17
    iget-object p0, p0, Lcom/kousei/framework/n;->b:Lcom/android/internal/org/bouncycastle/crypto/params/RSAKeyParameters;

    .line 18
    .line 19
    const/4 v2, 0x1

    .line 20
    invoke-virtual {v1, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->init(ZLcom/android/internal/org/bouncycastle/crypto/CipherParameters;)V

    .line 21
    .line 22
    .line 23
    array-length p0, v0

    .line 24
    const/4 v2, 0x0

    .line 25
    invoke-virtual {v1, v0, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->update([BII)V

    .line 26
    .line 27
    .line 28
    invoke-virtual {v1}, Lcom/android/internal/org/bouncycastle/crypto/signers/RSADigestSigner;->generateSignature()[B

    .line 29
    .line 30
    .line 31
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    return-object p0

    .line 33
    :catch_0
    move-exception p0

    .line 34
    new-instance v0, Ljava/lang/RuntimeException;

    .line 35
    .line 36
    const-string v1, "Failed to generate RSA signature"

    .line 37
    .line 38
    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 39
    .line 40
    .line 41
    throw v0
.end method
