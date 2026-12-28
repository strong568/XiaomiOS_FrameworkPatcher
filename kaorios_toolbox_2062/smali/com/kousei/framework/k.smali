.class public abstract Lcom/kousei/framework/k;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final a:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 2
    .line 3
    const-string v1, "1.3.6.1.4.1.11129.2.1.17"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/kousei/framework/k;->a:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    .line 9
    .line 10
    return-void
.end method

.method public static a(Ljava/security/KeyPair;Lcom/kousei/framework/f0;Lcom/kousei/framework/j;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;II)Ljava/security/cert/X509Certificate;
    .locals 23

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p4

    .line 1
    iget-object v4, v1, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    iget-object v0, v2, Lcom/kousei/framework/j;->c:Ljava/math/BigInteger;

    iget-object v5, v2, Lcom/kousei/framework/j;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    :goto_0
    move-object v8, v0

    goto :goto_1

    .line 2
    :cond_0
    sget-object v0, Ljava/math/BigInteger;->ONE:Ljava/math/BigInteger;

    goto :goto_0

    .line 3
    :goto_1
    iget-object v0, v2, Lcom/kousei/framework/j;->d:Ljava/util/Date;

    if-eqz v0, :cond_1

    :goto_2
    move-object v9, v0

    goto :goto_3

    .line 4
    :cond_1
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0}, Ljava/util/Date;-><init>()V

    goto :goto_2

    .line 5
    :goto_3
    iget-object v0, v2, Lcom/kousei/framework/j;->e:Ljava/util/Date;

    const/4 v13, 0x0

    if-eqz v0, :cond_2

    :goto_4
    move-object v10, v0

    goto :goto_5

    .line 6
    :cond_2
    invoke-virtual {v4, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    invoke-virtual {v0}, Ljava/security/cert/X509Certificate;->getNotAfter()Ljava/util/Date;

    move-result-object v0

    goto :goto_4

    .line 7
    :goto_5
    iget-object v0, v2, Lcom/kousei/framework/j;->f:Ljavax/security/auth/x500/X500Principal;

    if-eqz v0, :cond_3

    .line 8
    invoke-virtual {v0}, Ljavax/security/auth/x500/X500Principal;->getEncoded()[B

    move-result-object v0

    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v0

    :goto_6
    move-object v11, v0

    goto :goto_7

    :cond_3
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    const-string v6, "CN=Android Keystore Key"

    invoke-direct {v0, v6}, Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;-><init>(Ljava/lang/String;)V

    goto :goto_6

    .line 9
    :goto_7
    invoke-virtual/range {p0 .. p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    move-result-object v0

    .line 10
    invoke-static {v0}, Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;->getInstance(Ljava/lang/Object;)Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;

    move-result-object v12

    .line 11
    new-instance v6, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    move-object/from16 v7, p3

    invoke-direct/range {v6 .. v12}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;-><init>(Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Ljava/math/BigInteger;Ljava/util/Date;Ljava/util/Date;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;Lcom/android/internal/org/bouncycastle/asn1/x509/SubjectPublicKeyInfo;)V

    .line 12
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    move v7, v13

    move v8, v7

    :goto_8
    const/4 v9, 0x7

    const/4 v10, 0x6

    const/4 v11, 0x5

    const/4 v12, 0x2

    const/4 v14, 0x1

    if-ge v8, v0, :cond_9

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    add-int/lit8 v8, v8, 0x1

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-eq v15, v14, :cond_8

    if-eq v15, v12, :cond_7

    if-eq v15, v11, :cond_6

    if-eq v15, v10, :cond_5

    if-eq v15, v9, :cond_4

    goto :goto_8

    :cond_4
    or-int/lit8 v7, v7, 0x4

    goto :goto_8

    :cond_5
    or-int/lit8 v7, v7, 0x8

    goto :goto_8

    :cond_6
    or-int/lit8 v7, v7, 0x20

    goto :goto_8

    :cond_7
    or-int/lit16 v7, v7, 0x80

    goto :goto_8

    :cond_8
    or-int/lit8 v7, v7, 0x10

    goto :goto_8

    :cond_9
    if-eqz v7, :cond_a

    .line 13
    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;->keyUsage:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;

    invoke-direct {v8, v7}, Lcom/android/internal/org/bouncycastle/asn1/x509/KeyUsage;-><init>(I)V

    invoke-virtual {v6, v0, v14, v8}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 14
    :cond_a
    const-string v7, "CertificateGenerator"

    :try_start_0
    invoke-static {}, Lcom/kousei/framework/i;->e()[B

    move-result-object v0

    .line 15
    invoke-static {}, Lcom/kousei/framework/i;->d()[B

    move-result-object v8

    const/4 v15, 0x4

    move/from16 p0, v9

    .line 16
    new-array v9, v15, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    move/from16 p3, v10

    new-instance v10, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v10, v0}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v10, v9, v13

    sget-object v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;->TRUE:Lcom/android/internal/org/bouncycastle/asn1/ASN1Boolean;

    aput-object v0, v9, v14

    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v0, v13}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    aput-object v0, v9, v12

    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-direct {v0, v8}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    const/4 v8, 0x3

    aput-object v0, v9, v8

    .line 17
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v0, v9}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 18
    iget-object v9, v2, Lcom/kousei/framework/j;->m:[Ljava/lang/String;

    iget-object v10, v2, Lcom/kousei/framework/j;->k:Ljava/util/ArrayList;

    move/from16 v16, v11

    iget-object v11, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    move/from16 v17, v12

    iget-object v12, v2, Lcom/kousei/framework/j;->j:Ljava/util/ArrayList;

    invoke-static {v9}, Lcom/kousei/framework/i;->g([Ljava/lang/String;)[I

    move-result-object v9

    move/from16 v18, v15

    .line 19
    new-instance v15, Ljava/util/TreeMap;

    invoke-direct {v15}, Ljava/util/TreeMap;-><init>()V

    .line 20
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v19

    if-nez v19, :cond_b

    move/from16 v19, v13

    .line 21
    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static {v5}, Lcom/kousei/framework/k;->f(Ljava/util/ArrayList;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v5

    invoke-virtual {v15, v13, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :catch_0
    move-exception v0

    goto/16 :goto_13

    :cond_b
    move/from16 v19, v13

    .line 22
    :goto_9
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v13, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget v14, v2, Lcom/kousei/framework/j;->b:I

    move/from16 v21, v8

    move-object/from16 v22, v9

    int-to-long v8, v14

    invoke-direct {v13, v8, v9}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v5, v13}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 23
    invoke-static/range {v21 .. v21}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget v9, v2, Lcom/kousei/framework/j;->a:I

    int-to-long v13, v9

    invoke-direct {v8, v13, v14}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v5, v8}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    invoke-virtual {v12}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    .line 25
    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v12}, Lcom/kousei/framework/k;->f(Ljava/util/ArrayList;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v8

    invoke-virtual {v15, v5, v8}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 26
    :cond_c
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_d

    .line 27
    invoke-static/range {p3 .. p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v11}, Lcom/kousei/framework/k;->f(Ljava/util/ArrayList;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v8

    invoke-virtual {v15, v5, v8}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    :cond_d
    iget v5, v2, Lcom/kousei/framework/j;->b:I

    const/16 v8, 0xc8

    move/from16 v9, v21

    if-ne v5, v9, :cond_13

    const/16 v5, 0xa

    .line 29
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 30
    invoke-virtual {v2}, Lcom/kousei/framework/j;->a()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {v10}, Ljava/lang/String;->hashCode()I

    move-result v11

    const/4 v12, -0x1

    sparse-switch v11, :sswitch_data_0

    goto :goto_a

    :sswitch_0
    const-string v11, "secp521r1"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_e

    goto :goto_a

    :cond_e
    move/from16 v12, v18

    goto :goto_a

    :sswitch_1
    const-string v11, "secp384r1"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_f

    goto :goto_a

    :cond_f
    const/4 v12, 0x3

    goto :goto_a

    :sswitch_2
    const-string v11, "secp256r1"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_10

    goto :goto_a

    :cond_10
    move/from16 v12, v17

    goto :goto_a

    :sswitch_3
    const-string v11, "secp224r1"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_11

    goto :goto_a

    :cond_11
    const/4 v12, 0x1

    goto :goto_a

    :sswitch_4
    const-string v11, "prime256v1"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12

    goto :goto_a

    :cond_12
    move/from16 v12, v19

    :goto_a
    packed-switch v12, :pswitch_data_0

    .line 31
    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "Unsupported EC curve: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/kousei/framework/j;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_0
    const/4 v10, 0x3

    goto :goto_b

    :pswitch_1
    move/from16 v10, v17

    goto :goto_b

    :pswitch_2
    move/from16 v10, v19

    goto :goto_b

    :pswitch_3
    const/4 v10, 0x1

    :goto_b
    int-to-long v10, v10

    .line 32
    invoke-direct {v9, v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v5, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_13
    const/4 v9, 0x1

    if-ne v5, v9, :cond_15

    .line 33
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    iget-object v11, v2, Lcom/kousei/framework/j;->g:Ljava/math/BigInteger;

    if-eqz v11, :cond_14

    goto :goto_c

    .line 34
    :cond_14
    sget-object v11, Ljava/security/spec/RSAKeyGenParameterSpec;->F4:Ljava/math/BigInteger;

    :goto_c
    invoke-direct {v9, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(Ljava/math/BigInteger;)V

    .line 35
    invoke-virtual {v15, v5, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 36
    invoke-virtual {v10}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_15

    const/16 v5, 0xcb

    .line 37
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-static {v10}, Lcom/kousei/framework/k;->f(Ljava/util/ArrayList;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    move-result-object v9

    invoke-virtual {v15, v5, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_15
    :goto_d
    const/16 v5, 0x1f7

    .line 38
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    sget-object v9, Lcom/android/internal/org/bouncycastle/asn1/DERNull;->INSTANCE:Lcom/android/internal/org/bouncycastle/asn1/DERNull;

    invoke-virtual {v15, v5, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v5, 0x2be

    .line 39
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const-wide/16 v10, 0x0

    invoke-direct {v9, v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v5, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v5, 0x2c0

    .line 40
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v15, v5, v0}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2c1

    .line 41
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 42
    sget v9, Landroid/os/Build$VERSION;->SDK_INT:I

    packed-switch v9, :pswitch_data_1

    add-int/lit8 v9, v9, -0x14

    mul-int/lit16 v9, v9, 0x2710

    goto :goto_e

    :pswitch_4
    const v9, 0x249f0

    goto :goto_e

    :pswitch_5
    const v9, 0x222e0

    goto :goto_e

    :pswitch_6
    const v9, 0x1fbd0

    goto :goto_e

    :pswitch_7
    const v9, 0x1d524

    goto :goto_e

    :pswitch_8
    const v9, 0x1d4c0

    :goto_e
    int-to-long v9, v9

    .line 43
    invoke-direct {v5, v9, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2c2

    .line 44
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v9, v22, v19

    int-to-long v9, v9

    invoke-direct {v5, v9, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 45
    iget-object v0, v2, Lcom/kousei/framework/j;->o:[B

    if-eqz v0, :cond_16

    const/16 v0, 0x2c6

    .line 46
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v9, v2, Lcom/kousei/framework/j;->o:[B

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 47
    :cond_16
    iget-object v0, v2, Lcom/kousei/framework/j;->p:[B

    if-eqz v0, :cond_17

    const/16 v0, 0x2c7

    .line 48
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v9, v2, Lcom/kousei/framework/j;->p:[B

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 49
    :cond_17
    iget-object v0, v2, Lcom/kousei/framework/j;->q:[B

    if-eqz v0, :cond_18

    const/16 v0, 0x2c8

    .line 50
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v9, v2, Lcom/kousei/framework/j;->q:[B

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 51
    :cond_18
    iget-object v0, v2, Lcom/kousei/framework/j;->r:[B

    if-eqz v0, :cond_19

    const/16 v0, 0x2cc

    .line 52
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v9, v2, Lcom/kousei/framework/j;->r:[B

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 53
    :cond_19
    iget-object v0, v2, Lcom/kousei/framework/j;->s:[B

    if-eqz v0, :cond_1a

    const/16 v0, 0x2cd

    .line 54
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    iget-object v9, v2, Lcom/kousei/framework/j;->s:[B

    invoke-direct {v5, v9}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    const/16 v0, 0x2ce

    .line 55
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    const/16 v20, 0x1

    aget v9, v22, v20

    int-to-long v9, v9

    invoke-direct {v5, v9, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v0, 0x2cf

    .line 56
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    aget v9, v22, v17

    int-to-long v9, v9

    invoke-direct {v5, v9, v10}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v15, v0, v5}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 57
    new-instance v5, Ljava/util/TreeMap;

    invoke-direct {v5}, Ljava/util/TreeMap;-><init>()V

    const/16 v0, 0x2bd

    .line 58
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-direct {v9, v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    invoke-virtual {v5, v0, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v0, 0x2c5

    .line 59
    :try_start_2
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v9, v2, Lcom/kousei/framework/j;->m:[Ljava/lang/String;

    move/from16 v10, p5

    invoke-static {v10, v9}, Lcom/kousei/framework/k;->b(I[Ljava/lang/String;)Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    move-result-object v9

    invoke-virtual {v5, v0, v9}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_f

    :catchall_0
    move-exception v0

    .line 60
    :try_start_3
    const-string v9, "Failed to create application ID"

    invoke-static {v7, v9, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_f
    const/16 v0, 0x8

    .line 61
    new-array v0, v0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 62
    sget v10, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x190

    packed-switch v10, :pswitch_data_2

    move v14, v13

    goto :goto_10

    :pswitch_9
    const/16 v14, 0x12c

    goto :goto_10

    :pswitch_a
    move v14, v8

    goto :goto_10

    :pswitch_b
    const/16 v14, 0x64

    :goto_10
    int-to-long v11, v14

    .line 63
    invoke-direct {v9, v11, v12}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v9, v0, v19

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v9, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    const/16 v20, 0x1

    aput-object v9, v0, v20

    new-instance v9, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    packed-switch v10, :pswitch_data_3

    move v8, v13

    goto :goto_11

    :pswitch_c
    const/16 v8, 0x12c

    goto :goto_11

    :pswitch_d
    const/16 v8, 0x64

    :goto_11
    :pswitch_e
    int-to-long v10, v8

    .line 64
    invoke-direct {v9, v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    aput-object v9, v0, v17

    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;

    invoke-direct {v8, v3}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Enumerated;-><init>(I)V

    const/16 v21, 0x3

    aput-object v8, v0, v21

    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    .line 65
    iget-object v2, v2, Lcom/kousei/framework/j;->n:[B

    if-eqz v2, :cond_1b

    move-object v8, v2

    move/from16 v2, v19

    goto :goto_12

    :cond_1b
    move/from16 v2, v19

    new-array v8, v2, [B

    :goto_12
    invoke-direct {v3, v8}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v3, v0, v18

    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    new-array v8, v2, [B

    invoke-direct {v3, v8}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    aput-object v3, v0, v16

    .line 66
    invoke-static {v5}, Lcom/kousei/framework/k;->e(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v2

    aput-object v2, v0, p3

    .line 67
    invoke-static {v15}, Lcom/kousei/framework/k;->e(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    move-result-object v2

    aput-object v2, v0, p0

    .line 68
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    invoke-direct {v2, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 69
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    invoke-virtual {v2}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    .line 70
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;

    sget-object v3, Lcom/kousei/framework/k;->a:Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;

    const/4 v5, 0x0

    invoke-direct {v2, v3, v5, v0}, Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1ObjectIdentifier;ZLcom/android/internal/org/bouncycastle/asn1/ASN1OctetString;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 71
    invoke-virtual {v6, v2}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->addExtension(Lcom/android/internal/org/bouncycastle/asn1/x509/Extension;)Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;

    .line 72
    iget-object v0, v1, Lcom/kousei/framework/f0;->b:Ljava/security/KeyPair;

    invoke-virtual {v0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v0

    invoke-static {v0}, Lcom/kousei/framework/o;->b(Ljava/security/PrivateKey;)Lcom/android/internal/org/bouncycastle/operator/ContentSigner;

    move-result-object v0

    .line 73
    invoke-virtual {v6, v0}, Lcom/android/internal/org/bouncycastle/cert/X509v3CertificateBuilder;->build(Lcom/android/internal/org/bouncycastle/operator/ContentSigner;)Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    move-result-object v0

    .line 74
    const-string v1, "X.509"

    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    move-result-object v1

    .line 75
    new-instance v2, Ljava/io/ByteArrayInputStream;

    .line 76
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getEncoded()[B

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 77
    invoke-virtual {v1, v2}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    move-result-object v0

    check-cast v0, Ljava/security/cert/X509Certificate;

    const/4 v2, 0x0

    .line 78
    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/security/cert/X509Certificate;

    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getPublicKey()Ljava/security/PublicKey;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/security/cert/Certificate;->verify(Ljava/security/PublicKey;)V

    return-object v0

    .line 79
    :goto_13
    const-string v1, "Failed to build attestation extension"

    invoke-static {v7, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 80
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x48cf7311 -> :sswitch_4
        -0x326b9bec -> :sswitch_3
        -0x326a374d -> :sswitch_2
        -0x325aca31 -> :sswitch_1
        -0x324160ac -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1f
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1f
        :pswitch_b
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_9
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1f
        :pswitch_d
        :pswitch_d
        :pswitch_e
        :pswitch_c
        :pswitch_c
    .end packed-switch
.end method

.method public static b(I[Ljava/lang/String;)Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;
    .locals 12

    .line 1
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    :cond_0
    if-eqz v0, :cond_b

    .line 22
    .line 23
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    if-eqz v0, :cond_a

    .line 28
    .line 29
    invoke-static {}, Landroid/os/Process;->myUid()I

    .line 30
    .line 31
    .line 32
    move-result v1

    .line 33
    if-ne p0, v1, :cond_1

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 p1, 0x0

    .line 37
    :goto_0
    if-eqz p1, :cond_2

    .line 38
    .line 39
    array-length v1, p1

    .line 40
    if-nez v1, :cond_3

    .line 41
    .line 42
    :cond_2
    invoke-virtual {v0, p0}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    :cond_3
    if-eqz p1, :cond_9

    .line 47
    .line 48
    array-length v1, p1

    .line 49
    if-eqz v1, :cond_9

    .line 50
    .line 51
    new-instance p0, Ljava/util/ArrayList;

    .line 52
    .line 53
    array-length v1, p1

    .line 54
    invoke-direct {p0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 55
    .line 56
    .line 57
    new-instance v1, Ljava/util/HashSet;

    .line 58
    .line 59
    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 60
    .line 61
    .line 62
    const-string v2, "SHA-256"

    .line 63
    .line 64
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 65
    .line 66
    .line 67
    move-result-object v2

    .line 68
    array-length v3, p1

    .line 69
    const/4 v4, 0x0

    .line 70
    move v5, v4

    .line 71
    :goto_1
    const/4 v6, 0x2

    .line 72
    const/4 v7, 0x1

    .line 73
    if-ge v5, v3, :cond_7

    .line 74
    .line 75
    aget-object v8, p1, v5

    .line 76
    .line 77
    const/high16 v9, 0x8000000

    .line 78
    .line 79
    :try_start_0
    invoke-virtual {v0, v8, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    .line 80
    .line 81
    .line 82
    move-result-object v9
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 83
    if-nez v9, :cond_4

    .line 84
    .line 85
    goto :goto_4

    .line 86
    :cond_4
    new-array v6, v6, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 87
    .line 88
    new-instance v10, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    .line 89
    .line 90
    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 91
    .line 92
    invoke-virtual {v8, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 93
    .line 94
    .line 95
    move-result-object v8

    .line 96
    invoke-direct {v10, v8}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    .line 97
    .line 98
    .line 99
    aput-object v10, v6, v4

    .line 100
    .line 101
    new-instance v8, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 102
    .line 103
    invoke-virtual {v9}, Landroid/content/pm/PackageInfo;->getLongVersionCode()J

    .line 104
    .line 105
    .line 106
    move-result-wide v10

    .line 107
    invoke-direct {v8, v10, v11}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    .line 108
    .line 109
    .line 110
    aput-object v8, v6, v7

    .line 111
    .line 112
    new-instance v7, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    .line 113
    .line 114
    invoke-direct {v7, v6}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 115
    .line 116
    .line 117
    invoke-virtual {p0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    iget-object v6, v9, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 121
    .line 122
    if-eqz v6, :cond_6

    .line 123
    .line 124
    invoke-virtual {v6}, Landroid/content/pm/SigningInfo;->hasMultipleSigners()Z

    .line 125
    .line 126
    .line 127
    move-result v6

    .line 128
    iget-object v7, v9, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 129
    .line 130
    if-eqz v6, :cond_5

    .line 131
    .line 132
    invoke-virtual {v7}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    goto :goto_2

    .line 137
    :cond_5
    invoke-virtual {v7}, Landroid/content/pm/SigningInfo;->getSigningCertificateHistory()[Landroid/content/pm/Signature;

    .line 138
    .line 139
    .line 140
    move-result-object v6

    .line 141
    :goto_2
    if-eqz v6, :cond_6

    .line 142
    .line 143
    array-length v7, v6

    .line 144
    move v8, v4

    .line 145
    :goto_3
    if-ge v8, v7, :cond_6

    .line 146
    .line 147
    aget-object v9, v6, v8

    .line 148
    .line 149
    invoke-virtual {v9}, Landroid/content/pm/Signature;->toByteArray()[B

    .line 150
    .line 151
    .line 152
    move-result-object v9

    .line 153
    invoke-virtual {v2, v9}, Ljava/security/MessageDigest;->digest([B)[B

    .line 154
    .line 155
    .line 156
    move-result-object v9

    .line 157
    invoke-static {v9}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    .line 158
    .line 159
    .line 160
    move-result-object v9

    .line 161
    invoke-virtual {v1, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 162
    .line 163
    .line 164
    add-int/lit8 v8, v8, 0x1

    .line 165
    .line 166
    goto :goto_3

    .line 167
    :catch_0
    new-instance v6, Ljava/lang/StringBuilder;

    .line 168
    .line 169
    const-string v7, "Package not found: "

    .line 170
    .line 171
    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 175
    .line 176
    .line 177
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v6

    .line 181
    const-string v7, "CertificateGenerator"

    .line 182
    .line 183
    invoke-static {v7, v6}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 184
    .line 185
    .line 186
    :cond_6
    :goto_4
    add-int/lit8 v5, v5, 0x1

    .line 187
    .line 188
    goto :goto_1

    .line 189
    :cond_7
    invoke-virtual {v1}, Ljava/util/HashSet;->size()I

    .line 190
    .line 191
    .line 192
    move-result p1

    .line 193
    new-array p1, p1, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 194
    .line 195
    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    move v1, v4

    .line 200
    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 201
    .line 202
    .line 203
    move-result v2

    .line 204
    if-eqz v2, :cond_8

    .line 205
    .line 206
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 207
    .line 208
    .line 209
    move-result-object v2

    .line 210
    check-cast v2, Ljava/nio/ByteBuffer;

    .line 211
    .line 212
    add-int/lit8 v3, v1, 0x1

    .line 213
    .line 214
    new-instance v5, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    .line 215
    .line 216
    invoke-virtual {v2}, Ljava/nio/ByteBuffer;->array()[B

    .line 217
    .line 218
    .line 219
    move-result-object v2

    .line 220
    invoke-direct {v5, v2}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    .line 221
    .line 222
    .line 223
    aput-object v5, p1, v1

    .line 224
    .line 225
    move v1, v3

    .line 226
    goto :goto_5

    .line 227
    :cond_8
    new-array v0, v6, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 228
    .line 229
    new-instance v1, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    .line 230
    .line 231
    new-array v2, v4, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 232
    .line 233
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 234
    .line 235
    .line 236
    move-result-object p0

    .line 237
    check-cast p0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 238
    .line 239
    invoke-direct {v1, p0}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 240
    .line 241
    .line 242
    aput-object v1, v0, v4

    .line 243
    .line 244
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    .line 245
    .line 246
    invoke-direct {p0, p1}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 247
    .line 248
    .line 249
    aput-object p0, v0, v7

    .line 250
    .line 251
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;

    .line 252
    .line 253
    new-instance p1, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    .line 254
    .line 255
    invoke-direct {p1, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 256
    .line 257
    .line 258
    invoke-virtual {p1}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;->getEncoded()[B

    .line 259
    .line 260
    .line 261
    move-result-object p1

    .line 262
    invoke-direct {p0, p1}, Lcom/android/internal/org/bouncycastle/asn1/DEROctetString;-><init>([B)V

    .line 263
    .line 264
    .line 265
    return-object p0

    .line 266
    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    .line 267
    .line 268
    new-instance v0, Ljava/lang/StringBuilder;

    .line 269
    .line 270
    const-string v1, "No packages found for UID: "

    .line 271
    .line 272
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 273
    .line 274
    .line 275
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 276
    .line 277
    .line 278
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 279
    .line 280
    .line 281
    move-result-object p0

    .line 282
    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    throw p1

    .line 286
    :cond_a
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 287
    .line 288
    const-string p1, "createApplicationId: PackageManager not found!"

    .line 289
    .line 290
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 291
    .line 292
    .line 293
    throw p0

    .line 294
    :cond_b
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 295
    .line 296
    const-string p1, "createApplicationId: no application or system context"

    .line 297
    .line 298
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 299
    .line 300
    .line 301
    throw p0
.end method

.method public static c(Ljava/security/KeyPair;Lcom/kousei/framework/j;II)Ljava/util/ArrayList;
    .locals 9

    .line 1
    iget-object v0, p1, Lcom/kousei/framework/j;->n:[B

    const/4 v1, 0x0

    const-string v2, "CertificateGenerator"

    if-eqz v0, :cond_0

    array-length v0, v0

    const/16 v3, 0x80

    if-le v0, v3, :cond_0

    .line 2
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Attestation challenge too large: "

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object p1, p1, Lcom/kousei/framework/j;->n:[B

    array-length p1, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " bytes (max 128)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 3
    :cond_0
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v0

    if-eqz v0, :cond_5

    iget v0, p1, Lcom/kousei/framework/j;->b:I

    const/4 v3, 0x3

    if-eq v0, v3, :cond_1

    const/4 v4, 0x1

    if-eq v0, v4, :cond_1

    goto :goto_1

    .line 4
    :cond_1
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    move-result-object v0

    invoke-virtual {v0}, Lcom/kousei/framework/v0;->f()Lcom/kousei/framework/g0;

    move-result-object v0

    .line 5
    iget v4, p1, Lcom/kousei/framework/j;->b:I

    if-ne v4, v3, :cond_2

    const-string v3, "EC"

    goto :goto_0

    :cond_2
    const-string v3, "RSA"

    .line 6
    :goto_0
    invoke-virtual {p0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    move-result-object v4

    invoke-interface {v4}, Ljava/security/Key;->getAlgorithm()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 7
    const-string p0, "Requested algorithm differs from generated key material"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 8
    :cond_3
    invoke-virtual {v0, v3}, Lcom/kousei/framework/g0;->b(Ljava/lang/String;)Lcom/kousei/framework/f0;

    move-result-object v4

    if-nez v4, :cond_4

    .line 9
    const-string p0, "No keybox found for algorithm: "

    invoke-virtual {p0, v3}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 10
    :cond_4
    :try_start_0
    invoke-virtual {v4}, Lcom/kousei/framework/f0;->a()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    move-result-object v6

    move-object v3, p0

    move-object v5, p1

    move v7, p2

    move v8, p3

    .line 11
    invoke-static/range {v3 .. v8}, Lcom/kousei/framework/k;->a(Ljava/security/KeyPair;Lcom/kousei/framework/f0;Lcom/kousei/framework/j;Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;II)Ljava/security/cert/X509Certificate;

    move-result-object p0

    .line 12
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 13
    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 14
    iget-object p0, v4, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    invoke-virtual {p1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p1

    :catch_0
    move-exception v0

    move-object p0, v0

    .line 15
    const-string p1, "Failed to generate certificate chain"

    invoke-static {v2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    .line 16
    :cond_5
    :goto_1
    const-string p0, "Invalid key pair or unsupported requested algorithm"

    invoke-static {v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1
.end method

.method public static d(Lcom/kousei/framework/j;)Ljava/security/KeyPair;
    .locals 5

    .line 1
    const-string v0, "CertificateGenerator"

    .line 2
    .line 3
    const-string v1, "Unsupported algorithm: "

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    :try_start_0
    iget v3, p0, Lcom/kousei/framework/j;->b:I

    .line 7
    .line 8
    const/4 v4, 0x3

    .line 9
    if-ne v3, v4, :cond_0

    .line 10
    .line 11
    const-string v1, "EC"

    .line 12
    .line 13
    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    new-instance v3, Ljava/security/spec/ECGenParameterSpec;

    .line 18
    .line 19
    invoke-virtual {p0}, Lcom/kousei/framework/j;->a()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p0

    .line 23
    invoke-direct {v3, p0}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v1, v3}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 27
    .line 28
    .line 29
    goto :goto_1

    .line 30
    :catch_0
    move-exception p0

    .line 31
    goto :goto_2

    .line 32
    :cond_0
    const/4 v4, 0x1

    .line 33
    if-ne v3, v4, :cond_2

    .line 34
    .line 35
    const-string v1, "RSA"

    .line 36
    .line 37
    invoke-static {v1}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    new-instance v3, Ljava/security/spec/RSAKeyGenParameterSpec;

    .line 42
    .line 43
    iget v4, p0, Lcom/kousei/framework/j;->a:I

    .line 44
    .line 45
    iget-object p0, p0, Lcom/kousei/framework/j;->g:Ljava/math/BigInteger;

    .line 46
    .line 47
    if-eqz p0, :cond_1

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_1
    sget-object p0, Ljava/security/spec/RSAKeyGenParameterSpec;->F4:Ljava/math/BigInteger;

    .line 51
    .line 52
    :goto_0
    invoke-direct {v3, v4, p0}, Ljava/security/spec/RSAKeyGenParameterSpec;-><init>(ILjava/math/BigInteger;)V

    .line 53
    .line 54
    .line 55
    invoke-virtual {v1, v3}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 56
    .line 57
    .line 58
    :goto_1
    invoke-virtual {v1}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0

    .line 63
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    .line 64
    .line 65
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    iget p0, p0, Lcom/kousei/framework/j;->b:I

    .line 69
    .line 70
    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 71
    .line 72
    .line 73
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    invoke-static {v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 78
    .line 79
    .line 80
    return-object v2

    .line 81
    :goto_2
    const-string v1, "Failed to generate key pair"

    .line 82
    .line 83
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 84
    .line 85
    .line 86
    return-object v2
.end method

.method public static e(Ljava/util/TreeMap;)Lcom/android/internal/org/bouncycastle/asn1/DERSequence;
    .locals 5

    .line 1
    new-instance v0, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/util/TreeMap;->entrySet()Ljava/util/Set;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v1

    .line 18
    if-eqz v1, :cond_0

    .line 19
    .line 20
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    check-cast v1, Ljava/util/Map$Entry;

    .line 25
    .line 26
    new-instance v2, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;

    .line 27
    .line 28
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    check-cast v3, Ljava/lang/Integer;

    .line 33
    .line 34
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 35
    .line 36
    .line 37
    move-result v3

    .line 38
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    .line 39
    .line 40
    .line 41
    move-result-object v1

    .line 42
    check-cast v1, Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;

    .line 43
    .line 44
    const/4 v4, 0x1

    .line 45
    invoke-direct {v2, v4, v3, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERTaggedObject;-><init>(ZILcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v0, v2}, Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;->add(Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_0
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;

    .line 53
    .line 54
    invoke-direct {p0, v0}, Lcom/android/internal/org/bouncycastle/asn1/DERSequence;-><init>(Lcom/android/internal/org/bouncycastle/asn1/ASN1EncodableVector;)V

    .line 55
    .line 56
    .line 57
    return-object p0
.end method

.method public static f(Ljava/util/ArrayList;)Lcom/android/internal/org/bouncycastle/asn1/DERSet;
    .locals 6

    .line 1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    new-array v1, v0, [Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 6
    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    if-ge v2, v0, :cond_0

    .line 9
    .line 10
    new-instance v3, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;

    .line 11
    .line 12
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    check-cast v4, Ljava/lang/Integer;

    .line 17
    .line 18
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    int-to-long v4, v4

    .line 23
    invoke-direct {v3, v4, v5}, Lcom/android/internal/org/bouncycastle/asn1/ASN1Integer;-><init>(J)V

    .line 24
    .line 25
    .line 26
    aput-object v3, v1, v2

    .line 27
    .line 28
    add-int/lit8 v2, v2, 0x1

    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-instance p0, Lcom/android/internal/org/bouncycastle/asn1/DERSet;

    .line 32
    .line 33
    invoke-direct {p0, v1}, Lcom/android/internal/org/bouncycastle/asn1/DERSet;-><init>([Lcom/android/internal/org/bouncycastle/asn1/ASN1Encodable;)V

    .line 34
    .line 35
    .line 36
    return-object p0
.end method
