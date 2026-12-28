.class public final Landroid/security/kaorios/CustomKeyStoreSpi;
.super Ljava/security/KeyStoreSpi;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field private static final TAG:Ljava/lang/String; = "CustomKeyStoreSpi"

.field public static volatile keyStoreSpi:Ljava/security/KeyStoreSpi;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/security/KeyStoreSpi;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public engineAliases()Ljava/util/Enumeration;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Enumeration<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/security/KeyStoreSpi;->engineAliases()Ljava/util/Enumeration;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public engineContainsAlias(Ljava/lang/String;)Z
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineContainsAlias(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public engineDeleteEntry(Ljava/lang/String;)V
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineDeleteEntry(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public engineEntryInstanceOf(Ljava/lang/String;Ljava/lang/Class;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/Class<",
            "+",
            "Ljava/security/KeyStore$Entry;",
            ">;)Z"
        }
    .end annotation

    .line 1
    sget-object v0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineEntryInstanceOf(Ljava/lang/String;Ljava/lang/Class;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    invoke-super {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineEntryInstanceOf(Ljava/lang/String;Ljava/lang/Class;)Z

    .line 13
    .line 14
    .line 15
    move-result p0

    .line 16
    return p0
.end method

.method public engineGetCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineGetCertificate(Ljava/lang/String;)Ljava/security/cert/Certificate;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public engineGetCertificateAlias(Ljava/security/cert/Certificate;)Ljava/lang/String;
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineGetCertificateAlias(Ljava/security/cert/Certificate;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;
    .locals 0

    .line 1
    invoke-static {}, Lcom/kousei/framework/j0;->r()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    if-nez p0, :cond_1

    .line 6
    .line 7
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 8
    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 12
    .line 13
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineGetCertificateChain(Ljava/lang/String;)[Ljava/security/cert/Certificate;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0

    .line 18
    :cond_0
    const/4 p0, 0x0

    .line 19
    return-object p0

    .line 20
    :cond_1
    const-string p0, "CustomKeyStoreSpi"

    .line 21
    .line 22
    const-string p1, "DroidGuard detected in calling stack! Throwing UnsupportedOperationException to bypass hardware attestation"

    .line 23
    .line 24
    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 25
    .line 26
    .line 27
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 28
    .line 29
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 30
    .line 31
    .line 32
    throw p0
.end method

.method public engineGetCreationDate(Ljava/lang/String;)Ljava/util/Date;
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineGetCreationDate(Ljava/lang/String;)Ljava/util/Date;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public engineGetEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineGetEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    invoke-super {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineGetEntry(Ljava/lang/String;Ljava/security/KeyStore$ProtectionParameter;)Ljava/security/KeyStore$Entry;

    .line 13
    .line 14
    .line 15
    move-result-object p0

    .line 16
    return-object p0
.end method

.method public engineGetKey(Ljava/lang/String;[C)Ljava/security/Key;
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineGetKey(Ljava/lang/String;[C)Ljava/security/Key;

    .line 8
    .line 9
    .line 10
    move-result-object p0

    .line 11
    return-object p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return-object p0
.end method

.method public engineIsCertificateEntry(Ljava/lang/String;)Z
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineIsCertificateEntry(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public engineIsKeyEntry(Ljava/lang/String;)Z
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineIsKeyEntry(Ljava/lang/String;)Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    const/4 p0, 0x1

    .line 14
    return p0

    .line 15
    :cond_0
    const/4 p0, 0x0

    .line 16
    return p0
.end method

.method public engineLoad(Ljava/io/InputStream;[C)V
    .locals 0

    .line 15
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    if-eqz p0, :cond_0

    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineLoad(Ljava/io/InputStream;[C)V

    :cond_0
    return-void
.end method

.method public engineLoad(Ljava/security/KeyStore$LoadStoreParameter;)V
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineLoad(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-super {p0, p1}, Ljava/security/KeyStoreSpi;->engineLoad(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public engineSetCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineSetCertificateEntry(Ljava/lang/String;Ljava/security/cert/Certificate;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    return-void
.end method

.method public engineSetEntry(Ljava/lang/String;Ljava/security/KeyStore$Entry;Ljava/security/KeyStore$ProtectionParameter;)V
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1, p2, p3}, Ljava/security/KeyStoreSpi;->engineSetEntry(Ljava/lang/String;Ljava/security/KeyStore$Entry;Ljava/security/KeyStore$ProtectionParameter;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-super {p0, p1, p2, p3}, Ljava/security/KeyStoreSpi;->engineSetEntry(Ljava/lang/String;Ljava/security/KeyStore$Entry;Ljava/security/KeyStore$ProtectionParameter;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method public engineSetKeyEntry(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    if-eqz p0, :cond_0

    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    invoke-virtual {p0, p1, p2, p3, p4}, Ljava/security/KeyStoreSpi;->engineSetKeyEntry(Ljava/lang/String;Ljava/security/Key;[C[Ljava/security/cert/Certificate;)V

    :cond_0
    return-void
.end method

.method public engineSetKeyEntry(Ljava/lang/String;[B[Ljava/security/cert/Certificate;)V
    .locals 0

    .line 2
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    if-eqz p0, :cond_0

    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    invoke-virtual {p0, p1, p2, p3}, Ljava/security/KeyStoreSpi;->engineSetKeyEntry(Ljava/lang/String;[B[Ljava/security/cert/Certificate;)V

    :cond_0
    return-void
.end method

.method public engineSize()I
    .locals 0

    .line 1
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/security/KeyStoreSpi;->engineSize()I

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    return p0

    .line 12
    :cond_0
    const/4 p0, 0x0

    .line 13
    return p0
.end method

.method public engineStore(Ljava/io/OutputStream;[C)V
    .locals 0

    .line 15
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    if-eqz p0, :cond_0

    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    invoke-virtual {p0, p1, p2}, Ljava/security/KeyStoreSpi;->engineStore(Ljava/io/OutputStream;[C)V

    :cond_0
    return-void
.end method

.method public engineStore(Ljava/security/KeyStore$LoadStoreParameter;)V
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-object p0, Landroid/security/kaorios/CustomKeyStoreSpi;->keyStoreSpi:Ljava/security/KeyStoreSpi;

    .line 6
    .line 7
    invoke-virtual {p0, p1}, Ljava/security/KeyStoreSpi;->engineStore(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 8
    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    invoke-super {p0, p1}, Ljava/security/KeyStoreSpi;->engineStore(Ljava/security/KeyStore$LoadStoreParameter;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method
