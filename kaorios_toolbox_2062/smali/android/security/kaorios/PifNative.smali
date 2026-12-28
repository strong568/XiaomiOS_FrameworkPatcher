.class public final Landroid/security/kaorios/PifNative;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field private static final LIBRARY:Ljava/lang/String; = "kaoripif_diagnostic"

.field private static loaded:Z

.field private static status:Landroid/security/kaorios/PifNativeStatus;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Landroid/security/kaorios/PifNativeStatus;

    .line 2
    .line 3
    sget-object v1, Landroid/security/kaorios/PifNativeStatus$State;->DISABLED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 4
    .line 5
    const-string v2, "not initialized"

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    sput-object v0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 11
    .line 12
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

.method private static fromNative([Ljava/lang/String;Landroid/security/kaorios/PifNativeStatus$State;)Landroid/security/kaorios/PifNativeStatus;
    .locals 9

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    array-length v0, p0

    .line 4
    const/4 v1, 0x2

    .line 5
    if-ge v0, v1, :cond_1

    .line 6
    .line 7
    :cond_0
    move-object v4, p1

    .line 8
    goto :goto_2

    .line 9
    :cond_1
    array-length v0, p0

    .line 10
    const-string v2, ""

    .line 11
    .line 12
    if-le v0, v1, :cond_2

    .line 13
    .line 14
    aget-object v0, p0, v1

    .line 15
    .line 16
    move-object v6, v0

    .line 17
    goto :goto_0

    .line 18
    :cond_2
    move-object v6, v2

    .line 19
    :goto_0
    array-length v0, p0

    .line 20
    const/4 v1, 0x0

    .line 21
    const/4 v3, 0x3

    .line 22
    if-le v0, v3, :cond_3

    .line 23
    .line 24
    aget-object v0, p0, v3

    .line 25
    .line 26
    if-eqz v0, :cond_3

    .line 27
    .line 28
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-nez v0, :cond_3

    .line 33
    .line 34
    :try_start_0
    aget-object v0, p0, v3

    .line 35
    .line 36
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    .line 37
    .line 38
    .line 39
    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 40
    move v7, v0

    .line 41
    goto :goto_1

    .line 42
    :catch_0
    :cond_3
    move v7, v1

    .line 43
    :goto_1
    array-length v0, p0

    .line 44
    const/4 v3, 0x4

    .line 45
    if-le v0, v3, :cond_4

    .line 46
    .line 47
    aget-object v2, p0, v3

    .line 48
    .line 49
    :cond_4
    move-object v8, v2

    .line 50
    const/4 v0, 0x1

    .line 51
    :try_start_1
    new-instance v3, Landroid/security/kaorios/PifNativeStatus;

    .line 52
    .line 53
    aget-object v1, p0, v1

    .line 54
    .line 55
    invoke-static {v1}, Landroid/security/kaorios/PifNativeStatus$State;->valueOf(Ljava/lang/String;)Landroid/security/kaorios/PifNativeStatus$State;

    .line 56
    .line 57
    .line 58
    move-result-object v4

    .line 59
    aget-object v5, p0, v0

    .line 60
    .line 61
    invoke-direct/range {v3 .. v8}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    .line 62
    .line 63
    .line 64
    return-object v3

    .line 65
    :catch_1
    new-instance v3, Landroid/security/kaorios/PifNativeStatus;

    .line 66
    .line 67
    aget-object v5, p0, v0

    .line 68
    .line 69
    move-object v4, p1

    .line 70
    invoke-direct/range {v3 .. v8}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-object v3

    .line 74
    :goto_2
    new-instance p0, Landroid/security/kaorios/PifNativeStatus;

    .line 75
    .line 76
    const-string p1, "invalid native status"

    .line 77
    .line 78
    invoke-direct {p0, v4, p1}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    return-object p0
.end method

.method public static declared-synchronized getAbi()Ljava/lang/String;
    .locals 2

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->getAbi()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    monitor-exit v0

    .line 11
    return-object v1

    .line 12
    :catchall_0
    move-exception v1

    .line 13
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw v1
.end method

.method public static declared-synchronized getApiVersion()I
    .locals 2

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->getApiVersion()I

    .line 7
    .line 8
    .line 9
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    monitor-exit v0

    .line 11
    return v1

    .line 12
    :catchall_0
    move-exception v1

    .line 13
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw v1
.end method

.method public static declared-synchronized getModuleVersion()Ljava/lang/String;
    .locals 2

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->getModuleVersion()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    monitor-exit v0

    .line 11
    return-object v1

    .line 12
    :catchall_0
    move-exception v1

    .line 13
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw v1
.end method

.method public static declared-synchronized getStatus()Landroid/security/kaorios/PifNativeStatus;
    .locals 2

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 5
    .line 6
    monitor-exit v0

    .line 7
    return-object v1

    .line 8
    :catchall_0
    move-exception v1

    .line 9
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 10
    throw v1
.end method

.method public static declared-synchronized initialize()Landroid/security/kaorios/PifNativeStatus;
    .locals 6

    .line 1
    const-string v0, "native API version mismatch: expected 1, got "

    .line 2
    .line 3
    const-class v1, Landroid/security/kaorios/PifNative;

    .line 4
    .line 5
    monitor-enter v1

    .line 6
    :try_start_0
    sget-object v2, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 7
    .line 8
    invoke-virtual {v2}, Landroid/security/kaorios/PifNativeStatus;->isReady()Z

    .line 9
    .line 10
    .line 11
    move-result v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    sget-object v0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 15
    .line 16
    monitor-exit v1

    .line 17
    return-object v0

    .line 18
    :catchall_0
    move-exception v0

    .line 19
    goto/16 :goto_7

    .line 20
    .line 21
    :cond_0
    :try_start_1
    sget-boolean v2, Landroid/security/kaorios/PifNative;->loaded:Z

    .line 22
    .line 23
    const/4 v3, 0x1

    .line 24
    if-nez v2, :cond_1

    .line 25
    .line 26
    const-string v2, "kaoripif_diagnostic"

    .line 27
    .line 28
    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 29
    .line 30
    .line 31
    sput-boolean v3, Landroid/security/kaorios/PifNative;->loaded:Z

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catch_0
    move-exception v0

    .line 35
    goto :goto_1

    .line 36
    :catch_1
    move-exception v0

    .line 37
    goto :goto_2

    .line 38
    :catch_2
    move-exception v0

    .line 39
    goto :goto_3

    .line 40
    :catch_3
    move-exception v0

    .line 41
    goto :goto_4

    .line 42
    :cond_1
    :goto_0
    invoke-static {}, Landroid/security/kaorios/PifNative;->nativeApiVersion()I

    .line 43
    .line 44
    .line 45
    move-result v2

    .line 46
    if-eq v2, v3, :cond_2

    .line 47
    .line 48
    new-instance v3, Landroid/security/kaorios/PifNativeStatus;

    .line 49
    .line 50
    sget-object v4, Landroid/security/kaorios/PifNativeStatus$State;->VERSION_MISMATCH:Landroid/security/kaorios/PifNativeStatus$State;

    .line 51
    .line 52
    new-instance v5, Ljava/lang/StringBuilder;

    .line 53
    .line 54
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 58
    .line 59
    .line 60
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v0

    .line 64
    invoke-direct {v3, v4, v0}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    sput-object v3, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_1
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    .line 69
    monitor-exit v1

    .line 70
    return-object v3

    .line 71
    :cond_2
    :try_start_2
    invoke-static {}, Landroid/security/kaorios/PifNative;->nativeInitialize()[Ljava/lang/String;

    .line 72
    .line 73
    .line 74
    move-result-object v0

    .line 75
    sget-object v2, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 76
    .line 77
    invoke-static {v0, v2}, Landroid/security/kaorios/PifNative;->fromNative([Ljava/lang/String;Landroid/security/kaorios/PifNativeStatus$State;)Landroid/security/kaorios/PifNativeStatus;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    sput-object v0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_2
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 82
    .line 83
    goto :goto_6

    .line 84
    :goto_1
    :try_start_3
    new-instance v2, Landroid/security/kaorios/PifNativeStatus;

    .line 85
    .line 86
    sget-object v3, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 87
    .line 88
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    invoke-direct {v2, v3, v0}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    sput-object v2, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 96
    .line 97
    goto :goto_6

    .line 98
    :goto_2
    new-instance v2, Landroid/security/kaorios/PifNativeStatus;

    .line 99
    .line 100
    sget-object v3, Landroid/security/kaorios/PifNativeStatus$State;->LOAD_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 101
    .line 102
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 103
    .line 104
    .line 105
    move-result-object v0

    .line 106
    invoke-direct {v2, v3, v0}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    sput-object v2, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 110
    .line 111
    goto :goto_6

    .line 112
    :goto_3
    new-instance v2, Landroid/security/kaorios/PifNativeStatus;

    .line 113
    .line 114
    sget-object v3, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 115
    .line 116
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object v0

    .line 120
    invoke-direct {v2, v3, v0}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    sput-object v2, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 124
    .line 125
    goto :goto_6

    .line 126
    :goto_4
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 127
    .line 128
    .line 129
    move-result-object v0

    .line 130
    sget-boolean v2, Landroid/security/kaorios/PifNative;->loaded:Z

    .line 131
    .line 132
    if-eqz v2, :cond_3

    .line 133
    .line 134
    sget-object v2, Landroid/security/kaorios/PifNativeStatus$State;->DEPENDENCY_MISSING:Landroid/security/kaorios/PifNativeStatus$State;

    .line 135
    .line 136
    goto :goto_5

    .line 137
    :cond_3
    sget-object v2, Landroid/security/kaorios/PifNativeStatus$State;->MISSING_LIBRARY:Landroid/security/kaorios/PifNativeStatus$State;

    .line 138
    .line 139
    :goto_5
    if-eqz v0, :cond_5

    .line 140
    .line 141
    const-string v3, "unsupported"

    .line 142
    .line 143
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 144
    .line 145
    .line 146
    move-result v3

    .line 147
    if-nez v3, :cond_4

    .line 148
    .line 149
    const-string v3, "wrong architecture"

    .line 150
    .line 151
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 152
    .line 153
    .line 154
    move-result v3

    .line 155
    if-nez v3, :cond_4

    .line 156
    .line 157
    const-string v3, "ELF"

    .line 158
    .line 159
    invoke-virtual {v0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 160
    .line 161
    .line 162
    move-result v3

    .line 163
    if-eqz v3, :cond_5

    .line 164
    .line 165
    :cond_4
    sget-object v2, Landroid/security/kaorios/PifNativeStatus$State;->UNSUPPORTED_ABI:Landroid/security/kaorios/PifNativeStatus$State;

    .line 166
    .line 167
    :cond_5
    new-instance v3, Landroid/security/kaorios/PifNativeStatus;

    .line 168
    .line 169
    invoke-direct {v3, v2, v0}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;)V

    .line 170
    .line 171
    .line 172
    sput-object v3, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 173
    .line 174
    :goto_6
    sget-object v0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 175
    .line 176
    monitor-exit v1

    .line 177
    return-object v0

    .line 178
    :goto_7
    :try_start_4
    monitor-exit v1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 179
    throw v0
.end method

.method public static declared-synchronized isAvailable()Z
    .locals 2

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->isReady()Z

    .line 7
    .line 8
    .line 9
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    monitor-exit v0

    .line 11
    return v1

    .line 12
    :catchall_0
    move-exception v1

    .line 13
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    throw v1
.end method

.method private static native nativeApiVersion()I
.end method

.method private static native nativeInitialize()[Ljava/lang/String;
.end method

.method private static native nativeReadAndroidProperty(Ljava/lang/String;)Ljava/lang/String;
.end method

.method private static native nativeReplace([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;
.end method

.method private static native nativeResolve(Ljava/lang/String;)Ljava/lang/String;
.end method

.method public static declared-synchronized readAndroidProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->isReady()Z

    .line 7
    .line 8
    .line 9
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    const/4 v2, 0x0

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    :try_start_1
    invoke-static {p0}, Landroid/security/kaorios/PifNative;->nativeReadAndroidProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    monitor-exit v0

    .line 21
    return-object p0

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_1

    .line 24
    :catch_0
    monitor-exit v0

    .line 25
    return-object v2

    .line 26
    :cond_1
    :goto_0
    monitor-exit v0

    .line 27
    return-object v2

    .line 28
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 29
    throw p0
.end method

.method public static declared-synchronized replaceConfiguration([Ljava/lang/String;[Ljava/lang/String;)Landroid/security/kaorios/PifNativeStatus;
    .locals 8

    .line 1
    const-class v1, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v1

    .line 4
    if-eqz p0, :cond_3

    .line 5
    .line 6
    if-eqz p1, :cond_3

    .line 7
    .line 8
    :try_start_0
    array-length v0, p0

    .line 9
    array-length v2, p1

    .line 10
    if-eq v0, v2, :cond_0

    .line 11
    .line 12
    goto :goto_1

    .line 13
    :cond_0
    sget-object v0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/security/kaorios/PifNativeStatus;->isReady()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    monitor-exit v1

    .line 24
    return-object p0

    .line 25
    :catchall_0
    move-exception v0

    .line 26
    move-object p0, v0

    .line 27
    goto :goto_2

    .line 28
    :cond_1
    :try_start_1
    invoke-static {p0, p1}, Landroid/security/kaorios/PifNative;->nativeReplace([Ljava/lang/String;[Ljava/lang/String;)[Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p0

    .line 32
    sget-object p1, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 33
    .line 34
    invoke-static {p0, p1}, Landroid/security/kaorios/PifNative;->fromNative([Ljava/lang/String;Landroid/security/kaorios/PifNativeStatus$State;)Landroid/security/kaorios/PifNativeStatus;

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getState()Landroid/security/kaorios/PifNativeStatus$State;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    sget-object v0, Landroid/security/kaorios/PifNativeStatus$State;->INVALID_INPUT:Landroid/security/kaorios/PifNativeStatus$State;
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 43
    .line 44
    if-ne p1, v0, :cond_2

    .line 45
    .line 46
    monitor-exit v1

    .line 47
    return-object p0

    .line 48
    :cond_2
    :try_start_2
    sput-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 49
    .line 50
    goto :goto_0

    .line 51
    :catch_0
    move-exception v0

    .line 52
    move-object p0, v0

    .line 53
    :try_start_3
    new-instance v2, Landroid/security/kaorios/PifNativeStatus;

    .line 54
    .line 55
    sget-object v3, Landroid/security/kaorios/PifNativeStatus$State;->INITIALIZATION_FAILED:Landroid/security/kaorios/PifNativeStatus$State;

    .line 56
    .line 57
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object v4

    .line 61
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 62
    .line 63
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getModuleVersion()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 68
    .line 69
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getApiVersion()I

    .line 70
    .line 71
    .line 72
    move-result v6

    .line 73
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getAbi()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    invoke-direct/range {v2 .. v7}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 80
    .line 81
    .line 82
    sput-object v2, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 83
    .line 84
    :goto_0
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 85
    .line 86
    monitor-exit v1

    .line 87
    return-object p0

    .line 88
    :cond_3
    :goto_1
    :try_start_4
    new-instance v2, Landroid/security/kaorios/PifNativeStatus;

    .line 89
    .line 90
    sget-object v3, Landroid/security/kaorios/PifNativeStatus$State;->INVALID_INPUT:Landroid/security/kaorios/PifNativeStatus$State;

    .line 91
    .line 92
    const-string v4, "keys and values must have equal lengths"

    .line 93
    .line 94
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 95
    .line 96
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getModuleVersion()Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v5

    .line 100
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 101
    .line 102
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getApiVersion()I

    .line 103
    .line 104
    .line 105
    move-result v6

    .line 106
    sget-object p0, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 107
    .line 108
    invoke-virtual {p0}, Landroid/security/kaorios/PifNativeStatus;->getAbi()Ljava/lang/String;

    .line 109
    .line 110
    .line 111
    move-result-object v7

    .line 112
    invoke-direct/range {v2 .. v7}, Landroid/security/kaorios/PifNativeStatus;-><init>(Landroid/security/kaorios/PifNativeStatus$State;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 113
    .line 114
    .line 115
    monitor-exit v1

    .line 116
    return-object v2

    .line 117
    :goto_2
    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 118
    throw p0
.end method

.method public static declared-synchronized resolveConfiguredValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const-class v0, Landroid/security/kaorios/PifNative;

    .line 2
    .line 3
    monitor-enter v0

    .line 4
    :try_start_0
    sget-object v1, Landroid/security/kaorios/PifNative;->status:Landroid/security/kaorios/PifNativeStatus;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/security/kaorios/PifNativeStatus;->isReady()Z

    .line 7
    .line 8
    .line 9
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    const/4 v2, 0x0

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    if-nez p0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    :try_start_1
    invoke-static {p0}, Landroid/security/kaorios/PifNative;->nativeResolve(Ljava/lang/String;)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object p0
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 20
    monitor-exit v0

    .line 21
    return-object p0

    .line 22
    :catchall_0
    move-exception p0

    .line 23
    goto :goto_1

    .line 24
    :catch_0
    monitor-exit v0

    .line 25
    return-object v2

    .line 26
    :cond_1
    :goto_0
    monitor-exit v0

    .line 27
    return-object v2

    .line 28
    :goto_1
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 29
    throw p0
.end method
