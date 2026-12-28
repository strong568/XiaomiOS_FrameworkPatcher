.class public final Lcom/kousei/framework/v0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static n:Lcom/kousei/framework/v0;

.field public static final o:Ljava/io/File;

.field public static final p:Ljava/util/Set;

.field public static final q:Ljava/util/regex/Pattern;

.field public static final r:Ljava/util/regex/Pattern;

.field public static final s:Ljava/util/regex/Pattern;


# instance fields
.field public volatile a:Ljava/util/Map;

.field public volatile b:Ljava/lang/Boolean;

.field public volatile c:J

.field public volatile d:J

.field public volatile e:J

.field public final f:Ljava/lang/Object;

.field public final g:Ljava/lang/Object;

.field public volatile h:J

.field public volatile i:J

.field public volatile j:Lcom/kousei/framework/u0;

.field public volatile k:Ljava/lang/String;

.field public final l:Lcom/kousei/framework/g0;

.field public final m:Lcom/kousei/framework/o0;


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "/data/system/trickystore/revocation_cache.json"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Lcom/kousei/framework/v0;->o:Ljava/io/File;

    .line 9
    .line 10
    const-string v8, "com.topjohnwu.lsplant.manager"

    .line 11
    .line 12
    const-string v9, "me.weishu.exposed"

    .line 13
    .line 14
    const-string v2, "org.lsposed.manager"

    .line 15
    .line 16
    const-string v3, "io.github.lsposed.manager"

    .line 17
    .line 18
    const-string v4, "de.robv.android.xposed.installer"

    .line 19
    .line 20
    const-string v5, "org.meowcat.edxposed.manager"

    .line 21
    .line 22
    const-string v6, "com.solohsu.android.edxp.manager"

    .line 23
    .line 24
    const-string v7, "io.va.exposed"

    .line 25
    .line 26
    invoke-static/range {v2 .. v9}, Ljava/util/Set;->of(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Set;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    sput-object v0, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 31
    .line 32
    const-string v0, "<Key\\s[^>]*?algorithm\\s*=\\s*[\"\'](?:ecdsa|ec)[\"\']"

    .line 33
    .line 34
    const/4 v1, 0x2

    .line 35
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    sput-object v0, Lcom/kousei/framework/v0;->q:Ljava/util/regex/Pattern;

    .line 40
    .line 41
    const-string v0, "<Key\\s[^>]*?algorithm\\s*=\\s*[\"\']rsa[\"\']"

    .line 42
    .line 43
    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    sput-object v0, Lcom/kousei/framework/v0;->r:Ljava/util/regex/Pattern;

    .line 48
    .line 49
    const-string v0, "^(YYYY|\\d{4})-(MM|\\d{2})(?:-(DD|\\d{2}))?$"

    .line 50
    .line 51
    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 52
    .line 53
    .line 54
    move-result-object v0

    .line 55
    sput-object v0, Lcom/kousei/framework/v0;->s:Ljava/util/regex/Pattern;

    .line 56
    .line 57
    return-void
.end method

.method public constructor <init>()V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 5
    .line 6
    iput-object v0, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    iput-object v1, p0, Lcom/kousei/framework/v0;->b:Ljava/lang/Boolean;

    .line 10
    .line 11
    const-wide/16 v2, 0x0

    .line 12
    .line 13
    iput-wide v2, p0, Lcom/kousei/framework/v0;->c:J

    .line 14
    .line 15
    iput-wide v2, p0, Lcom/kousei/framework/v0;->d:J

    .line 16
    .line 17
    iput-wide v2, p0, Lcom/kousei/framework/v0;->e:J

    .line 18
    .line 19
    new-instance v4, Ljava/lang/Object;

    .line 20
    .line 21
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 22
    .line 23
    .line 24
    iput-object v4, p0, Lcom/kousei/framework/v0;->f:Ljava/lang/Object;

    .line 25
    .line 26
    new-instance v4, Ljava/lang/Object;

    .line 27
    .line 28
    invoke-direct {v4}, Ljava/lang/Object;-><init>()V

    .line 29
    .line 30
    .line 31
    iput-object v4, p0, Lcom/kousei/framework/v0;->g:Ljava/lang/Object;

    .line 32
    .line 33
    iput-wide v2, p0, Lcom/kousei/framework/v0;->h:J

    .line 34
    .line 35
    iput-wide v2, p0, Lcom/kousei/framework/v0;->i:J

    .line 36
    .line 37
    new-instance v2, Lcom/kousei/framework/u0;

    .line 38
    .line 39
    invoke-direct {v2, v1, v0}, Lcom/kousei/framework/u0;-><init>(Lcom/kousei/framework/s0;Ljava/util/Map;)V

    .line 40
    .line 41
    .line 42
    iput-object v2, p0, Lcom/kousei/framework/v0;->j:Lcom/kousei/framework/u0;

    .line 43
    .line 44
    iput-object v1, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 45
    .line 46
    new-instance v0, Lcom/kousei/framework/g0;

    .line 47
    .line 48
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 49
    .line 50
    .line 51
    new-instance v1, Ljava/util/concurrent/ConcurrentHashMap;

    .line 52
    .line 53
    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 54
    .line 55
    .line 56
    iput-object v1, v0, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 57
    .line 58
    iput-object v0, p0, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 59
    .line 60
    new-instance v0, Lcom/kousei/framework/o0;

    .line 61
    .line 62
    invoke-direct {v0}, Lcom/kousei/framework/o0;-><init>()V

    .line 63
    .line 64
    .line 65
    iput-object v0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 66
    .line 67
    return-void
.end method

.method public static a(Ljava/util/ArrayList;)V
    .locals 8

    .line 1
    const-string v0, "TrickyStoreService"

    .line 2
    .line 3
    const-string v1, "Keybox serial "

    .line 4
    .line 5
    sget-object v2, Lcom/kousei/framework/v0;->o:Ljava/io/File;

    .line 6
    .line 7
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    if-nez v3, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    :try_start_0
    new-instance v3, Ljava/lang/String;

    .line 15
    .line 16
    invoke-virtual {v2}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {v2}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 25
    .line 26
    invoke-direct {v3, v2, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 27
    .line 28
    .line 29
    new-instance v2, Lorg/json/JSONObject;

    .line 30
    .line 31
    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 32
    .line 33
    .line 34
    const-string v3, "cachedAt"

    .line 35
    .line 36
    const-wide/16 v4, 0x0

    .line 37
    .line 38
    invoke-virtual {v2, v3, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 39
    .line 40
    .line 41
    move-result-wide v6

    .line 42
    cmp-long v3, v6, v4

    .line 43
    .line 44
    if-eqz v3, :cond_2

    .line 45
    .line 46
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 47
    .line 48
    .line 49
    move-result-wide v3

    .line 50
    sub-long/2addr v3, v6

    .line 51
    const-wide/32 v5, 0x240c8400

    .line 52
    .line 53
    .line 54
    cmp-long v3, v3, v5

    .line 55
    .line 56
    if-lez v3, :cond_1

    .line 57
    .line 58
    goto :goto_0

    .line 59
    :cond_1
    const-string v3, "serial"

    .line 60
    .line 61
    const-string v4, ""

    .line 62
    .line 63
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v2

    .line 67
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 68
    .line 69
    .line 70
    move-result v3

    .line 71
    if-nez v3, :cond_2

    .line 72
    .line 73
    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result p0

    .line 77
    if-eqz p0, :cond_2

    .line 78
    .line 79
    new-instance p0, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    const-string v1, " was cached as revoked/suspended (offline fallback, live check unavailable)"

    .line 88
    .line 89
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p0

    .line 96
    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 97
    .line 98
    .line 99
    return-void

    .line 100
    :catch_0
    move-exception p0

    .line 101
    goto :goto_1

    .line 102
    :cond_2
    :goto_0
    return-void

    .line 103
    :goto_1
    const-string v1, "Failed to read revocation cache"

    .line 104
    .line 105
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 106
    .line 107
    .line 108
    return-void
.end method

.method public static b()Z
    .locals 8

    .line 1
    const-string v0, "AndroidKeyStore"

    .line 2
    .line 3
    const-string v1, "Failed to delete temporary TEE check alias"

    .line 4
    .line 5
    const-string v2, "TrickyStoreService"

    .line 6
    .line 7
    const-string v3, "TrickyStoreTeeCheck"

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
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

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
    move-result v4

    .line 21
    if-eqz v4, :cond_0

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
    goto :goto_4

    .line 30
    :catch_0
    move-exception v0

    .line 31
    move-object v4, v5

    .line 32
    goto :goto_2

    .line 33
    :cond_0
    :goto_0
    const-string v4, "EC"

    .line 34
    .line 35
    invoke-static {v4, v0}, Ljava/security/KeyPairGenerator;->getInstance(Ljava/lang/String;Ljava/lang/String;)Ljava/security/KeyPairGenerator;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    new-instance v4, Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 40
    .line 41
    const/4 v6, 0x4

    .line 42
    invoke-direct {v4, v3, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;-><init>(Ljava/lang/String;I)V

    .line 43
    .line 44
    .line 45
    new-instance v6, Ljava/security/spec/ECGenParameterSpec;

    .line 46
    .line 47
    const-string v7, "secp256r1"

    .line 48
    .line 49
    invoke-direct {v6, v7}, Ljava/security/spec/ECGenParameterSpec;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v4, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAlgorithmParameterSpec(Ljava/security/spec/AlgorithmParameterSpec;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    const-string v6, "SHA-256"

    .line 57
    .line 58
    filled-new-array {v6}, [Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    invoke-virtual {v4, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setDigests([Ljava/lang/String;)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 63
    .line 64
    .line 65
    move-result-object v4

    .line 66
    const/16 v6, 0x10

    .line 67
    .line 68
    new-array v6, v6, [B

    .line 69
    .line 70
    invoke-virtual {v4, v6}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->setAttestationChallenge([B)Landroid/security/keystore/KeyGenParameterSpec$Builder;

    .line 71
    .line 72
    .line 73
    move-result-object v4

    .line 74
    invoke-virtual {v4}, Landroid/security/keystore/KeyGenParameterSpec$Builder;->build()Landroid/security/keystore/KeyGenParameterSpec;

    .line 75
    .line 76
    .line 77
    move-result-object v4

    .line 78
    invoke-virtual {v0, v4}, Ljava/security/KeyPairGenerator;->initialize(Ljava/security/spec/AlgorithmParameterSpec;)V

    .line 79
    .line 80
    .line 81
    invoke-virtual {v0}, Ljava/security/KeyPairGenerator;->generateKeyPair()Ljava/security/KeyPair;

    .line 82
    .line 83
    .line 84
    const-string v0, "Attested key generation probe successful"

    .line 85
    .line 86
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    .line 88
    .line 89
    const/4 v0, 0x0

    .line 90
    :try_start_2
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 91
    .line 92
    .line 93
    move-result v4

    .line 94
    if-eqz v4, :cond_1

    .line 95
    .line 96
    invoke-virtual {v5, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 97
    .line 98
    .line 99
    return v0

    .line 100
    :catch_1
    move-exception v3

    .line 101
    goto :goto_1

    .line 102
    :cond_1
    return v0

    .line 103
    :goto_1
    invoke-static {v2, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 104
    .line 105
    .line 106
    return v0

    .line 107
    :catchall_1
    move-exception v0

    .line 108
    goto :goto_4

    .line 109
    :catch_2
    move-exception v0

    .line 110
    :goto_2
    :try_start_3
    const-string v5, "Attested key generation probe unavailable"

    .line 111
    .line 112
    invoke-static {v2, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 113
    .line 114
    .line 115
    if-eqz v4, :cond_2

    .line 116
    .line 117
    :try_start_4
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 118
    .line 119
    .line 120
    move-result v0

    .line 121
    if-eqz v0, :cond_2

    .line 122
    .line 123
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_3

    .line 124
    .line 125
    .line 126
    goto :goto_3

    .line 127
    :catch_3
    move-exception v0

    .line 128
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 129
    .line 130
    .line 131
    :cond_2
    :goto_3
    const/4 v0, 0x1

    .line 132
    return v0

    .line 133
    :goto_4
    if-eqz v4, :cond_3

    .line 134
    .line 135
    :try_start_5
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->containsAlias(Ljava/lang/String;)Z

    .line 136
    .line 137
    .line 138
    move-result v5

    .line 139
    if-eqz v5, :cond_3

    .line 140
    .line 141
    invoke-virtual {v4, v3}, Ljava/security/KeyStore;->deleteEntry(Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_4

    .line 142
    .line 143
    .line 144
    goto :goto_5

    .line 145
    :catch_4
    move-exception v3

    .line 146
    invoke-static {v2, v1, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 147
    .line 148
    .line 149
    :cond_3
    :goto_5
    throw v0
.end method

.method public static c(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/ArrayList;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "-----BEGIN CERTIFICATE-----([\\s\\S]+?)-----END CERTIFICATE-----"

    .line 7
    .line 8
    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    :try_start_0
    const-string v1, "X.509"

    .line 17
    .line 18
    invoke-static {v1}, Ljava/security/cert/CertificateFactory;->getInstance(Ljava/lang/String;)Ljava/security/cert/CertificateFactory;

    .line 19
    .line 20
    .line 21
    move-result-object v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 22
    :catch_0
    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    .line 23
    .line 24
    .line 25
    move-result v2

    .line 26
    if-eqz v2, :cond_0

    .line 27
    .line 28
    :try_start_1
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    const/4 v3, 0x1

    .line 33
    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    const-string v4, "\\s"

    .line 38
    .line 39
    const-string v5, ""

    .line 40
    .line 41
    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v3

    .line 45
    invoke-virtual {v2, v3}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 50
    .line 51
    invoke-direct {v3, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 52
    .line 53
    .line 54
    invoke-virtual {v1, v3}, Ljava/security/cert/CertificateFactory;->generateCertificate(Ljava/io/InputStream;)Ljava/security/cert/Certificate;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    check-cast v2, Ljava/security/cert/X509Certificate;

    .line 59
    .line 60
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    const/16 v4, 0x10

    .line 65
    .line 66
    invoke-virtual {v3, v4}, Ljava/math/BigInteger;->toString(I)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v3

    .line 70
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 71
    .line 72
    .line 73
    invoke-virtual {v2}, Ljava/security/cert/X509Certificate;->getSerialNumber()Ljava/math/BigInteger;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-virtual {v2}, Ljava/math/BigInteger;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v2

    .line 81
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 82
    .line 83
    .line 84
    goto :goto_0

    .line 85
    :catch_1
    :cond_0
    return-object v0
.end method

.method public static d(Lcom/kousei/framework/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    if-nez p4, :cond_0

    if-nez p5, :cond_0

    return-void

    .line 1
    :cond_0
    invoke-static {p5}, Lcom/kousei/framework/v0;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    .line 2
    invoke-static {p2}, Lcom/kousei/framework/v0;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 3
    invoke-static {p3}, Lcom/kousei/framework/v0;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    .line 4
    invoke-static {p4}, Lcom/kousei/framework/v0;->s(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 5
    new-instance v0, Lcom/kousei/framework/s0;

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    move-object p2, p5

    :goto_0
    if-eqz p3, :cond_2

    goto :goto_1

    :cond_2
    move-object p3, p5

    :goto_1
    if-eqz p4, :cond_3

    move-object p5, p4

    .line 6
    :cond_3
    invoke-direct {v0, p2, p3, p5}, Lcom/kousei/framework/s0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_4

    .line 7
    iput-object v0, p0, Lcom/kousei/framework/u0;->a:Lcom/kousei/framework/s0;

    return-void

    .line 8
    :cond_4
    iget-object p0, p0, Lcom/kousei/framework/u0;->b:Ljava/util/Map;

    check-cast p0, Ljava/util/HashMap;

    invoke-virtual {p0, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static declared-synchronized e()Lcom/kousei/framework/v0;
    .locals 2

    .line 1
    const-class v0, Lcom/kousei/framework/v0;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lcom/kousei/framework/v0;->n:Lcom/kousei/framework/v0;

    .line 5
    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    new-instance v1, Lcom/kousei/framework/v0;

    .line 9
    .line 10
    invoke-direct {v1}, Lcom/kousei/framework/v0;-><init>()V

    .line 11
    .line 12
    .line 13
    sput-object v1, Lcom/kousei/framework/v0;->n:Lcom/kousei/framework/v0;

    .line 14
    .line 15
    invoke-virtual {v1}, Lcom/kousei/framework/v0;->g()V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :catchall_0
    move-exception v1

    .line 20
    goto :goto_1

    .line 21
    :cond_0
    iget-object v1, v1, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 22
    .line 23
    iget-boolean v1, v1, Lcom/kousei/framework/o0;->b:Z

    .line 24
    .line 25
    if-nez v1, :cond_1

    .line 26
    .line 27
    sget-object v1, Lcom/kousei/framework/v0;->n:Lcom/kousei/framework/v0;

    .line 28
    .line 29
    invoke-virtual {v1}, Lcom/kousei/framework/v0;->g()V

    .line 30
    .line 31
    .line 32
    :cond_1
    :goto_0
    sget-object v1, Lcom/kousei/framework/v0;->n:Lcom/kousei/framework/v0;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 33
    .line 34
    monitor-exit v0

    .line 35
    return-object v1

    .line 36
    :goto_1
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    throw v1
.end method

.method public static l(Ljava/lang/String;Lcom/kousei/framework/u0;)V
    .locals 18

    .line 1
    new-instance v1, Landroid/util/JsonReader;

    .line 2
    .line 3
    new-instance v0, Ljava/io/StringReader;

    .line 4
    .line 5
    move-object/from16 v2, p0

    .line 6
    .line 7
    invoke-direct {v0, v2}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {v1, v0}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 11
    .line 12
    .line 13
    :try_start_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 14
    .line 15
    .line 16
    const/4 v0, 0x0

    .line 17
    move-object v4, v0

    .line 18
    move-object v5, v4

    .line 19
    move-object v6, v5

    .line 20
    move-object v7, v6

    .line 21
    :goto_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_4

    .line 26
    .line 27
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v2

    .line 31
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 32
    .line 33
    .line 34
    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    const-string v8, "system"

    .line 36
    .line 37
    const-string v9, "vendor"

    .line 38
    .line 39
    const-string v10, "all"

    .line 40
    .line 41
    const-string v11, "boot"

    .line 42
    .line 43
    sparse-switch v3, :sswitch_data_0

    .line 44
    .line 45
    .line 46
    goto/16 :goto_4

    .line 47
    .line 48
    :sswitch_0
    :try_start_1
    const-string v3, "packages"

    .line 49
    .line 50
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-eqz v2, :cond_3

    .line 55
    .line 56
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 57
    .line 58
    .line 59
    :goto_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    .line 60
    .line 61
    .line 62
    move-result v2

    .line 63
    if-eqz v2, :cond_2

    .line 64
    .line 65
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v13

    .line 69
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 70
    .line 71
    .line 72
    move-object v14, v0

    .line 73
    move-object v15, v14

    .line 74
    move-object/from16 v16, v15

    .line 75
    .line 76
    move-object/from16 v17, v16

    .line 77
    .line 78
    :goto_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    if-eqz v2, :cond_1

    .line 83
    .line 84
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    .line 89
    .line 90
    .line 91
    move-result v3

    .line 92
    sparse-switch v3, :sswitch_data_1

    .line 93
    .line 94
    .line 95
    goto :goto_3

    .line 96
    :sswitch_1
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 97
    .line 98
    .line 99
    move-result v2

    .line 100
    if-eqz v2, :cond_0

    .line 101
    .line 102
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v16

    .line 106
    goto :goto_2

    .line 107
    :catchall_0
    move-exception v0

    .line 108
    move-object v2, v0

    .line 109
    goto/16 :goto_5

    .line 110
    .line 111
    :sswitch_2
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 112
    .line 113
    .line 114
    move-result v2

    .line 115
    if-eqz v2, :cond_0

    .line 116
    .line 117
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v17

    .line 121
    goto :goto_2

    .line 122
    :sswitch_3
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 123
    .line 124
    .line 125
    move-result v2

    .line 126
    if-eqz v2, :cond_0

    .line 127
    .line 128
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 129
    .line 130
    .line 131
    move-result-object v15

    .line 132
    goto :goto_2

    .line 133
    :sswitch_4
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 134
    .line 135
    .line 136
    move-result v2

    .line 137
    if-eqz v2, :cond_0

    .line 138
    .line 139
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v14

    .line 143
    goto :goto_2

    .line 144
    :cond_0
    :goto_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    .line 145
    .line 146
    .line 147
    goto :goto_2

    .line 148
    :cond_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V

    .line 149
    .line 150
    .line 151
    move-object/from16 v12, p1

    .line 152
    .line 153
    invoke-static/range {v12 .. v17}, Lcom/kousei/framework/v0;->d(Lcom/kousei/framework/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    goto :goto_1

    .line 157
    :cond_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V

    .line 158
    .line 159
    .line 160
    goto/16 :goto_0

    .line 161
    .line 162
    :sswitch_5
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 163
    .line 164
    .line 165
    move-result v2

    .line 166
    if-eqz v2, :cond_3

    .line 167
    .line 168
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v6

    .line 172
    goto/16 :goto_0

    .line 173
    .line 174
    :sswitch_6
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 175
    .line 176
    .line 177
    move-result v2

    .line 178
    if-eqz v2, :cond_3

    .line 179
    .line 180
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 181
    .line 182
    .line 183
    move-result-object v7

    .line 184
    goto/16 :goto_0

    .line 185
    .line 186
    :sswitch_7
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v2

    .line 190
    if-eqz v2, :cond_3

    .line 191
    .line 192
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v5

    .line 196
    goto/16 :goto_0

    .line 197
    .line 198
    :sswitch_8
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 199
    .line 200
    .line 201
    move-result v2

    .line 202
    if-eqz v2, :cond_3

    .line 203
    .line 204
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 205
    .line 206
    .line 207
    move-result-object v4

    .line 208
    goto/16 :goto_0

    .line 209
    .line 210
    :cond_3
    :goto_4
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    .line 211
    .line 212
    .line 213
    goto/16 :goto_0

    .line 214
    .line 215
    :cond_4
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 216
    .line 217
    .line 218
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V

    .line 219
    .line 220
    .line 221
    const/4 v3, 0x0

    .line 222
    move-object/from16 v2, p1

    .line 223
    .line 224
    invoke-static/range {v2 .. v7}, Lcom/kousei/framework/v0;->d(Lcom/kousei/framework/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    .line 226
    .line 227
    return-void

    .line 228
    :goto_5
    :try_start_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 229
    .line 230
    .line 231
    goto :goto_6

    .line 232
    :catchall_1
    move-exception v0

    .line 233
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 234
    .line 235
    .line 236
    :goto_6
    throw v2

    .line 237
    :sswitch_data_0
    .sparse-switch
        -0x34e38dd1 -> :sswitch_8
        -0x30e15ab8 -> :sswitch_7
        0x179a1 -> :sswitch_6
        0x2e3af2 -> :sswitch_5
        0x2cc154ed -> :sswitch_0
    .end sparse-switch

    .line 238
    .line 239
    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    .line 245
    .line 246
    .line 247
    .line 248
    .line 249
    .line 250
    .line 251
    .line 252
    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    .line 258
    .line 259
    :sswitch_data_1
    .sparse-switch
        -0x34e38dd1 -> :sswitch_4
        -0x30e15ab8 -> :sswitch_3
        0x179a1 -> :sswitch_2
        0x2e3af2 -> :sswitch_1
    .end sparse-switch
.end method

.method public static m(Ljava/lang/String;Lcom/kousei/framework/u0;)V
    .locals 14

    .line 1
    const-string v0, "\n"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    array-length v0, p0

    .line 8
    const/4 v1, 0x0

    .line 9
    const/4 v2, 0x0

    .line 10
    move-object v5, v1

    .line 11
    move-object v6, v5

    .line 12
    move-object v7, v6

    .line 13
    move-object v8, v7

    .line 14
    move-object v9, v8

    .line 15
    move v3, v2

    .line 16
    :goto_0
    if-ge v3, v0, :cond_8

    .line 17
    .line 18
    aget-object v4, p0, v3

    .line 19
    .line 20
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v10

    .line 24
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    .line 25
    .line 26
    .line 27
    move-result v4

    .line 28
    if-nez v4, :cond_0

    .line 29
    .line 30
    const-string v4, "#"

    .line 31
    .line 32
    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    if-eqz v4, :cond_1

    .line 37
    .line 38
    :cond_0
    move-object v4, p1

    .line 39
    goto/16 :goto_3

    .line 40
    .line 41
    :cond_1
    const-string v4, "["

    .line 42
    .line 43
    invoke-virtual {v10, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    const/4 v11, 0x1

    .line 48
    if-eqz v4, :cond_2

    .line 49
    .line 50
    const-string v4, "]"

    .line 51
    .line 52
    invoke-virtual {v10, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 53
    .line 54
    .line 55
    move-result v4

    .line 56
    if-eqz v4, :cond_2

    .line 57
    .line 58
    move-object v4, p1

    .line 59
    invoke-static/range {v4 .. v9}, Lcom/kousei/framework/v0;->d(Lcom/kousei/framework/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 63
    .line 64
    .line 65
    move-result p1

    .line 66
    sub-int/2addr p1, v11

    .line 67
    invoke-virtual {v10, v11, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v5

    .line 75
    move-object v6, v1

    .line 76
    move-object v7, v6

    .line 77
    move-object v8, v7

    .line 78
    move-object v9, v8

    .line 79
    goto/16 :goto_3

    .line 80
    .line 81
    :cond_2
    move-object v4, p1

    .line 82
    const/16 p1, 0x3d

    .line 83
    .line 84
    invoke-virtual {v10, p1}, Ljava/lang/String;->indexOf(I)I

    .line 85
    .line 86
    .line 87
    move-result p1

    .line 88
    if-lez p1, :cond_7

    .line 89
    .line 90
    invoke-virtual {v10, v2, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v12

    .line 94
    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v12

    .line 98
    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v12

    .line 102
    add-int/lit8 p1, p1, 0x1

    .line 103
    .line 104
    invoke-virtual {v10, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p1

    .line 108
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object p1

    .line 112
    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 113
    .line 114
    .line 115
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    .line 116
    .line 117
    .line 118
    move-result v10

    .line 119
    const/4 v13, -0x1

    .line 120
    sparse-switch v10, :sswitch_data_0

    .line 121
    .line 122
    .line 123
    :goto_1
    move v11, v13

    .line 124
    goto :goto_2

    .line 125
    :sswitch_0
    const-string v10, "boot"

    .line 126
    .line 127
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 128
    .line 129
    .line 130
    move-result v10

    .line 131
    if-nez v10, :cond_3

    .line 132
    .line 133
    goto :goto_1

    .line 134
    :cond_3
    const/4 v11, 0x3

    .line 135
    goto :goto_2

    .line 136
    :sswitch_1
    const-string v10, "all"

    .line 137
    .line 138
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 139
    .line 140
    .line 141
    move-result v10

    .line 142
    if-nez v10, :cond_4

    .line 143
    .line 144
    goto :goto_1

    .line 145
    :cond_4
    const/4 v11, 0x2

    .line 146
    goto :goto_2

    .line 147
    :sswitch_2
    const-string v10, "vendor"

    .line 148
    .line 149
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result v10

    .line 153
    if-nez v10, :cond_6

    .line 154
    .line 155
    goto :goto_1

    .line 156
    :sswitch_3
    const-string v10, "system"

    .line 157
    .line 158
    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 159
    .line 160
    .line 161
    move-result v10

    .line 162
    if-nez v10, :cond_5

    .line 163
    .line 164
    goto :goto_1

    .line 165
    :cond_5
    move v11, v2

    .line 166
    :cond_6
    :goto_2
    packed-switch v11, :pswitch_data_0

    .line 167
    .line 168
    .line 169
    goto :goto_3

    .line 170
    :pswitch_0
    move-object v8, p1

    .line 171
    goto :goto_3

    .line 172
    :pswitch_1
    move-object v9, p1

    .line 173
    goto :goto_3

    .line 174
    :pswitch_2
    move-object v7, p1

    .line 175
    goto :goto_3

    .line 176
    :pswitch_3
    move-object v6, p1

    .line 177
    goto :goto_3

    .line 178
    :cond_7
    move-object v9, v10

    .line 179
    :goto_3
    add-int/lit8 v3, v3, 0x1

    .line 180
    .line 181
    move-object p1, v4

    .line 182
    goto/16 :goto_0

    .line 183
    .line 184
    :cond_8
    move-object v4, p1

    .line 185
    invoke-static/range {v4 .. v9}, Lcom/kousei/framework/v0;->d(Lcom/kousei/framework/u0;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    return-void

    .line 189
    :sswitch_data_0
    .sparse-switch
        -0x34e38dd1 -> :sswitch_3
        -0x30e15ab8 -> :sswitch_2
        0x179a1 -> :sswitch_1
        0x2e3af2 -> :sswitch_0
    .end sparse-switch

    .line 190
    .line 191
    .line 192
    .line 193
    .line 194
    .line 195
    .line 196
    .line 197
    .line 198
    .line 199
    .line 200
    .line 201
    .line 202
    .line 203
    .line 204
    .line 205
    .line 206
    .line 207
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static n(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 5

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v1, Landroid/util/JsonReader;

    .line 7
    .line 8
    new-instance v2, Ljava/io/StringReader;

    .line 9
    .line 10
    invoke-direct {v2, p0}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-direct {v1, v2}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V

    .line 14
    .line 15
    .line 16
    :try_start_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 17
    .line 18
    .line 19
    :cond_0
    :goto_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-eqz p0, :cond_5

    .line 24
    .line 25
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 26
    .line 27
    .line 28
    const-string p0, "AUTO"

    .line 29
    .line 30
    const/4 v2, 0x0

    .line 31
    :goto_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    .line 32
    .line 33
    .line 34
    move-result v3

    .line 35
    if-eqz v3, :cond_3

    .line 36
    .line 37
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v3

    .line 41
    const-string v4, "package"

    .line 42
    .line 43
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result v4

    .line 47
    if-eqz v4, :cond_1

    .line 48
    .line 49
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v2

    .line 53
    goto :goto_1

    .line 54
    :catchall_0
    move-exception p0

    .line 55
    goto :goto_3

    .line 56
    :cond_1
    const-string v4, "mode"

    .line 57
    .line 58
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 59
    .line 60
    .line 61
    move-result v3

    .line 62
    if-eqz v3, :cond_2

    .line 63
    .line 64
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    .line 65
    .line 66
    .line 67
    move-result-object p0

    .line 68
    goto :goto_1

    .line 69
    :cond_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    .line 70
    .line 71
    .line 72
    goto :goto_1

    .line 73
    :cond_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 74
    .line 75
    .line 76
    if-nez v2, :cond_4

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_4
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object p0

    .line 83
    invoke-static {p0}, Lcom/kousei/framework/t0;->valueOf(Ljava/lang/String;)Lcom/kousei/framework/t0;

    .line 84
    .line 85
    .line 86
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 87
    goto :goto_2

    .line 88
    :catch_0
    :try_start_2
    sget-object p0, Lcom/kousei/framework/t0;->a:Lcom/kousei/framework/t0;

    .line 89
    .line 90
    :goto_2
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v3

    .line 94
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-nez v3, :cond_0

    .line 99
    .line 100
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 101
    .line 102
    .line 103
    move-result-object v2

    .line 104
    invoke-virtual {v0, v2, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 105
    .line 106
    .line 107
    goto :goto_0

    .line 108
    :cond_5
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 109
    .line 110
    .line 111
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V

    .line 112
    .line 113
    .line 114
    return-object v0

    .line 115
    :goto_3
    :try_start_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 116
    .line 117
    .line 118
    goto :goto_4

    .line 119
    :catchall_1
    move-exception v0

    .line 120
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    :goto_4
    throw p0
.end method

.method public static o(Ljava/lang/String;)Ljava/util/HashMap;
    .locals 6

    .line 1
    new-instance v0, Ljava/util/HashMap;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "\n"

    .line 7
    .line 8
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0

    .line 12
    array-length v1, p0

    .line 13
    const/4 v2, 0x0

    .line 14
    move v3, v2

    .line 15
    :goto_0
    if-ge v3, v1, :cond_5

    .line 16
    .line 17
    aget-object v4, p0, v3

    .line 18
    .line 19
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result v5

    .line 27
    if-nez v5, :cond_4

    .line 28
    .line 29
    const-string v5, "#"

    .line 30
    .line 31
    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    if-eqz v5, :cond_0

    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_0
    const-string v5, "!"

    .line 39
    .line 40
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    move-result v5

    .line 44
    if-eqz v5, :cond_1

    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 47
    .line 48
    .line 49
    move-result v5

    .line 50
    add-int/lit8 v5, v5, -0x1

    .line 51
    .line 52
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v4

    .line 60
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v5

    .line 64
    if-nez v5, :cond_4

    .line 65
    .line 66
    sget-object v5, Lcom/kousei/framework/t0;->c:Lcom/kousei/framework/t0;

    .line 67
    .line 68
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_1
    const-string v5, "?"

    .line 73
    .line 74
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 75
    .line 76
    .line 77
    move-result v5

    .line 78
    if-eqz v5, :cond_2

    .line 79
    .line 80
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 81
    .line 82
    .line 83
    move-result v5

    .line 84
    add-int/lit8 v5, v5, -0x1

    .line 85
    .line 86
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object v4

    .line 90
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v4

    .line 94
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 95
    .line 96
    .line 97
    move-result v5

    .line 98
    if-nez v5, :cond_4

    .line 99
    .line 100
    sget-object v5, Lcom/kousei/framework/t0;->b:Lcom/kousei/framework/t0;

    .line 101
    .line 102
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 103
    .line 104
    .line 105
    goto :goto_1

    .line 106
    :cond_2
    const-string v5, "-"

    .line 107
    .line 108
    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 109
    .line 110
    .line 111
    move-result v5

    .line 112
    if-eqz v5, :cond_3

    .line 113
    .line 114
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 115
    .line 116
    .line 117
    move-result v5

    .line 118
    add-int/lit8 v5, v5, -0x1

    .line 119
    .line 120
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    if-nez v5, :cond_4

    .line 133
    .line 134
    sget-object v5, Lcom/kousei/framework/t0;->d:Lcom/kousei/framework/t0;

    .line 135
    .line 136
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 137
    .line 138
    .line 139
    goto :goto_1

    .line 140
    :cond_3
    sget-object v5, Lcom/kousei/framework/t0;->a:Lcom/kousei/framework/t0;

    .line 141
    .line 142
    invoke-virtual {v0, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 143
    .line 144
    .line 145
    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    .line 146
    .line 147
    goto/16 :goto_0

    .line 148
    .line 149
    :cond_5
    return-object v0
.end method

.method public static s(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    const-string v1, "UTC"

    .line 10
    .line 11
    invoke-static {v1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-static {v1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    .line 16
    .line 17
    .line 18
    move-result-object v1

    .line 19
    const/4 v2, 0x1

    .line 20
    invoke-virtual {v1, v2}, Ljava/util/Calendar;->get(I)I

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    const/4 v4, 0x2

    .line 25
    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    add-int/2addr v5, v2

    .line 30
    const/4 v6, 0x5

    .line 31
    invoke-virtual {v1, v6}, Ljava/util/Calendar;->get(I)I

    .line 32
    .line 33
    .line 34
    move-result v1

    .line 35
    const-string v6, "today"

    .line 36
    .line 37
    invoke-virtual {v0, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    const-string v7, "%04d-%02d-%02d"

    .line 42
    .line 43
    if-eqz v6, :cond_1

    .line 44
    .line 45
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 46
    .line 47
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 48
    .line 49
    .line 50
    move-result-object v0

    .line 51
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    invoke-static {p0, v7, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    return-object p0

    .line 68
    :cond_1
    sget-object v6, Lcom/kousei/framework/v0;->s:Ljava/util/regex/Pattern;

    .line 69
    .line 70
    invoke-virtual {v6, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    .line 75
    .line 76
    .line 77
    move-result v6

    .line 78
    if-nez v6, :cond_2

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_2
    const-string v6, "YYYY"

    .line 82
    .line 83
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v8

    .line 87
    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 88
    .line 89
    .line 90
    move-result v6

    .line 91
    const-string v8, "MM"

    .line 92
    .line 93
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object v9

    .line 97
    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 98
    .line 99
    .line 100
    move-result v8

    .line 101
    const-string v9, "DD"

    .line 102
    .line 103
    const/4 v10, 0x3

    .line 104
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v11

    .line 108
    invoke-virtual {v9, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v9

    .line 112
    if-nez v6, :cond_3

    .line 113
    .line 114
    if-nez v8, :cond_3

    .line 115
    .line 116
    if-nez v9, :cond_3

    .line 117
    .line 118
    :goto_0
    return-object p0

    .line 119
    :cond_3
    if-eqz v6, :cond_4

    .line 120
    .line 121
    goto :goto_1

    .line 122
    :cond_4
    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 123
    .line 124
    .line 125
    move-result-object p0

    .line 126
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 127
    .line 128
    .line 129
    move-result v3

    .line 130
    :goto_1
    if-eqz v8, :cond_5

    .line 131
    .line 132
    goto :goto_2

    .line 133
    :cond_5
    invoke-virtual {v0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p0

    .line 137
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 138
    .line 139
    .line 140
    move-result v5

    .line 141
    :goto_2
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object p0

    .line 145
    if-nez p0, :cond_6

    .line 146
    .line 147
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 148
    .line 149
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 150
    .line 151
    .line 152
    move-result-object v0

    .line 153
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 154
    .line 155
    .line 156
    move-result-object v1

    .line 157
    filled-new-array {v0, v1}, [Ljava/lang/Object;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    const-string v1, "%04d-%02d"

    .line 162
    .line 163
    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 164
    .line 165
    .line 166
    move-result-object p0

    .line 167
    return-object p0

    .line 168
    :cond_6
    if-eqz v9, :cond_7

    .line 169
    .line 170
    goto :goto_3

    .line 171
    :cond_7
    invoke-virtual {v0, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object p0

    .line 175
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 176
    .line 177
    .line 178
    move-result v1

    .line 179
    :goto_3
    if-nez v6, :cond_8

    .line 180
    .line 181
    if-eqz v8, :cond_9

    .line 182
    .line 183
    :cond_8
    if-lt v5, v2, :cond_9

    .line 184
    .line 185
    const/16 p0, 0xc

    .line 186
    .line 187
    if-gt v5, p0, :cond_9

    .line 188
    .line 189
    invoke-static {v3, v5}, Ljava/time/YearMonth;->of(II)Ljava/time/YearMonth;

    .line 190
    .line 191
    .line 192
    move-result-object p0

    .line 193
    invoke-virtual {p0}, Ljava/time/YearMonth;->lengthOfMonth()I

    .line 194
    .line 195
    .line 196
    move-result p0

    .line 197
    invoke-static {v1, p0}, Ljava/lang/Math;->min(II)I

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    :cond_9
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 202
    .line 203
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 208
    .line 209
    .line 210
    move-result-object v2

    .line 211
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 212
    .line 213
    .line 214
    move-result-object v1

    .line 215
    filled-new-array {v0, v2, v1}, [Ljava/lang/Object;

    .line 216
    .line 217
    .line 218
    move-result-object v0

    .line 219
    invoke-static {p0, v7, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 220
    .line 221
    .line 222
    move-result-object p0

    .line 223
    return-object p0
.end method

.method public static t(Ljava/lang/String;)V
    .locals 4

    .line 1
    :try_start_0
    sget-object v0, Lcom/kousei/framework/v0;->o:Ljava/io/File;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 8
    .line 9
    .line 10
    new-instance v1, Lorg/json/JSONObject;

    .line 11
    .line 12
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 13
    .line 14
    .line 15
    const-string v2, "serial"

    .line 16
    .line 17
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    const-string p0, "cachedAt"

    .line 21
    .line 22
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 23
    .line 24
    .line 25
    move-result-wide v2

    .line 26
    invoke-virtual {v1, p0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    new-instance p0, Ljava/io/FileWriter;

    .line 30
    .line 31
    invoke-direct {p0, v0}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    :try_start_1
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {p0, v1}, Ljava/io/Writer;->write(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    .line 40
    .line 41
    :try_start_2
    invoke-virtual {p0}, Ljava/io/Writer;->close()V

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object p0

    .line 48
    const/16 v0, 0x180

    .line 49
    .line 50
    invoke-static {p0, v0}, Landroid/system/Os;->chmod(Ljava/lang/String;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 51
    .line 52
    .line 53
    return-void

    .line 54
    :catchall_0
    move-exception v0

    .line 55
    :try_start_3
    invoke-virtual {p0}, Ljava/io/Writer;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 56
    .line 57
    .line 58
    goto :goto_0

    .line 59
    :catchall_1
    move-exception p0

    .line 60
    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 61
    .line 62
    .line 63
    :goto_0
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 64
    :catch_0
    move-exception p0

    .line 65
    const-string v0, "TrickyStoreService"

    .line 66
    .line 67
    const-string v1, "Failed to write revocation cache"

    .line 68
    .line 69
    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    .line 71
    .line 72
    return-void
.end method


# virtual methods
.method public final f()Lcom/kousei/framework/g0;
    .locals 10

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/kousei/framework/v0;->h:J

    .line 6
    .line 7
    const-wide/16 v4, 0x0

    .line 8
    .line 9
    cmp-long v2, v2, v4

    .line 10
    .line 11
    const-wide/16 v6, 0x1388

    .line 12
    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    iget-wide v2, p0, Lcom/kousei/framework/v0;->h:J

    .line 16
    .line 17
    sub-long/2addr v0, v2

    .line 18
    cmp-long v0, v0, v6

    .line 19
    .line 20
    if-gez v0, :cond_0

    .line 21
    .line 22
    goto :goto_1

    .line 23
    :cond_0
    iget-object v0, p0, Lcom/kousei/framework/v0;->f:Ljava/lang/Object;

    .line 24
    .line 25
    monitor-enter v0

    .line 26
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 27
    .line 28
    .line 29
    move-result-wide v1

    .line 30
    iget-wide v8, p0, Lcom/kousei/framework/v0;->h:J

    .line 31
    .line 32
    cmp-long v3, v8, v4

    .line 33
    .line 34
    if-eqz v3, :cond_1

    .line 35
    .line 36
    iget-wide v3, p0, Lcom/kousei/framework/v0;->h:J

    .line 37
    .line 38
    sub-long v3, v1, v3

    .line 39
    .line 40
    cmp-long v3, v3, v6

    .line 41
    .line 42
    if-ltz v3, :cond_2

    .line 43
    .line 44
    goto :goto_0

    .line 45
    :catchall_0
    move-exception p0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    :goto_0
    iput-wide v1, p0, Lcom/kousei/framework/v0;->h:J

    .line 48
    .line 49
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->p()V

    .line 50
    .line 51
    .line 52
    :cond_2
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    :goto_1
    iget-object p0, p0, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 54
    .line 55
    return-object p0

    .line 56
    :goto_2
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 57
    throw p0
.end method

.method public final g()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    new-instance v1, Lcom/kousei/framework/r0;

    .line 4
    .line 5
    invoke-direct {v1, p0}, Lcom/kousei/framework/r0;-><init>(Lcom/kousei/framework/v0;)V

    .line 6
    .line 7
    .line 8
    iput-object v1, v0, Lcom/kousei/framework/o0;->a:Lcom/kousei/framework/m0;

    .line 9
    .line 10
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->r()V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lcom/kousei/framework/v0;->f:Ljava/lang/Object;

    .line 14
    .line 15
    monitor-enter v0

    .line 16
    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 17
    .line 18
    .line 19
    move-result-wide v1

    .line 20
    iput-wide v1, p0, Lcom/kousei/framework/v0;->h:J

    .line 21
    .line 22
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->p()V

    .line 23
    .line 24
    .line 25
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 26
    iget-object v1, p0, Lcom/kousei/framework/v0;->g:Ljava/lang/Object;

    .line 27
    .line 28
    monitor-enter v1

    .line 29
    :try_start_1
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    .line 30
    .line 31
    .line 32
    move-result-wide v2

    .line 33
    iput-wide v2, p0, Lcom/kousei/framework/v0;->i:J

    .line 34
    .line 35
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->q()V

    .line 36
    .line 37
    .line 38
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 39
    iget-object p0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 40
    .line 41
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->o()V

    .line 42
    .line 43
    .line 44
    const-string p0, "TrickyStoreService"

    .line 45
    .line 46
    const-string v0, "TrickyStoreService initialized"

    .line 47
    .line 48
    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    return-void

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 54
    throw p0

    .line 55
    :catchall_1
    move-exception p0

    .line 56
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 57
    throw p0
.end method

.method public final h()Z
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/v0;->b:Ljava/lang/Boolean;

    .line 2
    .line 3
    const-wide/32 v1, 0x493e0

    .line 4
    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_4

    .line 13
    .line 14
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 15
    .line 16
    .line 17
    move-result-wide v3

    .line 18
    iget-wide v5, p0, Lcom/kousei/framework/v0;->c:J

    .line 19
    .line 20
    sub-long/2addr v3, v5

    .line 21
    cmp-long v0, v3, v1

    .line 22
    .line 23
    if-gez v0, :cond_0

    .line 24
    .line 25
    goto :goto_1

    .line 26
    :cond_0
    monitor-enter p0

    .line 27
    :try_start_0
    iget-object v0, p0, Lcom/kousei/framework/v0;->b:Ljava/lang/Boolean;

    .line 28
    .line 29
    if-eqz v0, :cond_2

    .line 30
    .line 31
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-eqz v0, :cond_1

    .line 36
    .line 37
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 38
    .line 39
    .line 40
    move-result-wide v3

    .line 41
    iget-wide v5, p0, Lcom/kousei/framework/v0;->c:J

    .line 42
    .line 43
    sub-long/2addr v3, v5

    .line 44
    cmp-long v0, v3, v1

    .line 45
    .line 46
    if-gez v0, :cond_2

    .line 47
    .line 48
    :cond_1
    const/4 v0, 0x1

    .line 49
    goto :goto_0

    .line 50
    :cond_2
    const/4 v0, 0x0

    .line 51
    :goto_0
    if-eqz v0, :cond_3

    .line 52
    .line 53
    monitor-exit p0

    .line 54
    goto :goto_1

    .line 55
    :catchall_0
    move-exception v0

    .line 56
    goto :goto_2

    .line 57
    :cond_3
    invoke-static {}, Lcom/kousei/framework/v0;->b()Z

    .line 58
    .line 59
    .line 60
    move-result v0

    .line 61
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    .line 62
    .line 63
    .line 64
    move-result-object v1

    .line 65
    iput-object v1, p0, Lcom/kousei/framework/v0;->b:Ljava/lang/Boolean;

    .line 66
    .line 67
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 68
    .line 69
    .line 70
    move-result-wide v1

    .line 71
    iput-wide v1, p0, Lcom/kousei/framework/v0;->c:J

    .line 72
    .line 73
    sput-boolean v0, Lcom/kousei/framework/i;->f:Z

    .line 74
    .line 75
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 76
    :cond_4
    :goto_1
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 77
    .line 78
    iget-object p0, p0, Lcom/kousei/framework/v0;->b:Ljava/lang/Boolean;

    .line 79
    .line 80
    invoke-virtual {v0, p0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 81
    .line 82
    .line 83
    move-result p0

    .line 84
    return p0

    .line 85
    :goto_2
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 86
    throw v0
.end method

.method public final i()V
    .locals 6

    .line 1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    iget-wide v2, p0, Lcom/kousei/framework/v0;->e:J

    .line 6
    .line 7
    sub-long v2, v0, v2

    .line 8
    .line 9
    const-wide/16 v4, 0x1388

    .line 10
    .line 11
    cmp-long v2, v2, v4

    .line 12
    .line 13
    if-ltz v2, :cond_0

    .line 14
    .line 15
    iput-wide v0, p0, Lcom/kousei/framework/v0;->e:J

    .line 16
    .line 17
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->r()V

    .line 18
    .line 19
    .line 20
    :cond_0
    return-void
.end method

.method public final j([Ljava/lang/String;)Z
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    goto/16 :goto_6

    .line 5
    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->i()V

    .line 7
    .line 8
    .line 9
    array-length v1, p1

    .line 10
    move v2, v0

    .line 11
    move v3, v2

    .line 12
    :goto_0
    const-string v4, "gen"

    .line 13
    .line 14
    const/4 v5, 0x1

    .line 15
    if-ge v2, v1, :cond_9

    .line 16
    .line 17
    aget-object v6, p1, v2

    .line 18
    .line 19
    sget-object v7, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 20
    .line 21
    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v7

    .line 25
    if-eqz v7, :cond_1

    .line 26
    .line 27
    goto :goto_2

    .line 28
    :cond_1
    iget-object v7, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    check-cast v6, Lcom/kousei/framework/t0;

    .line 35
    .line 36
    if-eqz v6, :cond_8

    .line 37
    .line 38
    sget-object v3, Lcom/kousei/framework/t0;->d:Lcom/kousei/framework/t0;

    .line 39
    .line 40
    if-ne v6, v3, :cond_2

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_2
    sget-object v3, Lcom/kousei/framework/t0;->c:Lcom/kousei/framework/t0;

    .line 44
    .line 45
    if-ne v6, v3, :cond_3

    .line 46
    .line 47
    goto/16 :goto_4

    .line 48
    .line 49
    :cond_3
    sget-object v3, Lcom/kousei/framework/t0;->b:Lcom/kousei/framework/t0;

    .line 50
    .line 51
    if-ne v6, v3, :cond_4

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_4
    sget-object v3, Lcom/kousei/framework/t0;->a:Lcom/kousei/framework/t0;

    .line 55
    .line 56
    if-ne v6, v3, :cond_7

    .line 57
    .line 58
    iget-object v3, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 59
    .line 60
    invoke-virtual {v3}, Lcom/kousei/framework/o0;->c()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-eqz v4, :cond_5

    .line 69
    .line 70
    goto :goto_4

    .line 71
    :cond_5
    const-string v4, "leaf"

    .line 72
    .line 73
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    if-eqz v3, :cond_6

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_6
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->h()Z

    .line 81
    .line 82
    .line 83
    move-result v3

    .line 84
    if-eqz v3, :cond_7

    .line 85
    .line 86
    goto :goto_4

    .line 87
    :cond_7
    :goto_1
    move v3, v5

    .line 88
    :cond_8
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_9
    if-eqz v3, :cond_a

    .line 92
    .line 93
    goto :goto_6

    .line 94
    :cond_a
    iget-object v1, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 95
    .line 96
    invoke-virtual {v1}, Lcom/kousei/framework/o0;->g()Z

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    if-eqz v1, :cond_e

    .line 101
    .line 102
    array-length v1, p1

    .line 103
    move v2, v0

    .line 104
    :goto_3
    if-ge v2, v1, :cond_e

    .line 105
    .line 106
    aget-object v3, p1, v2

    .line 107
    .line 108
    sget-object v6, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 109
    .line 110
    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v3

    .line 114
    if-eqz v3, :cond_b

    .line 115
    .line 116
    goto :goto_5

    .line 117
    :cond_b
    iget-object v3, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 118
    .line 119
    invoke-virtual {v3}, Lcom/kousei/framework/o0;->c()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v3

    .line 123
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    if-eqz v6, :cond_c

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_c
    const-string v6, "auto"

    .line 131
    .line 132
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v3

    .line 136
    if-eqz v3, :cond_d

    .line 137
    .line 138
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->h()Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-eqz v3, :cond_d

    .line 143
    .line 144
    :goto_4
    return v5

    .line 145
    :cond_d
    :goto_5
    add-int/lit8 v2, v2, 0x1

    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_e
    :goto_6
    return v0
.end method

.method public final k([Ljava/lang/String;)Z
    .locals 8

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p1, :cond_0

    .line 3
    .line 4
    goto/16 :goto_6

    .line 5
    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->i()V

    .line 7
    .line 8
    .line 9
    array-length v1, p1

    .line 10
    move v2, v0

    .line 11
    move v3, v2

    .line 12
    :goto_0
    const-string v4, "leaf"

    .line 13
    .line 14
    const/4 v5, 0x1

    .line 15
    if-ge v2, v1, :cond_9

    .line 16
    .line 17
    aget-object v6, p1, v2

    .line 18
    .line 19
    sget-object v7, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 20
    .line 21
    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v7

    .line 25
    if-eqz v7, :cond_1

    .line 26
    .line 27
    goto :goto_2

    .line 28
    :cond_1
    iget-object v7, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;

    .line 29
    .line 30
    invoke-interface {v7, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    .line 32
    .line 33
    move-result-object v6

    .line 34
    check-cast v6, Lcom/kousei/framework/t0;

    .line 35
    .line 36
    if-eqz v6, :cond_8

    .line 37
    .line 38
    sget-object v3, Lcom/kousei/framework/t0;->d:Lcom/kousei/framework/t0;

    .line 39
    .line 40
    if-ne v6, v3, :cond_2

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_2
    sget-object v3, Lcom/kousei/framework/t0;->b:Lcom/kousei/framework/t0;

    .line 44
    .line 45
    if-ne v6, v3, :cond_3

    .line 46
    .line 47
    goto/16 :goto_4

    .line 48
    .line 49
    :cond_3
    sget-object v3, Lcom/kousei/framework/t0;->c:Lcom/kousei/framework/t0;

    .line 50
    .line 51
    if-ne v6, v3, :cond_4

    .line 52
    .line 53
    goto :goto_1

    .line 54
    :cond_4
    sget-object v3, Lcom/kousei/framework/t0;->a:Lcom/kousei/framework/t0;

    .line 55
    .line 56
    if-ne v6, v3, :cond_7

    .line 57
    .line 58
    iget-object v3, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 59
    .line 60
    invoke-virtual {v3}, Lcom/kousei/framework/o0;->c()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v3

    .line 64
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 65
    .line 66
    .line 67
    move-result v4

    .line 68
    if-eqz v4, :cond_5

    .line 69
    .line 70
    goto :goto_4

    .line 71
    :cond_5
    const-string v4, "gen"

    .line 72
    .line 73
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 74
    .line 75
    .line 76
    move-result v3

    .line 77
    if-eqz v3, :cond_6

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_6
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->h()Z

    .line 81
    .line 82
    .line 83
    move-result v3

    .line 84
    if-nez v3, :cond_7

    .line 85
    .line 86
    goto :goto_4

    .line 87
    :cond_7
    :goto_1
    move v3, v5

    .line 88
    :cond_8
    :goto_2
    add-int/lit8 v2, v2, 0x1

    .line 89
    .line 90
    goto :goto_0

    .line 91
    :cond_9
    if-eqz v3, :cond_a

    .line 92
    .line 93
    goto :goto_6

    .line 94
    :cond_a
    iget-object v1, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 95
    .line 96
    invoke-virtual {v1}, Lcom/kousei/framework/o0;->g()Z

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    if-eqz v1, :cond_e

    .line 101
    .line 102
    array-length v1, p1

    .line 103
    move v2, v0

    .line 104
    :goto_3
    if-ge v2, v1, :cond_e

    .line 105
    .line 106
    aget-object v3, p1, v2

    .line 107
    .line 108
    sget-object v6, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 109
    .line 110
    invoke-interface {v6, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 111
    .line 112
    .line 113
    move-result v3

    .line 114
    if-eqz v3, :cond_b

    .line 115
    .line 116
    goto :goto_5

    .line 117
    :cond_b
    iget-object v3, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 118
    .line 119
    invoke-virtual {v3}, Lcom/kousei/framework/o0;->c()Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v3

    .line 123
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v6

    .line 127
    if-eqz v6, :cond_c

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_c
    const-string v6, "auto"

    .line 131
    .line 132
    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 133
    .line 134
    .line 135
    move-result v3

    .line 136
    if-eqz v3, :cond_d

    .line 137
    .line 138
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->h()Z

    .line 139
    .line 140
    .line 141
    move-result v3

    .line 142
    if-nez v3, :cond_d

    .line 143
    .line 144
    :goto_4
    return v5

    .line 145
    :cond_d
    :goto_5
    add-int/lit8 v2, v2, 0x1

    .line 146
    .line 147
    goto :goto_3

    .line 148
    :cond_e
    :goto_6
    return v0
.end method

.method public final p()V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/kousei/framework/o0;->o()V

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 11
    .line 12
    if-nez v1, :cond_1

    .line 13
    .line 14
    invoke-virtual {v0}, Lcom/kousei/framework/o0;->o()V

    .line 15
    .line 16
    .line 17
    :cond_1
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 18
    .line 19
    const-string v2, "rkp"

    .line 20
    .line 21
    if-eqz v1, :cond_2

    .line 22
    .line 23
    iget-object v1, v0, Lcom/kousei/framework/o0;->g:Ljava/lang/String;

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_2
    const-string v1, "kaorios_keybox_active_profile"

    .line 27
    .line 28
    invoke-static {v1}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    if-eqz v1, :cond_3

    .line 33
    .line 34
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 35
    .line 36
    .line 37
    move-result-object v1

    .line 38
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 39
    .line 40
    .line 41
    move-result v1

    .line 42
    if-eqz v1, :cond_3

    .line 43
    .line 44
    move-object v1, v2

    .line 45
    goto :goto_0

    .line 46
    :cond_3
    const-string v1, "hw"

    .line 47
    .line 48
    :goto_0
    invoke-virtual {v2, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 49
    .line 50
    .line 51
    move-result v1

    .line 52
    iget-boolean v2, v0, Lcom/kousei/framework/o0;->b:Z

    .line 53
    .line 54
    const-string v3, "kaorios_keybox_hw_xml"

    .line 55
    .line 56
    const-string v4, "kaorios_keybox_rkp_xml"

    .line 57
    .line 58
    if-eqz v1, :cond_7

    .line 59
    .line 60
    if-eqz v2, :cond_4

    .line 61
    .line 62
    iget-object v1, v0, Lcom/kousei/framework/o0;->i:Ljava/lang/String;

    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_4
    invoke-static {v4}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v1

    .line 69
    :goto_1
    if-eqz v1, :cond_5

    .line 70
    .line 71
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v2

    .line 75
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 76
    .line 77
    .line 78
    move-result v2

    .line 79
    if-nez v2, :cond_5

    .line 80
    .line 81
    goto :goto_7

    .line 82
    :cond_5
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 83
    .line 84
    if-eqz v1, :cond_6

    .line 85
    .line 86
    iget-object v1, v0, Lcom/kousei/framework/o0;->h:Ljava/lang/String;

    .line 87
    .line 88
    goto :goto_2

    .line 89
    :cond_6
    invoke-static {v3}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v1

    .line 93
    :goto_2
    if-eqz v1, :cond_b

    .line 94
    .line 95
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v2

    .line 99
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 100
    .line 101
    .line 102
    move-result v2

    .line 103
    if-nez v2, :cond_b

    .line 104
    .line 105
    goto :goto_7

    .line 106
    :cond_7
    if-eqz v2, :cond_8

    .line 107
    .line 108
    iget-object v1, v0, Lcom/kousei/framework/o0;->h:Ljava/lang/String;

    .line 109
    .line 110
    goto :goto_3

    .line 111
    :cond_8
    invoke-static {v3}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 112
    .line 113
    .line 114
    move-result-object v1

    .line 115
    :goto_3
    if-eqz v1, :cond_9

    .line 116
    .line 117
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 118
    .line 119
    .line 120
    move-result-object v2

    .line 121
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 122
    .line 123
    .line 124
    move-result v2

    .line 125
    if-nez v2, :cond_9

    .line 126
    .line 127
    goto :goto_7

    .line 128
    :cond_9
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 129
    .line 130
    if-eqz v1, :cond_a

    .line 131
    .line 132
    iget-object v1, v0, Lcom/kousei/framework/o0;->i:Ljava/lang/String;

    .line 133
    .line 134
    goto :goto_4

    .line 135
    :cond_a
    invoke-static {v4}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    :goto_4
    if-eqz v1, :cond_b

    .line 140
    .line 141
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v2

    .line 145
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 146
    .line 147
    .line 148
    move-result v2

    .line 149
    if-nez v2, :cond_b

    .line 150
    .line 151
    goto :goto_7

    .line 152
    :cond_b
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 153
    .line 154
    if-eqz v1, :cond_c

    .line 155
    .line 156
    iget-object v0, v0, Lcom/kousei/framework/o0;->e:Ljava/lang/String;

    .line 157
    .line 158
    :goto_5
    move-object v1, v0

    .line 159
    goto :goto_6

    .line 160
    :cond_c
    const-string v0, "kaorios_keybox_xml"

    .line 161
    .line 162
    invoke-static {v0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 163
    .line 164
    .line 165
    move-result-object v0

    .line 166
    goto :goto_5

    .line 167
    :goto_6
    if-nez v1, :cond_d

    .line 168
    .line 169
    const-string v0, "keybox"

    .line 170
    .line 171
    invoke-static {v0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    :cond_d
    :goto_7
    const/4 v0, 0x0

    .line 176
    if-eqz v1, :cond_1a

    .line 177
    .line 178
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v2

    .line 182
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 183
    .line 184
    .line 185
    move-result v2

    .line 186
    if-eqz v2, :cond_e

    .line 187
    .line 188
    goto/16 :goto_e

    .line 189
    .line 190
    :cond_e
    :try_start_0
    const-string v2, "SHA-256"

    .line 191
    .line 192
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 193
    .line 194
    .line 195
    move-result-object v2

    .line 196
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 197
    .line 198
    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 199
    .line 200
    .line 201
    move-result-object v3

    .line 202
    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    .line 203
    .line 204
    .line 205
    move-result-object v2

    .line 206
    sget-object v3, Lcom/kousei/framework/i;->a:Ljava/io/File;

    .line 207
    .line 208
    new-instance v3, Ljava/lang/StringBuilder;

    .line 209
    .line 210
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 211
    .line 212
    .line 213
    array-length v4, v2

    .line 214
    const/4 v5, 0x0

    .line 215
    :goto_8
    if-ge v5, v4, :cond_f

    .line 216
    .line 217
    aget-byte v6, v2, v5

    .line 218
    .line 219
    const-string v7, "%02x"

    .line 220
    .line 221
    invoke-static {v6}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    .line 222
    .line 223
    .line 224
    move-result-object v6

    .line 225
    filled-new-array {v6}, [Ljava/lang/Object;

    .line 226
    .line 227
    .line 228
    move-result-object v6

    .line 229
    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 230
    .line 231
    .line 232
    move-result-object v6

    .line 233
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 234
    .line 235
    .line 236
    add-int/lit8 v5, v5, 0x1

    .line 237
    .line 238
    goto :goto_8

    .line 239
    :cond_f
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 240
    .line 241
    .line 242
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 243
    iget-object v3, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 244
    .line 245
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 246
    .line 247
    .line 248
    move-result v3

    .line 249
    if-eqz v3, :cond_10

    .line 250
    .line 251
    goto/16 :goto_d

    .line 252
    .line 253
    :cond_10
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object v1

    .line 257
    const-string v3, "<"

    .line 258
    .line 259
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 260
    .line 261
    .line 262
    move-result v4

    .line 263
    if-eqz v4, :cond_11

    .line 264
    .line 265
    goto :goto_9

    .line 266
    :cond_11
    :try_start_1
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    .line 267
    .line 268
    .line 269
    move-result-object v4

    .line 270
    invoke-virtual {v4, v1}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    .line 271
    .line 272
    .line 273
    move-result-object v1

    .line 274
    new-instance v4, Ljava/lang/String;

    .line 275
    .line 276
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 277
    .line 278
    invoke-direct {v4, v1, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 279
    .line 280
    .line 281
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v1

    .line 285
    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 286
    .line 287
    .line 288
    move-result v3
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_0

    .line 289
    if-eqz v3, :cond_12

    .line 290
    .line 291
    goto :goto_9

    .line 292
    :catch_0
    :cond_12
    move-object v1, v0

    .line 293
    :goto_9
    const-string v3, "TrickyStoreService"

    .line 294
    .line 295
    if-nez v1, :cond_13

    .line 296
    .line 297
    const-string p0, "Keybox payload not recognised as XML or base64-encoded XML"

    .line 298
    .line 299
    invoke-static {v3, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 300
    .line 301
    .line 302
    return-void

    .line 303
    :cond_13
    :try_start_2
    sget-object v4, Lcom/kousei/framework/v0;->q:Ljava/util/regex/Pattern;

    .line 304
    .line 305
    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 306
    .line 307
    .line 308
    move-result-object v4

    .line 309
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    .line 310
    .line 311
    .line 312
    move-result v4

    .line 313
    if-nez v4, :cond_14

    .line 314
    .line 315
    sget-object v4, Lcom/kousei/framework/v0;->r:Ljava/util/regex/Pattern;

    .line 316
    .line 317
    invoke-virtual {v4, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    .line 318
    .line 319
    .line 320
    move-result-object v4

    .line 321
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    .line 322
    .line 323
    .line 324
    move-result v4

    .line 325
    if-nez v4, :cond_14

    .line 326
    .line 327
    const-string v4, "No ECDSA or RSA key block"

    .line 328
    .line 329
    goto :goto_a

    .line 330
    :cond_14
    const-string v4, "<serial>"

    .line 331
    .line 332
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 333
    .line 334
    .line 335
    move-result v4

    .line 336
    if-nez v4, :cond_15

    .line 337
    .line 338
    const-string v4, "DeviceID"

    .line 339
    .line 340
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 341
    .line 342
    .line 343
    move-result v4

    .line 344
    if-nez v4, :cond_15

    .line 345
    .line 346
    const-string v4, "NumberOfKeyboxes"

    .line 347
    .line 348
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 349
    .line 350
    .line 351
    move-result v4

    .line 352
    if-nez v4, :cond_15

    .line 353
    .line 354
    const-string v4, "No serial, DeviceID or NumberOfKeyboxes"

    .line 355
    .line 356
    goto :goto_a

    .line 357
    :cond_15
    move-object v4, v0

    .line 358
    :goto_a
    if-eqz v4, :cond_16

    .line 359
    .line 360
    iput-object v0, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 361
    .line 362
    new-instance v1, Ljava/lang/StringBuilder;

    .line 363
    .line 364
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 365
    .line 366
    .line 367
    const-string v2, "Keybox XML failed structural validation: "

    .line 368
    .line 369
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 370
    .line 371
    .line 372
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 373
    .line 374
    .line 375
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 376
    .line 377
    .line 378
    move-result-object v1

    .line 379
    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 380
    .line 381
    .line 382
    goto :goto_d

    .line 383
    :catch_1
    move-exception v1

    .line 384
    goto :goto_c

    .line 385
    :cond_16
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 386
    .line 387
    .line 388
    move-result-wide v4

    .line 389
    iget-wide v6, p0, Lcom/kousei/framework/v0;->d:J

    .line 390
    .line 391
    sub-long v6, v4, v6

    .line 392
    .line 393
    const-wide/32 v8, 0x5265c00

    .line 394
    .line 395
    .line 396
    cmp-long v6, v6, v8

    .line 397
    .line 398
    if-gez v6, :cond_17

    .line 399
    .line 400
    const-string v4, "Skipping revocation check \u2014 ran within 24h"

    .line 401
    .line 402
    invoke-static {v3, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 403
    .line 404
    .line 405
    goto :goto_b

    .line 406
    :cond_17
    new-instance v6, Ljava/lang/Thread;

    .line 407
    .line 408
    new-instance v7, Lcom/kousei/framework/q0;

    .line 409
    .line 410
    invoke-direct {v7, p0, v1, v4, v5}, Lcom/kousei/framework/q0;-><init>(Lcom/kousei/framework/v0;Ljava/lang/String;J)V

    .line 411
    .line 412
    .line 413
    const-string v4, "TrickyStore-RevocationCheck"

    .line 414
    .line 415
    invoke-direct {v6, v7, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 416
    .line 417
    .line 418
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 419
    .line 420
    .line 421
    :goto_b
    iget-object v4, p0, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 422
    .line 423
    invoke-virtual {v4, v1}, Lcom/kousei/framework/g0;->e(Ljava/lang/String;)Z

    .line 424
    .line 425
    .line 426
    move-result v1

    .line 427
    if-nez v1, :cond_18

    .line 428
    .line 429
    iput-object v0, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 430
    .line 431
    goto :goto_d

    .line 432
    :cond_18
    iget-object v1, p0, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 433
    .line 434
    iget-object v1, v1, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 435
    .line 436
    invoke-virtual {v1}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 437
    .line 438
    .line 439
    move-result v1

    .line 440
    if-nez v1, :cond_19

    .line 441
    .line 442
    iput-object v2, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 443
    .line 444
    const-string v1, "Keybox updated successfully"

    .line 445
    .line 446
    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 447
    .line 448
    .line 449
    goto :goto_d

    .line 450
    :cond_19
    iput-object v0, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 451
    .line 452
    const-string v1, "Keybox parse produced no usable entries"

    .line 453
    .line 454
    invoke-static {v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    .line 455
    .line 456
    .line 457
    goto :goto_d

    .line 458
    :goto_c
    iput-object v0, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 459
    .line 460
    const-string p0, "Failed to update keybox"

    .line 461
    .line 462
    invoke-static {v3, p0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 463
    .line 464
    .line 465
    :goto_d
    return-void

    .line 466
    :catch_2
    move-exception p0

    .line 467
    new-instance v0, Ljava/lang/IllegalStateException;

    .line 468
    .line 469
    const-string v1, "SHA-256 unavailable"

    .line 470
    .line 471
    invoke-direct {v0, v1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 472
    .line 473
    .line 474
    throw v0

    .line 475
    :cond_1a
    :goto_e
    iget-object v1, p0, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 476
    .line 477
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 478
    .line 479
    .line 480
    new-instance v2, Ljava/util/concurrent/ConcurrentHashMap;

    .line 481
    .line 482
    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    .line 483
    .line 484
    .line 485
    iput-object v2, v1, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 486
    .line 487
    sget-boolean v1, Lcom/kousei/framework/i;->g:Z

    .line 488
    .line 489
    if-eqz v1, :cond_1b

    .line 490
    .line 491
    sput-object v0, Lcom/kousei/framework/i;->d:[B

    .line 492
    .line 493
    :cond_1b
    sget-boolean v1, Lcom/kousei/framework/i;->h:Z

    .line 494
    .line 495
    if-eqz v1, :cond_1c

    .line 496
    .line 497
    sput-object v0, Lcom/kousei/framework/i;->e:[B

    .line 498
    .line 499
    :cond_1c
    const-string v1, "KeyBoxManager"

    .line 500
    .line 501
    const-string v2, "Keyboxes cleared"

    .line 502
    .line 503
    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 504
    .line 505
    .line 506
    iput-object v0, p0, Lcom/kousei/framework/v0;->k:Ljava/lang/String;

    .line 507
    .line 508
    return-void
.end method

.method public final q()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {v0}, Lcom/kousei/framework/o0;->o()V

    .line 8
    .line 9
    .line 10
    :cond_0
    iget-boolean v1, v0, Lcom/kousei/framework/o0;->b:Z

    .line 11
    .line 12
    if-eqz v1, :cond_1

    .line 13
    .line 14
    iget-object v0, v0, Lcom/kousei/framework/o0;->f:Ljava/lang/String;

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_1
    const-string v0, "kaorios_security_patch"

    .line 18
    .line 19
    invoke-static {v0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    :goto_0
    if-nez v0, :cond_2

    .line 24
    .line 25
    const-string v0, "patch"

    .line 26
    .line 27
    invoke-static {v0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    :cond_2
    if-eqz v0, :cond_5

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_3

    .line 42
    .line 43
    goto :goto_2

    .line 44
    :cond_3
    :try_start_0
    new-instance v1, Lcom/kousei/framework/u0;

    .line 45
    .line 46
    invoke-direct {v1}, Lcom/kousei/framework/u0;-><init>()V

    .line 47
    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v0

    .line 53
    const-string v2, "{"

    .line 54
    .line 55
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    if-eqz v2, :cond_4

    .line 60
    .line 61
    invoke-static {v0, v1}, Lcom/kousei/framework/v0;->l(Ljava/lang/String;Lcom/kousei/framework/u0;)V

    .line 62
    .line 63
    .line 64
    goto :goto_1

    .line 65
    :cond_4
    invoke-static {v0, v1}, Lcom/kousei/framework/v0;->m(Ljava/lang/String;Lcom/kousei/framework/u0;)V

    .line 66
    .line 67
    .line 68
    :goto_1
    new-instance v0, Lcom/kousei/framework/u0;

    .line 69
    .line 70
    iget-object v2, v1, Lcom/kousei/framework/u0;->a:Lcom/kousei/framework/s0;

    .line 71
    .line 72
    iget-object v1, v1, Lcom/kousei/framework/u0;->b:Ljava/util/Map;

    .line 73
    .line 74
    check-cast v1, Ljava/util/HashMap;

    .line 75
    .line 76
    invoke-direct {v0, v2, v1}, Lcom/kousei/framework/u0;-><init>(Lcom/kousei/framework/s0;Ljava/util/Map;)V

    .line 77
    .line 78
    .line 79
    iput-object v0, p0, Lcom/kousei/framework/v0;->j:Lcom/kousei/framework/u0;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 80
    .line 81
    return-void

    .line 82
    :catch_0
    move-exception p0

    .line 83
    const-string v0, "TrickyStoreService"

    .line 84
    .line 85
    const-string v1, "Invalid patch levels; retaining previous configuration"

    .line 86
    .line 87
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    .line 89
    .line 90
    return-void

    .line 91
    :cond_5
    :goto_2
    new-instance v0, Lcom/kousei/framework/u0;

    .line 92
    .line 93
    sget-object v1, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 94
    .line 95
    const/4 v2, 0x0

    .line 96
    invoke-direct {v0, v2, v1}, Lcom/kousei/framework/u0;-><init>(Lcom/kousei/framework/s0;Ljava/util/Map;)V

    .line 97
    .line 98
    .line 99
    iput-object v0, p0, Lcom/kousei/framework/v0;->j:Lcom/kousei/framework/u0;

    .line 100
    .line 101
    return-void
.end method

.method public final declared-synchronized r()V
    .locals 4

    .line 1
    const-string v0, "Updated target policies: "

    .line 2
    .line 3
    monitor-enter p0

    .line 4
    :try_start_0
    iget-object v1, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 5
    .line 6
    invoke-virtual {v1}, Lcom/kousei/framework/o0;->d()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    if-eqz v1, :cond_3

    .line 11
    .line 12
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v2

    .line 20
    if-eqz v2, :cond_0

    .line 21
    .line 22
    goto :goto_4

    .line 23
    :cond_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 27
    :try_start_1
    const-string v2, "["

    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-nez v2, :cond_2

    .line 34
    .line 35
    const-string v2, "{"

    .line 36
    .line 37
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 38
    .line 39
    .line 40
    move-result v2

    .line 41
    if-eqz v2, :cond_1

    .line 42
    .line 43
    goto :goto_0

    .line 44
    :cond_1
    invoke-static {v1}, Lcom/kousei/framework/v0;->o(Ljava/lang/String;)Ljava/util/HashMap;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    goto :goto_1

    .line 49
    :catchall_0
    move-exception v0

    .line 50
    goto :goto_5

    .line 51
    :catch_0
    move-exception v0

    .line 52
    goto :goto_2

    .line 53
    :cond_2
    :goto_0
    invoke-static {v1}, Lcom/kousei/framework/v0;->n(Ljava/lang/String;)Ljava/util/HashMap;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    :goto_1
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 58
    .line 59
    .line 60
    move-result-object v2

    .line 61
    iput-object v2, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;

    .line 62
    .line 63
    const-string v2, "TrickyStoreService"

    .line 64
    .line 65
    new-instance v3, Ljava/lang/StringBuilder;

    .line 66
    .line 67
    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 68
    .line 69
    .line 70
    invoke-interface {v1}, Ljava/util/Map;->size()I

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    .line 83
    .line 84
    goto :goto_3

    .line 85
    :goto_2
    :try_start_2
    const-string v1, "TrickyStoreService"

    .line 86
    .line 87
    const-string v2, "Invalid target policies; retaining previous configuration"

    .line 88
    .line 89
    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    .line 91
    .line 92
    :goto_3
    monitor-exit p0

    .line 93
    return-void

    .line 94
    :cond_3
    :goto_4
    :try_start_3
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 95
    .line 96
    iput-object v0, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 97
    .line 98
    monitor-exit p0

    .line 99
    return-void

    .line 100
    :goto_5
    :try_start_4
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 101
    throw v0
.end method
