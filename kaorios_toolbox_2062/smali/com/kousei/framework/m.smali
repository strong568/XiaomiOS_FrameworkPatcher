.class public final Lcom/kousei/framework/m;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Lcom/android/internal/org/bouncycastle/operator/ContentSigner;


# instance fields
.field public final a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

.field public final b:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

.field public final c:Ljava/io/ByteArrayOutputStream;


# direct methods
.method public constructor <init>(Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/kousei/framework/m;->a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/kousei/framework/m;->b:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

    .line 7
    .line 8
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    .line 9
    .line 10
    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lcom/kousei/framework/m;->c:Ljava/io/ByteArrayOutputStream;

    .line 14
    .line 15
    return-void
.end method


# virtual methods
.method public final getAlgorithmIdentifier()Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/kousei/framework/m;->a:Lcom/android/internal/org/bouncycastle/asn1/x509/AlgorithmIdentifier;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getOutputStream()Ljava/io/OutputStream;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/kousei/framework/m;->c:Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    return-object p0
.end method

.method public final getSignature()[B
    .locals 4

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/kousei/framework/m;->c:Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const-string v1, "SHA-256"

    .line 8
    .line 9
    invoke-static {v1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1, v0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    new-instance v1, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;

    .line 18
    .line 19
    new-instance v2, Lcom/kousei/framework/l;

    .line 20
    .line 21
    invoke-direct {v2}, Lcom/kousei/framework/l;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-direct {v1, v2}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;-><init>(Lcom/android/internal/org/bouncycastle/crypto/signers/DSAKCalculator;)V

    .line 25
    .line 26
    .line 27
    iget-object p0, p0, Lcom/kousei/framework/m;->b:Lcom/android/internal/org/bouncycastle/crypto/params/ECPrivateKeyParameters;

    .line 28
    .line 29
    const/4 v2, 0x1

    .line 30
    invoke-virtual {v1, v2, p0}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;->init(ZLcom/android/internal/org/bouncycastle/crypto/CipherParameters;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v1, v0}, Lcom/android/internal/org/bouncycastle/crypto/signers/ECDSASigner;->generateSignature([B)[Ljava/math/BigInteger;

    .line 34
    .line 35
    .line 36
    move-result-object p0

    .line 37
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    .line 38
    .line 39
    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 40
    .line 41
    .line 42
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 43
    .line 44
    const/4 v3, 0x0

    .line 45
    aget-object v3, p0, v3

    .line 46
    .line 47
    invoke-direct {v1, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    .line 48
    .line 49
    .line 50
    invoke-virtual {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 51
    .line 52
    .line 53
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 54
    .line 55
    aget-object p0, p0, v2

    .line 56
    .line 57
    invoke-direct {v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 61
    .line 62
    .line 63
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    .line 64
    .line 65
    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    .line 69
    .line 70
    .line 71
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 72
    return-object p0

    .line 73
    :catch_0
    move-exception p0

    .line 74
    new-instance v0, Ljava/lang/RuntimeException;

    .line 75
    .line 76
    const-string v1, "Failed to generate ECDSA signature"

    .line 77
    .line 78
    invoke-direct {v0, v1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 79
    .line 80
    .line 81
    throw v0
.end method
