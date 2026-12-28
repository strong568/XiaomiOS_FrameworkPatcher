.class public final Landroid/security/kaorios/settings/AdvancedPolicyService;
.super Landroid/security/kaorios/settings/IAdvancedPolicyService$Stub;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field private static final INITIAL_REFRESH_RETRY_DELAY_MS:J = 0x3e8L

.field public static final MAX_INITIAL_REFRESH_RETRIES:I = 0x5

.field public static final MAX_REGISTRATION_RETRIES:I = 0x5

.field private static final REGISTRATION_RETRY_DELAY_MS:J = 0x3e8L

.field private static volatile sInitState:Lcom/kousei/framework/c;

.field private static volatile sInitialRefreshRetryCount:I

.field private static volatile sInitialRefreshRetryScheduled:Z

.field private static final sInstance:Landroid/security/kaorios/settings/AdvancedPolicyService;

.field private static volatile sLastRegistrationError:Ljava/lang/String;

.field private static volatile sLastTimeToken:Ljava/lang/String;

.field private static volatile sObserver:Landroid/database/ContentObserver;

.field private static volatile sObserverRegistered:Z

.field private static final sRefreshLock:Ljava/lang/Object;

.field private static volatile sRegistrationRetryCount:I

.field private static volatile sRegistrationRetryScheduled:Z

.field private static volatile sRetryScheduled:Z

.field private static volatile sServiceRegistered:Z

.field private static final sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/atomic/AtomicReference<",
            "Landroid/security/kaorios/settings/AdvancedPolicySnapshot;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sSnapshotLoaded:Z

.field private static volatile sWatcherHandler:Landroid/os/Handler;

.field private static volatile sWatcherThread:Landroid/os/HandlerThread;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicyService;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/security/kaorios/settings/AdvancedPolicyService;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInstance:Landroid/security/kaorios/settings/AdvancedPolicyService;

    .line 7
    .line 8
    new-instance v0, Ljava/util/concurrent/atomic/AtomicReference;

    .line 9
    .line 10
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->EMPTY:Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 11
    .line 12
    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicReference;-><init>(Ljava/lang/Object;)V

    .line 13
    .line 14
    .line 15
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 16
    .line 17
    new-instance v0, Ljava/lang/Object;

    .line 18
    .line 19
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 20
    .line 21
    .line 22
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 23
    .line 24
    const/4 v0, 0x0

    .line 25
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastTimeToken:Ljava/lang/String;

    .line 26
    .line 27
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 28
    .line 29
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 30
    .line 31
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserver:Landroid/database/ContentObserver;

    .line 32
    .line 33
    sget-object v1, Lcom/kousei/framework/c;->a:Lcom/kousei/framework/c;

    .line 34
    .line 35
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 36
    .line 37
    const/4 v1, 0x0

    .line 38
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 39
    .line 40
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 41
    .line 42
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 43
    .line 44
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRetryScheduled:Z

    .line 45
    .line 46
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 47
    .line 48
    sput v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 49
    .line 50
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastRegistrationError:Ljava/lang/String;

    .line 51
    .line 52
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 53
    .line 54
    sput v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 55
    .line 56
    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Landroid/security/kaorios/settings/IAdvancedPolicyService$Stub;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic a()Lcom/kousei/framework/c;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 2
    .line 3
    return-object v0
.end method

.method public static bridge synthetic b()I
    .locals 1

    .line 1
    sget v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 2
    .line 3
    return v0
.end method

.method public static bridge synthetic c()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 2
    .line 3
    return v0
.end method

.method public static bridge synthetic d()Ljava/lang/Object;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 2
    .line 3
    return-object v0
.end method

.method public static bridge synthetic e()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 2
    .line 3
    return v0
.end method

