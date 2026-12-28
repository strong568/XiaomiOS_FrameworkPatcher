.class public final Lcom/kousei/framework/f0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/security/KeyPair;

.field public final c:Ljava/util/ArrayList;

.field public volatile d:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/security/KeyPair;Ljava/util/ArrayList;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/kousei/framework/f0;->a:Ljava/lang/String;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/kousei/framework/f0;->b:Ljava/security/KeyPair;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final a()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/kousei/framework/f0;->d:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    monitor-enter p0

    .line 7
    :try_start_0
    iget-object v0, p0, Lcom/kousei/framework/f0;->d:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    new-instance v0, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/kousei/framework/f0;->c:Ljava/util/ArrayList;

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/security/cert/Certificate;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-direct {v0, v1}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;-><init>([B)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0}, Lcom/android/internal/org/bouncycastle/cert/X509CertificateHolder;->getSubject()Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    iput-object v0, p0, Lcom/kousei/framework/f0;->d:Lcom/android/internal/org/bouncycastle/asn1/x500/X500Name;

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :catchall_0
    move-exception v0

    .line 37
    goto :goto_1

    .line 38
    :cond_1
    :goto_0
    monitor-exit p0

    .line 39
    return-object v0

    .line 40
    :goto_1
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    throw v0
.end method
