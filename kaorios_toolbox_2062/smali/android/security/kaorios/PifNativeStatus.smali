.class public final Landroid/security/kaorios/PifNativeStatus;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/security/kaorios/PifNativeStatus$State;
    }
.end annotation


# instance fields
.field private final abi:Ljava/lang/String;

.field private final apiVersion:I

.field private final detail:Ljava/lang/String;

.field private final moduleVersion:Ljava/lang/String;

.field private final state:Landroid/security/kaorios/PifNativeStatus$State;


# direct methods
.method public constructor <init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V
    .locals 6

    const/4 v4, 0x0

    .line 31
    const-string v5, ""

    const-string v3, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v5}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    goto :goto_0

    .line 7
    :cond_0
    sget-object p1, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 8
    .line 9
    :goto_0
    iput-object p1, p0, Landroid/security/kaorios/PifNativeStatus;->state:Landroid/security/kaorios/PifNativeStatus$State;

    .line 10
    .line 11
    const-string p1, ""

    .line 12
    .line 13
    if-nez p2, :cond_1

    .line 14
    .line 15
    move-object p2, p1

    .line 16
    :cond_1
    iput-object p2, p0, Landroid/security/kaorios/PifNativeStatus;->detail:Ljava/lang/String;

    .line 17
    .line 18
    if-nez p3, :cond_2

    .line 19
    .line 20
    move-object p3, p1

    .line 21
    :cond_2
    iput-object p3, p0, Landroid/security/kaorios/PifNativeStatus;->moduleVersion:Ljava/lang/String;

    .line 22
    .line 23
    iput p4, p0, Landroid/security/kaorios/PifNativeStatus;->apiVersion:I

    .line 24
    .line 25
    if-nez p5, :cond_3

    .line 26
    .line 27
    move-object p5, p1

    .line 28
    :cond_3
    iput-object p5, p0, Landroid/security/kaorios/PifNativeStatus;->abi:Ljava/lang/String;

    .line 29
    .line 30
    return-void
.end method


# virtual methods
.method public getAbi()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->abi:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getApiVersion()I
    .locals 0

    .line 1
    iget p0, p0, Landroid/security/kaorios/PifNativeStatus;->apiVersion:I

    .line 2
    .line 3
    return p0
.end method

.method public getDetail()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->detail:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getModuleVersion()Ljava/lang/String;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->moduleVersion:Ljava/lang/String;

    .line 2
    .line 3
    return-object p0
.end method

.method public getState()Landroid/security/kaorios/PifNativeStatus$State;
    .locals 0

    .line 1
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->state:Landroid/security/kaorios/PifNativeStatus$State;

    .line 2
    .line 3
    return-object p0
.end method

.method public isReady()Z
    .locals 1

    .line 1
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->state:Landroid/security/kaorios/PifNativeStatus$State;

    .line 2
    .line 3
    sget-object v0, Landroid/security/kaorios/PifNativeStatus$State;->READY:Landroid/security/kaorios/PifNativeStatus$State;

    .line 4
    .line 5
    if-ne p0, v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x1

    .line 8
    return p0

    .line 9
    :cond_0
    const/4 p0, 0x0

    .line 10
    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const-string v1, "PifNativeStatus{state="

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    iget-object v1, p0, Landroid/security/kaorios/PifNativeStatus;->state:Landroid/security/kaorios/PifNativeStatus$State;

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 11
    .line 12
    .line 13
    const-string v1, ", detail=\'"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    iget-object v1, p0, Landroid/security/kaorios/PifNativeStatus;->detail:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const-string v1, "\', moduleVersion=\'"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    iget-object v1, p0, Landroid/security/kaorios/PifNativeStatus;->moduleVersion:Ljava/lang/String;

    .line 29
    .line 30
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v1, "\', apiVersion="

    .line 34
    .line 35
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    iget v1, p0, Landroid/security/kaorios/PifNativeStatus;->apiVersion:I

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    const-string v1, ", abi=\'"

    .line 44
    .line 45
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    iget-object p0, p0, Landroid/security/kaorios/PifNativeStatus;->abi:Ljava/lang/String;

    .line 49
    .line 50
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 51
    .line 52
    .line 53
    const-string p0, "\'}"

    .line 54
    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 56
    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object p0

    .line 62
    return-object p0
.end method
