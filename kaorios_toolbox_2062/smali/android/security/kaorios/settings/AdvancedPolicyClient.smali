.class public final Landroid/security/kaorios/settings/AdvancedPolicyClient;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field private static final sDeathRecipient:Landroid/os/IBinder$DeathRecipient;

.field private static volatile sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicyClient$1;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/security/kaorios/settings/AdvancedPolicyClient$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 7
    .line 8
    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic a()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 3
    .line 4
    return-void
.end method

.method public static getRuntimeStatus()Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyClient;->getService()Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    invoke-interface {v1}, Landroid/security/kaorios/settings/IAdvancedPolicyService;->getRuntimeStatus()Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    .line 9
    .line 10
    .line 11
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    :catchall_0
    :cond_0
    return-object v0
.end method

.method public static getService()Landroid/security/kaorios/settings/IAdvancedPolicyService;
    .locals 4

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {v0}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-interface {v1}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 10
    .line 11
    .line 12
    move-result v1

    .line 13
    if-eqz v1, :cond_0

    .line 14
    .line 15
    return-object v0

    .line 16
    :cond_0
    const-class v0, Landroid/security/kaorios/settings/AdvancedPolicyClient;

    .line 17
    .line 18
    monitor-enter v0

    .line 19
    :try_start_0
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 20
    .line 21
    if-eqz v1, :cond_1

    .line 22
    .line 23
    invoke-interface {v1}, Landroid/os/IInterface;->asBinder()Landroid/os/IBinder;

    .line 24
    .line 25
    .line 26
    move-result-object v2

    .line 27
    invoke-interface {v2}, Landroid/os/IBinder;->isBinderAlive()Z

    .line 28
    .line 29
    .line 30
    move-result v2

    .line 31
    if-eqz v2, :cond_1

    .line 32
    .line 33
    monitor-exit v0

    .line 34
    return-object v1

    .line 35
    :catchall_0
    move-exception v1

    .line 36
    goto :goto_0

    .line 37
    :cond_1
    const-wide v1, -0xc6f407f661e1L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    invoke-static {v1}, Landroid/security/kaorios/settings/ServiceManagerBridge;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    .line 47
    .line 48
    .line 49
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 50
    if-eqz v1, :cond_2

    .line 51
    .line 52
    :try_start_1
    sget-object v2, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sDeathRecipient:Landroid/os/IBinder$DeathRecipient;

    .line 53
    .line 54
    const/4 v3, 0x0

    .line 55
    invoke-interface {v1, v2, v3}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 56
    .line 57
    .line 58
    :catchall_1
    :try_start_2
    invoke-static {v1}, Landroid/security/kaorios/settings/IAdvancedPolicyService$Stub;->asInterface(Landroid/os/IBinder;)Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 63
    .line 64
    monitor-exit v0

    .line 65
    return-object v1

    .line 66
    :cond_2
    const/4 v1, 0x0

    .line 67
    monitor-exit v0

    .line 68
    return-object v1

    .line 69
    :goto_0
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 70
    throw v1
.end method

.method public static resetForTest()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyClient;->sService:Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 3
    .line 4
    return-void
.end method