.method private static effectiveManagerPackage(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    const-wide v0, -0xd9a507f661e1L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_0

    .line 23
    .line 24
    return-object p0

    .line 25
    :cond_0
    const-wide v0, -0xd99607f661e1L

    .line 26
    .line 27
    .line 28
    .line 29
    .line 30
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object p0

    .line 34
    return-object p0
.end method

.method private static ensureWatcherThreadLocked()V
    .locals 3

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    :try_start_0
    new-instance v0, Landroid/os/HandlerThread;

    .line 6
    .line 7
    const-wide v1, -0xd98b07f661e1L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 20
    .line 21
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 24
    .line 25
    .line 26
    new-instance v0, Landroid/os/Handler;

    .line 27
    .line 28
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 29
    .line 30
    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 35
    .line 36
    .line 37
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 38
    .line 39
    :catchall_0
    :cond_0
    return-void
.end method

.method public static evaluateSettingDirect(ILjava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/f;
    .locals 0

    .line 1
    invoke-static {p0, p1, p2}, Landroid/security/kaorios/settings/AdvancedPolicyService;->evaluateSettingInternal(ILjava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/f;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static evaluateSettingInternal(ILjava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/f;
    .locals 7

    .line 1
    invoke-static {p1, p2}, Lcom/kousei/framework/h;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-eqz v0, :cond_4

    .line 7
    .line 8
    sget-object p0, Lcom/kousei/framework/h;->a:Ljava/lang/ThreadLocal;

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 11
    .line 12
    .line 13
    invoke-static {p1, p2}, Lcom/kousei/framework/h;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    const-string v2, ":"

    .line 18
    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    new-instance v0, Ljava/lang/StringBuilder;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    .line 28
    .line 29
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    invoke-virtual {p0, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 40
    .line 41
    .line 42
    :cond_0
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    check-cast v0, Ljava/lang/String;

    .line 47
    .line 48
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 49
    .line 50
    .line 51
    invoke-static {p1, p2}, Lcom/kousei/framework/h;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    if-eqz p0, :cond_2

    .line 56
    .line 57
    new-instance p0, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 60
    .line 61
    .line 62
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 63
    .line 64
    .line 65
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 66
    .line 67
    .line 68
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 69
    .line 70
    .line 71
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object p0

    .line 75
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 76
    .line 77
    .line 78
    move-result p0

    .line 79
    if-nez p0, :cond_1

    .line 80
    .line 81
    goto :goto_0

    .line 82
    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    .line 83
    .line 84
    const-string v0, "kaorios-advanced-v1:"

    .line 85
    .line 86
    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 90
    .line 91
    .line 92
    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 93
    .line 94
    .line 95
    const/16 p1, 0x17

    .line 96
    .line 97
    invoke-virtual {p2, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 98
    .line 99
    .line 100
    move-result-object p1

    .line 101
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 102
    .line 103
    .line 104
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v1

    .line 108
    :cond_2
    :goto_0
    if-eqz v1, :cond_3

    .line 109
    .line 110
    new-instance p0, Lcom/kousei/framework/f;

    .line 111
    .line 112
    sget-object p1, Lcom/kousei/framework/e;->b:Lcom/kousei/framework/e;

    .line 113
    .line 114
    invoke-direct {p0, p1, v1}, Lcom/kousei/framework/f;-><init>(Lcom/kousei/framework/e;Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    return-object p0

    .line 118
    :cond_3
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 119
    .line 120
    return-object p0

    .line 121
    :cond_4
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 122
    .line 123
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    check-cast v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 128
    .line 129
    iget-boolean v2, v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->enabled:Z

    .line 130
    .line 131
    if-nez v2, :cond_5

    .line 132
    .line 133
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 134
    .line 135
    return-object p0

    .line 136
    :cond_5
    if-lez p0, :cond_12

    .line 137
    .line 138
    const v2, 0x186a0

    .line 139
    .line 140
    .line 141
    rem-int v2, p0, v2

    .line 142
    .line 143
    const/16 v3, 0x2710

    .line 144
    .line 145
    if-ge v2, v3, :cond_6

    .line 146
    .line 147
    goto/16 :goto_5

    .line 148
    .line 149
    :cond_6
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->packagesForUid(I)[Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v2

    .line 153
    if-eqz v2, :cond_11

    .line 154
    .line 155
    array-length v3, v2

    .line 156
    if-nez v3, :cond_7

    .line 157
    .line 158
    goto/16 :goto_4

    .line 159
    .line 160
    :cond_7
    iget-object v3, v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->hmaPolicy:Lcom/kousei/framework/v;

    .line 161
    .line 162
    if-eqz v3, :cond_8

    .line 163
    .line 164
    iget-object v3, v3, Lcom/kousei/framework/v;->g:Ljava/lang/String;

    .line 165
    .line 166
    goto :goto_1

    .line 167
    :cond_8
    move-object v3, v1

    .line 168
    :goto_1
    invoke-static {v3}, Landroid/security/kaorios/settings/AdvancedPolicyService;->effectiveManagerPackage(Ljava/lang/String;)Ljava/lang/String;

    .line 169
    .line 170
    .line 171
    move-result-object v3

    .line 172
    array-length v4, v2

    .line 173
    const/4 v5, 0x0

    .line 174
    :goto_2
    if-ge v5, v4, :cond_a

    .line 175
    .line 176
    aget-object v6, v2, v5

    .line 177
    .line 178
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 179
    .line 180
    .line 181
    move-result v6

    .line 182
    if-eqz v6, :cond_9

    .line 183
    .line 184
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 185
    .line 186
    return-object p0

    .line 187
    :cond_9
    add-int/lit8 v5, v5, 0x1

    .line 188
    .line 189
    goto :goto_2

    .line 190
    :cond_a
    array-length v2, v2

    .line 191
    const/4 v3, 0x1

    .line 192
    if-eq v2, v3, :cond_b

    .line 193
    .line 194
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 195
    .line 196
    return-object p0

    .line 197
    :cond_b
    iget-object v0, v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->hmaPolicy:Lcom/kousei/framework/v;

    .line 198
    .line 199
    sget-object v2, Lcom/kousei/framework/a0;->c:Ljava/lang/ThreadLocal;

    .line 200
    .line 201
    if-eqz v0, :cond_e

    .line 202
    .line 203
    invoke-virtual {v0}, Lcom/kousei/framework/v;->a()Z

    .line 204
    .line 205
    .line 206
    move-result v3

    .line 207
    if-nez v3, :cond_c

    .line 208
    .line 209
    goto :goto_3

    .line 210
    :cond_c
    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 211
    .line 212
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 213
    .line 214
    .line 215
    move-result-object v4

    .line 216
    invoke-virtual {v3, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 217
    .line 218
    .line 219
    move-result v4

    .line 220
    if-eqz v4, :cond_d

    .line 221
    .line 222
    goto :goto_3

    .line 223
    :cond_d
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 224
    .line 225
    .line 226
    move-result-wide v4

    .line 227
    invoke-virtual {v2, v3}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 228
    .line 229
    .line 230
    :try_start_0
    sget-object v1, Lcom/kousei/framework/a0;->d:Lcom/kousei/framework/a0;

    .line 231
    .line 232
    iget-object v1, v1, Lcom/kousei/framework/a0;->a:Lcom/kousei/framework/z;

    .line 233
    .line 234
    invoke-static {p0, v0, v1, p1, p2}, Lcom/kousei/framework/y;->d(ILcom/kousei/framework/v;Lcom/kousei/framework/w;Ljava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/x;

    .line 235
    .line 236
    .line 237
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 238
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 239
    .line 240
    .line 241
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 242
    .line 243
    .line 244
    goto :goto_3

    .line 245
    :catchall_0
    move-exception p0

    .line 246
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 247
    .line 248
    .line 249
    invoke-static {v4, v5}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 250
    .line 251
    .line 252
    throw p0

    .line 253
    :cond_e
    :goto_3
    if-eqz v1, :cond_10

    .line 254
    .line 255
    iget-object p0, v1, Lcom/kousei/framework/x;->a:Ljava/lang/String;

    .line 256
    .line 257
    if-nez p0, :cond_f

    .line 258
    .line 259
    sget-object p0, Lcom/kousei/framework/f;->d:Lcom/kousei/framework/f;

    .line 260
    .line 261
    return-object p0

    .line 262
    :cond_f
    new-instance p1, Lcom/kousei/framework/f;

    .line 263
    .line 264
    sget-object p2, Lcom/kousei/framework/e;->b:Lcom/kousei/framework/e;

    .line 265
    .line 266
    invoke-direct {p1, p2, p0}, Lcom/kousei/framework/f;-><init>(Lcom/kousei/framework/e;Ljava/lang/String;)V

    .line 267
    .line 268
    .line 269
    return-object p1

    .line 270
    :cond_10
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 271
    .line 272
    return-object p0

    .line 273
    :cond_11
    :goto_4
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 274
    .line 275
    return-object p0

    .line 276
    :cond_12
    :goto_5
    sget-object p0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 277
    .line 278
    return-object p0
.end method

.method public static bridge synthetic f()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 2
    .line 3
    return v0
.end method

.method public static filterSettingsCall(Ljava/lang/String;Ljava/lang/String;)Landroid/os/Bundle;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_8

    .line 3
    .line 4
    if-eqz p1, :cond_8

    .line 5
    .line 6
    const-wide v1, -0xd96607f661e1L

    .line 7
    .line 8
    .line 9
    .line 10
    .line 11
    :try_start_0
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 12
    .line 13
    .line 14
    move-result-object v1

    .line 15
    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-nez v1, :cond_0

    .line 20
    .line 21
    goto/16 :goto_1

    .line 22
    .line 23
    :cond_0
    const-wide v1, -0xd96d07f661e1L

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v1

    .line 32
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_1

    .line 37
    .line 38
    const-wide v1, -0xd95607f661e1L

    .line 39
    .line 40
    .line 41
    .line 42
    .line 43
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p0

    .line 47
    goto :goto_0

    .line 48
    :cond_1
    const-wide v1, -0xd95f07f661e1L

    .line 49
    .line 50
    .line 51
    .line 52
    .line 53
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v1

    .line 57
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v1

    .line 61
    if-eqz v1, :cond_2

    .line 62
    .line 63
    const-wide v1, -0xd94807f661e1L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    goto :goto_0

    .line 73
    :cond_2
    const-wide v1, -0xd8b107f661e1L

    .line 74
    .line 75
    .line 76
    .line 77
    .line 78
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v1

    .line 82
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 83
    .line 84
    .line 85
    move-result p0

    .line 86
    if-eqz p0, :cond_8

    .line 87
    .line 88
    const-wide v1, -0xd8ba07f661e1L

    .line 89
    .line 90
    .line 91
    .line 92
    .line 93
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 94
    .line 95
    .line 96
    move-result-object p0

    .line 97
    :goto_0
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 98
    .line 99
    .line 100
    move-result v1

    .line 101
    if-lez v1, :cond_3

    .line 102
    .line 103
    const v2, 0x186a0

    .line 104
    .line 105
    .line 106
    rem-int v2, v1, v2

    .line 107
    .line 108
    const/16 v3, 0x2710

    .line 109
    .line 110
    if-ge v2, v3, :cond_4

    .line 111
    .line 112
    :cond_3
    invoke-static {p0, p1}, Lcom/kousei/framework/h;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 113
    .line 114
    .line 115
    move-result v2

    .line 116
    if-nez v2, :cond_4

    .line 117
    .line 118
    return-object v0

    .line 119
    :cond_4
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyClient;->getService()Landroid/security/kaorios/settings/IAdvancedPolicyService;

    .line 120
    .line 121
    .line 122
    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 123
    if-nez v2, :cond_5

    .line 124
    .line 125
    return-object v0

    .line 126
    :cond_5
    :try_start_1
    invoke-interface {v2, v1, p0, p1}, Landroid/security/kaorios/settings/IAdvancedPolicyService;->evaluateSetting(ILjava/lang/String;Ljava/lang/String;)Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 127
    .line 128
    .line 129
    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 130
    if-eqz p0, :cond_8

    .line 131
    .line 132
    :try_start_2
    iget p1, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->type:I

    .line 133
    .line 134
    if-nez p1, :cond_6

    .line 135
    .line 136
    goto :goto_1

    .line 137
    :cond_6
    const/4 v1, 0x2

    .line 138
    if-ne p1, v1, :cond_7

    .line 139
    .line 140
    new-instance p0, Landroid/os/Bundle;

    .line 141
    .line 142
    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    .line 143
    .line 144
    .line 145
    const-wide v1, -0xd8a307f661e1L

    .line 146
    .line 147
    .line 148
    .line 149
    .line 150
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    invoke-virtual {p0, p1, v0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    return-object p0

    .line 158
    :cond_7
    const/4 v1, 0x1

    .line 159
    if-ne p1, v1, :cond_8

    .line 160
    .line 161
    new-instance p1, Landroid/os/Bundle;

    .line 162
    .line 163
    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 164
    .line 165
    .line 166
    const-wide v1, -0xd8a907f661e1L

    .line 167
    .line 168
    .line 169
    .line 170
    .line 171
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object v1

    .line 175
    iget-object p0, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->value:Ljava/lang/String;

    .line 176
    .line 177
    invoke-virtual {p1, v1, p0}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 178
    .line 179
    .line 180
    return-object p1

    .line 181
    :catchall_0
    :cond_8
    :goto_1
    return-object v0
.end method

.method public static bridge synthetic g(I)V
    .locals 0

    .line 1
    sput p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 2
    .line 3
    return-void
.end method

.method public static getInitState()Lcom/kousei/framework/c;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 2
    .line 3
    return-object v0
.end method

.method public static getInitialRefreshRetryCount()I
    .locals 1

    .line 1
    sget v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 2
    .line 3
    return v0
.end method

.method public static getInstance()Landroid/security/kaorios/settings/AdvancedPolicyService;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInstance:Landroid/security/kaorios/settings/AdvancedPolicyService;

    .line 2
    .line 3
    return-object v0
.end method

.method public static getLastRegistrationError()Ljava/lang/String;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastRegistrationError:Ljava/lang/String;

    .line 2
    .line 3
    return-object v0
.end method

.method public static getRegistrationRetryCount()I
    .locals 1

    .line 1
    sget v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 2
    .line 3
    return v0
.end method

.method public static getSnapshot()Landroid/security/kaorios/settings/AdvancedPolicySnapshot;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 8
    .line 9
    return-object v0
.end method

.method public static bridge synthetic h()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic i()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 3
    .line 4
    return-void
.end method

.method public static initSystemServer(Landroid/content/ContentResolver;)V
    .locals 8

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 2
    .line 3
    sget-object v1, Lcom/kousei/framework/c;->e:Lcom/kousei/framework/c;

    .line 4
    .line 5
    if-ne v0, v1, :cond_0

    .line 6
    .line 7
    goto/16 :goto_2

    .line 8
    .line 9
    :cond_0
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 10
    .line 11
    monitor-enter v0

    .line 12
    :try_start_0
    sget-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 13
    .line 14
    if-ne v2, v1, :cond_1

    .line 15
    .line 16
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 17
    return-void

    .line 18
    :catchall_0
    move-exception p0

    .line 19
    goto/16 :goto_3

    .line 20
    .line 21
    :cond_1
    :try_start_1
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->ensureWatcherThreadLocked()V

    .line 22
    .line 23
    .line 24
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 25
    .line 26
    const/4 v2, 0x0

    .line 27
    const/4 v3, 0x1

    .line 28
    const/4 v4, 0x0

    .line 29
    if-nez v1, :cond_4

    .line 30
    .line 31
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 32
    .line 33
    sget-object v5, Lcom/kousei/framework/c;->b:Lcom/kousei/framework/c;

    .line 34
    .line 35
    if-eq v1, v5, :cond_4

    .line 36
    .line 37
    const-wide v6, -0xd9fe07f661e1L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    invoke-static {v6, v7}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    sget-object v6, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInstance:Landroid/security/kaorios/settings/AdvancedPolicyService;

    .line 47
    .line 48
    invoke-virtual {v6}, Landroid/security/kaorios/settings/IAdvancedPolicyService$Stub;->asBinder()Landroid/os/IBinder;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    invoke-static {v1, v6}, Landroid/security/kaorios/settings/ServiceManagerBridge;->addService(Ljava/lang/String;Landroid/os/IBinder;)Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-nez v1, :cond_3

    .line 57
    .line 58
    sget v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 59
    .line 60
    add-int/2addr v1, v3

    .line 61
    sput v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 62
    .line 63
    const-wide v6, -0xd9d607f661e1L

    .line 64
    .line 65
    .line 66
    .line 67
    .line 68
    invoke-static {v6, v7}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastRegistrationError:Ljava/lang/String;

    .line 73
    .line 74
    sget v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 75
    .line 76
    const/4 v6, 0x5

    .line 77
    if-ge v1, v6, :cond_2

    .line 78
    .line 79
    sget-object v1, Lcom/kousei/framework/c;->a:Lcom/kousei/framework/c;

    .line 80
    .line 81
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 82
    .line 83
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->scheduleRegistrationRetry(Landroid/content/ContentResolver;)V

    .line 84
    .line 85
    .line 86
    goto :goto_0

    .line 87
    :cond_2
    sput-object v5, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 88
    .line 89
    goto :goto_0

    .line 90
    :cond_3
    sput-boolean v3, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 91
    .line 92
    sput v4, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 93
    .line 94
    sput-boolean v4, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 95
    .line 96
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastRegistrationError:Ljava/lang/String;

    .line 97
    .line 98
    sget-object v1, Lcom/kousei/framework/c;->c:Lcom/kousei/framework/c;

    .line 99
    .line 100
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 101
    .line 102
    :cond_4
    :goto_0
    if-nez p0, :cond_5

    .line 103
    .line 104
    invoke-static {}, Lcom/kousei/framework/KaoriosFramework;->obtainContentResolver()Landroid/content/ContentResolver;

    .line 105
    .line 106
    .line 107
    move-result-object p0

    .line 108
    :cond_5
    if-eqz p0, :cond_9

    .line 109
    .line 110
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 111
    .line 112
    if-nez v1, :cond_6

    .line 113
    .line 114
    :try_start_2
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->ensureWatcherThreadLocked()V

    .line 115
    .line 116
    .line 117
    new-instance v1, Lcom/kousei/framework/b;

    .line 118
    .line 119
    sget-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 120
    .line 121
    invoke-direct {v1, v2, p0}, Lcom/kousei/framework/b;-><init>(Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 122
    .line 123
    .line 124
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserver:Landroid/database/ContentObserver;

    .line 125
    .line 126
    const-wide v1, -0xd91207f661e1L

    .line 127
    .line 128
    .line 129
    .line 130
    .line 131
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 132
    .line 133
    .line 134
    move-result-object v1

    .line 135
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    if-eqz v1, :cond_6

    .line 140
    .line 141
    sget-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserver:Landroid/database/ContentObserver;

    .line 142
    .line 143
    invoke-virtual {p0, v1, v4, v2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 144
    .line 145
    .line 146
    sput-boolean v3, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 147
    .line 148
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 149
    .line 150
    if-eqz v1, :cond_6

    .line 151
    .line 152
    sget-object v1, Lcom/kousei/framework/c;->d:Lcom/kousei/framework/c;

    .line 153
    .line 154
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 155
    .line 156
    :catchall_1
    :cond_6
    :try_start_3
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->refreshConfiguration(Landroid/content/ContentResolver;)Lcom/kousei/framework/d;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    sget-object v2, Lcom/kousei/framework/d;->a:Lcom/kousei/framework/d;

    .line 161
    .line 162
    if-ne v1, v2, :cond_7

    .line 163
    .line 164
    sput-boolean v3, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 165
    .line 166
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 167
    .line 168
    if-eqz v1, :cond_7

    .line 169
    .line 170
    sput v4, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 171
    .line 172
    sput-boolean v4, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 173
    .line 174
    :cond_7
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 175
    .line 176
    if-eqz v1, :cond_8

    .line 177
    .line 178
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 179
    .line 180
    if-nez v1, :cond_b

    .line 181
    .line 182
    :cond_8
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->scheduleInitialRefreshRetry(Landroid/content/ContentResolver;)V

    .line 183
    .line 184
    .line 185
    goto :goto_1

    .line 186
    :cond_9
    sget-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 187
    .line 188
    if-eqz p0, :cond_a

    .line 189
    .line 190
    sget-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 191
    .line 192
    if-nez p0, :cond_b

    .line 193
    .line 194
    :cond_a
    invoke-static {v2}, Landroid/security/kaorios/settings/AdvancedPolicyService;->scheduleInitialRefreshRetry(Landroid/content/ContentResolver;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 195
    .line 196
    .line 197
    :catchall_2
    :cond_b
    :goto_1
    :try_start_4
    sget-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 198
    .line 199
    if-eqz p0, :cond_c

    .line 200
    .line 201
    sget-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 202
    .line 203
    if-eqz p0, :cond_c

    .line 204
    .line 205
    sget-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 206
    .line 207
    if-eqz p0, :cond_c

    .line 208
    .line 209
    sget-object p0, Lcom/kousei/framework/c;->e:Lcom/kousei/framework/c;

    .line 210
    .line 211
    sput-object p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 212
    .line 213
    :cond_c
    monitor-exit v0

    .line 214
    :goto_2
    return-void

    .line 215
    :goto_3
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 216
    throw p0
.end method

.method public static isObserverRegistered()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 2
    .line 3
    return v0
.end method

.method public static isServiceRegistered()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 2
    .line 3
    return v0
.end method

.method public static isSnapshotLoaded()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 2
    .line 3
    return v0
.end method

.method public static isTrustedCaller(I)Z
    .locals 7

    .line 1
    const/16 v0, 0x3e8

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    if-eq p0, v0, :cond_4

    .line 5
    .line 6
    if-nez p0, :cond_0

    .line 7
    .line 8
    goto :goto_2

    .line 9
    :cond_0
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->packagesForUid(I)[Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    const/4 v0, 0x0

    .line 14
    if-eqz p0, :cond_3

    .line 15
    .line 16
    array-length v2, p0

    .line 17
    move v3, v0

    .line 18
    :goto_0
    if-ge v3, v2, :cond_3

    .line 19
    .line 20
    aget-object v4, p0, v3

    .line 21
    .line 22
    const-wide v5, -0xd90107f661e1L

    .line 23
    .line 24
    .line 25
    .line 26
    .line 27
    invoke-static {v5, v6}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v5

    .line 31
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    if-nez v5, :cond_2

    .line 36
    .line 37
    const-wide v5, -0xd97e07f661e1L

    .line 38
    .line 39
    .line 40
    .line 41
    .line 42
    invoke-static {v5, v6}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v4

    .line 50
    if-eqz v4, :cond_1

    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_2
    :goto_1
    return v1

    .line 57
    :cond_3
    return v0

    .line 58
    :cond_4
    :goto_2
    return v1
.end method

.method public static bridge synthetic j()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-boolean v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRetryScheduled:Z

    .line 3
    .line 4
    return-void
.end method

.method public static bridge synthetic k()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-static {v0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->scheduleInitialRefreshRetry(Landroid/content/ContentResolver;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private static packagesForUid(I)[Ljava/lang/String;
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->getPackageManager()Landroid/content/pm/IPackageManager;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    invoke-interface {v1, p0}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 12
    return-object p0

    .line 13
    :catchall_0
    :cond_0
    return-object v0
.end method

.method private static parseLegacyHideCallers(Ljava/lang/String;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1
    if-eqz p0, :cond_5

    .line 2
    .line 3
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_2

    .line 14
    :cond_0
    new-instance v0, Ljava/util/HashSet;

    .line 15
    .line 16
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 17
    .line 18
    .line 19
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    const-wide v2, -0xd8af07f661e1L

    .line 24
    .line 25
    .line 26
    .line 27
    .line 28
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    const/4 v2, 0x0

    .line 37
    if-nez v1, :cond_2

    .line 38
    .line 39
    const-wide v3, -0xd89107f661e1L

    .line 40
    .line 41
    .line 42
    .line 43
    .line 44
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v1

    .line 48
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 49
    .line 50
    .line 51
    move-result-object p0

    .line 52
    array-length v1, p0

    .line 53
    :goto_0
    if-ge v2, v1, :cond_4

    .line 54
    .line 55
    aget-object v3, p0, v2

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    .line 62
    .line 63
    .line 64
    move-result v4

    .line 65
    if-nez v4, :cond_1

    .line 66
    .line 67
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 72
    .line 73
    .line 74
    :cond_1
    add-int/lit8 v2, v2, 0x1

    .line 75
    .line 76
    goto :goto_0

    .line 77
    :cond_2
    new-instance v1, Lorg/json/JSONObject;

    .line 78
    .line 79
    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 80
    .line 81
    .line 82
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 83
    .line 84
    .line 85
    move-result-object p0

    .line 86
    :cond_3
    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 87
    .line 88
    .line 89
    move-result v3

    .line 90
    if-eqz v3, :cond_4

    .line 91
    .line 92
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v3

    .line 96
    check-cast v3, Ljava/lang/String;

    .line 97
    .line 98
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 99
    .line 100
    .line 101
    move-result-object v4

    .line 102
    if-eqz v4, :cond_3

    .line 103
    .line 104
    const-wide v5, -0xd89307f661e1L

    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    invoke-static {v5, v6}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    invoke-virtual {v4, v5, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 114
    .line 115
    .line 116
    move-result v4

    .line 117
    if-eqz v4, :cond_3

    .line 118
    .line 119
    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 120
    .line 121
    .line 122
    goto :goto_1

    .line 123
    :cond_4
    return-object v0

    .line 124
    :cond_5
    :goto_2
    sget-object p0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 125
    .line 126
    return-object p0
.end method

.method private static readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    if-nez p1, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    :try_start_0
    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    return-object p0

    .line 11
    :catchall_0
    move-exception p0

    .line 12
    new-instance p1, Lcom/kousei/framework/g;

    .line 13
    .line 14
    invoke-direct {p1, p0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    .line 15
    .line 16
    .line 17
    throw p1

    .line 18
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 19
    return-object p0
.end method

.method public static refreshConfiguration(Landroid/content/ContentResolver;)Lcom/kousei/framework/d;
    .locals 9

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    sget-object p0, Lcom/kousei/framework/d;->d:Lcom/kousei/framework/d;

    .line 4
    .line 5
    return-object p0

    .line 6
    :cond_0
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 7
    .line 8
    monitor-enter v1

    .line 9
    const-wide v2, -0xd89b07f661e1L

    .line 10
    .line 11
    .line 12
    .line 13
    .line 14
    :try_start_0
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    invoke-static {p0, v0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    if-nez v0, :cond_1

    .line 23
    .line 24
    sget-object p0, Lcom/kousei/framework/d;->d:Lcom/kousei/framework/d;
    :try_end_0
    .catch Lcom/kousei/framework/g; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 25
    .line 26
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 27
    return-object p0

    .line 28
    :catchall_0
    move-exception v0

    .line 29
    move-object p0, v0

    .line 30
    goto/16 :goto_1

    .line 31
    .line 32
    :cond_1
    const-wide v2, -0xd88607f661e1L

    .line 33
    .line 34
    .line 35
    .line 36
    .line 37
    :try_start_2
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-static {p0, v2}, Landroid/security/kaorios/settings/AdvancedPolicyService;->readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v2

    .line 45
    invoke-static {v2}, Lcom/kousei/framework/KaoriosFramework;->isValidPackageName(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-nez v3, :cond_2

    .line 50
    .line 51
    const-wide v2, -0xd8fe07f661e1L

    .line 52
    .line 53
    .line 54
    .line 55
    .line 56
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v2

    .line 60
    :cond_2
    move-object v8, v2

    .line 61
    const-wide v2, -0xd8d307f661e1L

    .line 62
    .line 63
    .line 64
    .line 65
    .line 66
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v2

    .line 70
    invoke-static {p0, v2}, Landroid/security/kaorios/settings/AdvancedPolicyService;->readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    const-wide v3, -0xd8c407f661e1L

    .line 75
    .line 76
    .line 77
    .line 78
    .line 79
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v3

    .line 83
    invoke-static {p0, v3}, Landroid/security/kaorios/settings/AdvancedPolicyService;->readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v3

    .line 87
    const-wide v4, -0xd83b07f661e1L

    .line 88
    .line 89
    .line 90
    .line 91
    .line 92
    invoke-static {v4, v5}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object v4

    .line 96
    invoke-static {p0, v4}, Landroid/security/kaorios/settings/AdvancedPolicyService;->readGlobalFresh(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v7

    .line 100
    if-eqz v7, :cond_4

    .line 101
    .line 102
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 103
    .line 104
    .line 105
    move-result v0

    .line 106
    if-nez v0, :cond_3

    .line 107
    .line 108
    goto :goto_0

    .line 109
    :cond_3
    invoke-static {v2, v8}, Lcom/kousei/framework/y;->b(Ljava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/v;

    .line 110
    .line 111
    .line 112
    move-result-object v5

    .line 113
    invoke-static {v3}, Landroid/security/kaorios/settings/AdvancedPolicyService;->parseLegacyHideCallers(Ljava/lang/String;)Ljava/util/Set;

    .line 114
    .line 115
    .line 116
    move-result-object v6

    .line 117
    sget-object p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 118
    .line 119
    new-instance v3, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 120
    .line 121
    const/4 v4, 0x1

    .line 122
    invoke-direct/range {v3 .. v8}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;-><init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    invoke-virtual {p0, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 126
    .line 127
    .line 128
    sput-object v7, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastTimeToken:Ljava/lang/String;

    .line 129
    .line 130
    const/4 p0, 0x1

    .line 131
    sput-boolean p0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 132
    .line 133
    sget-object p0, Lcom/kousei/framework/d;->a:Lcom/kousei/framework/d;
    :try_end_2
    .catch Lcom/kousei/framework/g; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 134
    .line 135
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 136
    return-object p0

    .line 137
    :cond_4
    :goto_0
    :try_start_4
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->scheduleTornRetry(Landroid/content/ContentResolver;)V

    .line 138
    .line 139
    .line 140
    sget-object p0, Lcom/kousei/framework/d;->b:Lcom/kousei/framework/d;
    :try_end_4
    .catch Lcom/kousei/framework/g; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 141
    .line 142
    :try_start_5
    monitor-exit v1

    .line 143
    return-object p0

    .line 144
    :catchall_1
    sget-object p0, Lcom/kousei/framework/d;->c:Lcom/kousei/framework/d;

    .line 145
    .line 146
    monitor-exit v1

    .line 147
    return-object p0

    .line 148
    :catch_0
    sget-object p0, Lcom/kousei/framework/d;->d:Lcom/kousei/framework/d;

    .line 149
    .line 150
    monitor-exit v1

    .line 151
    return-object p0

    .line 152
    :goto_1
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 153
    throw p0
.end method

.method public static resetForTest()V
    .locals 4

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Lcom/kousei/framework/c;->a:Lcom/kousei/framework/c;

    .line 5
    .line 6
    sput-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitState:Lcom/kousei/framework/c;

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sServiceRegistered:Z

    .line 10
    .line 11
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserverRegistered:Z

    .line 12
    .line 13
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 14
    .line 15
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRetryScheduled:Z

    .line 16
    .line 17
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 18
    .line 19
    sput v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 20
    .line 21
    const/4 v2, 0x0

    .line 22
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastRegistrationError:Ljava/lang/String;

    .line 23
    .line 24
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 25
    .line 26
    sput v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 27
    .line 28
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 29
    .line 30
    sget-object v3, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->EMPTY:Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 31
    .line 32
    invoke-virtual {v1, v3}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 33
    .line 34
    .line 35
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sLastTimeToken:Ljava/lang/String;

    .line 36
    .line 37
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 38
    .line 39
    if-eqz v1, :cond_0

    .line 40
    .line 41
    :try_start_1
    sget-object v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 42
    .line 43
    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 44
    .line 45
    .line 46
    :catchall_0
    :cond_0
    :try_start_2
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherThread:Landroid/os/HandlerThread;

    .line 47
    .line 48
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 49
    .line 50
    sput-object v2, Landroid/security/kaorios/settings/AdvancedPolicyService;->sObserver:Landroid/database/ContentObserver;

    .line 51
    .line 52
    monitor-exit v0

    .line 53
    return-void

    .line 54
    :catchall_1
    move-exception v1

    .line 55
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 56
    throw v1
.end method

.method private static scheduleInitialRefreshRetry(Landroid/content/ContentResolver;)V
    .locals 5

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    sget v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryCount:I

    .line 10
    .line 11
    const/4 v2, 0x5

    .line 12
    if-ge v1, v2, :cond_0

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sInitialRefreshRetryScheduled:Z

    .line 16
    .line 17
    new-instance v2, Lcom/kousei/framework/a;

    .line 18
    .line 19
    invoke-direct {v2, p0, v1}, Lcom/kousei/framework/a;-><init>(Ljava/lang/Object;I)V

    .line 20
    .line 21
    .line 22
    const-wide/16 v3, 0x3e8

    .line 23
    .line 24
    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 25
    .line 26
    .line 27
    :cond_0
    return-void
.end method

.method private static scheduleRegistrationRetry(Landroid/content/ContentResolver;)V
    .locals 4

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 6
    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    sget v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryCount:I

    .line 10
    .line 11
    const/4 v2, 0x5

    .line 12
    if-ge v1, v2, :cond_0

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRegistrationRetryScheduled:Z

    .line 16
    .line 17
    new-instance v1, Lcom/kousei/framework/a;

    .line 18
    .line 19
    const/4 v2, 0x0

    .line 20
    invoke-direct {v1, p0, v2}, Lcom/kousei/framework/a;-><init>(Ljava/lang/Object;I)V

    .line 21
    .line 22
    .line 23
    const-wide/16 v2, 0x3e8

    .line 24
    .line 25
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 26
    .line 27
    .line 28
    :cond_0
    return-void
.end method

.method private static scheduleTornRetry(Landroid/content/ContentResolver;)V
    .locals 4

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_1

    .line 4
    :cond_0
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 5
    .line 6
    if-nez v0, :cond_1

    .line 7
    .line 8
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRefreshLock:Ljava/lang/Object;

    .line 9
    .line 10
    monitor-enter v0

    .line 11
    :try_start_0
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->ensureWatcherThreadLocked()V

    .line 12
    .line 13
    .line 14
    monitor-exit v0

    .line 15
    goto :goto_0

    .line 16
    :catchall_0
    move-exception p0

    .line 17
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 18
    throw p0

    .line 19
    :cond_1
    :goto_0
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sWatcherHandler:Landroid/os/Handler;

    .line 20
    .line 21
    if-eqz v0, :cond_2

    .line 22
    .line 23
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRetryScheduled:Z

    .line 24
    .line 25
    if-nez v1, :cond_2

    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    sput-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sRetryScheduled:Z

    .line 29
    .line 30
    new-instance v1, Lcom/kousei/framework/a;

    .line 31
    .line 32
    const/4 v2, 0x2

    .line 33
    invoke-direct {v1, p0, v2}, Lcom/kousei/framework/a;-><init>(Ljava/lang/Object;I)V

    .line 34
    .line 35
    .line 36
    const-wide/16 v2, 0x12c

    .line 37
    .line 38
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 39
    .line 40
    .line 41
    :cond_2
    :goto_1
    return-void
.end method

.method public static setSnapshot(Landroid/security/kaorios/settings/AdvancedPolicySnapshot;)V
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshot:Ljava/util/concurrent/atomic/AtomicReference;

    .line 2
    .line 3
    if-eqz p0, :cond_0

    .line 4
    .line 5
    goto :goto_0

    .line 6
    :cond_0
    sget-object p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->EMPTY:Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 7
    .line 8
    :goto_0
    invoke-virtual {v0, p0}, Ljava/util/concurrent/atomic/AtomicReference;->set(Ljava/lang/Object;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method


# virtual methods
.method public evaluateSetting(ILjava/lang/String;Ljava/lang/String;)Landroid/security/kaorios/settings/SettingDecisionParcel;
    .locals 0

    .line 1
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->isTrustedCaller(I)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-nez p0, :cond_0

    .line 10
    .line 11
    sget-object p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->STOCK:Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 12
    .line 13
    return-object p0

    .line 14
    :cond_0
    invoke-static {p1, p2, p3}, Landroid/security/kaorios/settings/AdvancedPolicyService;->evaluateSettingInternal(ILjava/lang/String;Ljava/lang/String;)Lcom/kousei/framework/f;

    .line 15
    .line 16
    .line 17
    move-result-object p0

    .line 18
    iget-object p1, p0, Lcom/kousei/framework/f;->a:Lcom/kousei/framework/e;

    .line 19
    .line 20
    sget-object p2, Lcom/kousei/framework/e;->b:Lcom/kousei/framework/e;

    .line 21
    .line 22
    if-ne p1, p2, :cond_1

    .line 23
    .line 24
    iget-object p0, p0, Lcom/kousei/framework/f;->b:Ljava/lang/String;

    .line 25
    .line 26
    invoke-static {p0}, Landroid/security/kaorios/settings/SettingDecisionParcel;->valueOf(Ljava/lang/String;)Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 27
    .line 28
    .line 29
    move-result-object p0

    .line 30
    return-object p0

    .line 31
    :cond_1
    sget-object p0, Lcom/kousei/framework/e;->c:Lcom/kousei/framework/e;

    .line 32
    .line 33
    if-ne p1, p0, :cond_2

    .line 34
    .line 35
    sget-object p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->REMOVE:Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 36
    .line 37
    return-object p0

    .line 38
    :cond_2
    sget-object p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->STOCK:Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 39
    .line 40
    return-object p0
.end method

.method public getRuntimeStatus()Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
    .locals 3

    .line 1
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->getSnapshot()Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    const/16 v1, 0x3e8

    .line 10
    .line 11
    if-eq v0, v1, :cond_1

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    invoke-static {v0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->packagesForUid(I)[Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    array-length v1, v0

    .line 22
    const/4 v2, 0x1

    .line 23
    if-ne v1, v2, :cond_0

    .line 24
    .line 25
    iget-object v1, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->managerPackage:Ljava/lang/String;

    .line 26
    .line 27
    const/4 v2, 0x0

    .line 28
    aget-object v0, v0, v2

    .line 29
    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    if-nez v0, :cond_1

    .line 35
    .line 36
    :cond_0
    const/4 p0, 0x0

    .line 37
    return-object p0

    .line 38
    :cond_1
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    .line 39
    .line 40
    sget-boolean v1, Landroid/security/kaorios/settings/AdvancedPolicyService;->sSnapshotLoaded:Z

    .line 41
    .line 42
    iget-boolean v2, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->enabled:Z

    .line 43
    .line 44
    iget-object p0, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->generationToken:Ljava/lang/String;

    .line 45
    .line 46
    invoke-direct {v0, v1, v2, p0}, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;-><init>(ZZLjava/lang/String;)V

    .line 47
    .line 48
    .line 49
    return-object v0
.end method
