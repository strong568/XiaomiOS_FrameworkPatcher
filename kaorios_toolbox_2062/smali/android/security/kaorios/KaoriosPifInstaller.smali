.class public final Landroid/security/kaorios/KaoriosPifInstaller;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final ERROR_CLASS_LOADER:I = -0x17

.field public static final ERROR_KILL_SWITCH:I = -0x15

.field public static final ERROR_LIBRARY_LOAD:I = -0x14

.field public static final ERROR_SECURITY_GATE:I = -0x16

.field private static final TAG:Ljava/lang/String; = "KaoriosPifInstaller"

.field private static volatile sContext:Landroid/content/Context; = null

.field private static volatile sFallbackPropertyOverrides:Ljava/util/Map; = null
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sInstalled:Z = false

.field private static volatile sLibraryLoadAttempted:Z = false

.field private static volatile sLibraryLoaded:Z = false

.field private static final sPropertyHookActive:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Lcom/kousei/framework/d0;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1}, Lcom/kousei/framework/d0;-><init>(I)V

    .line 5
    .line 6
    .line 7
    sput-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sPropertyHookActive:Ljava/lang/ThreadLocal;

    .line 8
    .line 9
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 10
    .line 11
    sput-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sFallbackPropertyOverrides:Ljava/util/Map;

    .line 12
    .line 13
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

.method public static getContext()Landroid/content/Context;
    .locals 1

    .line 1
    sget-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sContext:Landroid/content/Context;

    .line 2
    .line 3
    return-object v0
.end method

.method public static getSpoofedHandleProperty(Ljava/lang/Object;)Ljava/lang/String;
    .locals 0

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    const/4 p0, 0x0

    .line 4
    return-object p0

    .line 5
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-static {p0}, Landroid/security/kaorios/KaoriosPifInstaller;->getSpoofedProperty(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    return-object p0
.end method

.method public static getSpoofedProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    if-eqz p0, :cond_1

    .line 2
    .line 3
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 4
    .line 5
    sget-object v1, Landroid/security/kaorios/KaoriosPifInstaller;->sPropertyHookActive:Ljava/lang/ThreadLocal;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_0
    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 19
    .line 20
    .line 21
    :try_start_0
    sget-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sFallbackPropertyOverrides:Ljava/util/Map;

    .line 22
    .line 23
    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 28
    .line 29
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 30
    .line 31
    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 32
    .line 33
    .line 34
    return-object p0

    .line 35
    :catchall_0
    move-exception p0

    .line 36
    sget-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sPropertyHookActive:Ljava/lang/ThreadLocal;

    .line 37
    .line 38
    sget-object v1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    .line 39
    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 41
    .line 42
    .line 43
    throw p0

    .line 44
    :cond_1
    :goto_0
    const/4 p0, 0x0

    .line 45
    return-object p0
.end method

.method public static declared-synchronized installNativePif([Ljava/lang/String;[Ljava/lang/String;)I
    .locals 8

    .line 1
    const-string v0, "/system/"

    .line 2
    .line 3
    const-string v1, "/system_ext/"

    .line 4
    .line 5
    const-class v2, Landroid/security/kaorios/KaoriosPifInstaller;

    .line 6
    .line 7
    monitor-enter v2

    .line 8
    :try_start_0
    sget-object v3, Landroid/security/kaorios/KaoriosPifInstaller;->sContext:Landroid/content/Context;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 9
    .line 10
    const/16 v4, -0x16

    .line 11
    .line 12
    if-nez v3, :cond_0

    .line 13
    .line 14
    monitor-exit v2

    .line 15
    return v4

    .line 16
    :cond_0
    :try_start_1
    const-string v5, "com.google.android.gms"

    .line 17
    .line 18
    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 23
    .line 24
    .line 25
    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 26
    if-nez v5, :cond_1

    .line 27
    .line 28
    monitor-exit v2

    .line 29
    return v4

    .line 30
    :cond_1
    :try_start_2
    const-string v5, "com.google.android.gms.unstable"

    .line 31
    .line 32
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v5
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 40
    if-nez v5, :cond_2

    .line 41
    .line 42
    monitor-exit v2

    .line 43
    return v4

    .line 44
    :cond_2
    :try_start_3
    invoke-static {}, Landroid/os/Process;->myUid()I

    .line 45
    .line 46
    .line 47
    move-result v5

    .line 48
    const v6, 0x186a0

    .line 49
    .line 50
    .line 51
    rem-int v6, v5, v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 52
    .line 53
    const/16 v7, 0x2710

    .line 54
    .line 55
    if-ge v6, v7, :cond_3

    .line 56
    .line 57
    monitor-exit v2

    .line 58
    return v4

    .line 59
    :cond_3
    :try_start_4
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 60
    .line 61
    .line 62
    move-result-object v6

    .line 63
    if-eqz v6, :cond_b

    .line 64
    .line 65
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    .line 66
    .line 67
    .line 68
    move-result-object v3

    .line 69
    iget v3, v3, Landroid/content/pm/ApplicationInfo;->uid:I

    .line 70
    .line 71
    if-eq v3, v5, :cond_4

    .line 72
    .line 73
    goto/16 :goto_4

    .line 74
    .line 75
    :cond_4
    const-class v3, Landroid/security/kaorios/KaoriosPifInstaller;

    .line 76
    .line 77
    invoke-virtual {v3}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    if-eqz v3, :cond_5

    .line 82
    .line 83
    const-string v4, "java.lang.BootClassLoader"

    .line 84
    .line 85
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 86
    .line 87
    .line 88
    move-result-object v3

    .line 89
    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v3

    .line 93
    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 94
    .line 95
    .line 96
    move-result v3

    .line 97
    if-nez v3, :cond_5

    .line 98
    .line 99
    const-string p0, "KaoriosPifInstaller"

    .line 100
    .line 101
    const-string p1, "ClassLoader check failed"

    .line 102
    .line 103
    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 104
    .line 105
    .line 106
    monitor-exit v2

    .line 107
    const/16 p0, -0x17

    .line 108
    .line 109
    return p0

    .line 110
    :catchall_0
    move-exception p0

    .line 111
    goto/16 :goto_5

    .line 112
    .line 113
    :cond_5
    :try_start_5
    const-string v3, "0"

    .line 114
    .line 115
    const-string v4, "persist.sys.projectryu.pif_native"

    .line 116
    .line 117
    const-string v5, "1"

    .line 118
    .line 119
    invoke-static {v4, v5}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 120
    .line 121
    .line 122
    move-result-object v4

    .line 123
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 124
    .line 125
    .line 126
    move-result v3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 127
    if-eqz v3, :cond_6

    .line 128
    .line 129
    monitor-exit v2

    .line 130
    const/16 p0, -0x15

    .line 131
    .line 132
    return p0

    .line 133
    :cond_6
    :try_start_6
    sget-boolean v3, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoadAttempted:Z

    .line 134
    .line 135
    const/4 v4, 0x1

    .line 136
    if-nez v3, :cond_8

    .line 137
    .line 138
    sput-boolean v4, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoadAttempted:Z

    .line 139
    .line 140
    invoke-static {}, Landroid/os/Process;->is64Bit()Z

    .line 141
    .line 142
    .line 143
    move-result v3

    .line 144
    if-eqz v3, :cond_7

    .line 145
    .line 146
    const-string v3, "lib64/"

    .line 147
    .line 148
    goto :goto_0

    .line 149
    :cond_7
    const-string v3, "lib/"
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 150
    .line 151
    :goto_0
    :try_start_7
    new-instance v5, Ljava/lang/StringBuilder;

    .line 152
    .line 153
    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 154
    .line 155
    .line 156
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    const-string v1, "libkaoripif.so"

    .line 160
    .line 161
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 162
    .line 163
    .line 164
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 165
    .line 166
    .line 167
    move-result-object v1

    .line 168
    invoke-static {v1}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 169
    .line 170
    .line 171
    sput-boolean v4, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z
    :try_end_7
    .catch Ljava/lang/LinkageError; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 172
    .line 173
    goto :goto_1

    .line 174
    :catch_0
    move-exception v1

    .line 175
    :try_start_8
    new-instance v5, Ljava/lang/StringBuilder;

    .line 176
    .line 177
    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    const-string v0, "libkaoripif.so"

    .line 184
    .line 185
    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 186
    .line 187
    .line 188
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 189
    .line 190
    .line 191
    move-result-object v0

    .line 192
    invoke-static {v0}, Ljava/lang/System;->load(Ljava/lang/String;)V

    .line 193
    .line 194
    .line 195
    sput-boolean v4, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 196
    .line 197
    goto :goto_1

    .line 198
    :catchall_1
    :try_start_9
    const-string v0, "kaoripif"

    .line 199
    .line 200
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    sput-boolean v4, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 204
    .line 205
    goto :goto_1

    .line 206
    :catchall_2
    :try_start_a
    const-string v0, "KaoriosPifInstaller"

    .line 207
    .line 208
    const-string v3, "Native PIF library unavailable; Java hooks remain active"

    .line 209
    .line 210
    invoke-static {v0, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 211
    .line 212
    .line 213
    :cond_8
    :goto_1
    sget-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    .line 214
    .line 215
    const/16 v1, -0x14

    .line 216
    .line 217
    if-nez v0, :cond_9

    .line 218
    .line 219
    monitor-exit v2

    .line 220
    return v1

    .line 221
    :cond_9
    :try_start_b
    invoke-static {p0, p1}, Landroid/security/kaorios/KaoriosPifInstaller;->nativeInstallPif([Ljava/lang/String;[Ljava/lang/String;)I

    .line 222
    .line 223
    .line 224
    move-result p0

    .line 225
    if-lez p0, :cond_a

    .line 226
    .line 227
    sput-boolean v4, Landroid/security/kaorios/KaoriosPifInstaller;->sInstalled:Z
    :try_end_b
    .catch Ljava/lang/LinkageError; {:try_start_b .. :try_end_b} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 228
    .line 229
    goto :goto_2

    .line 230
    :catch_1
    move-exception p0

    .line 231
    goto :goto_3

    .line 232
    :cond_a
    :goto_2
    monitor-exit v2

    .line 233
    return p0

    .line 234
    :goto_3
    :try_start_c
    const-string p1, "KaoriosPifInstaller"

    .line 235
    .line 236
    const-string v0, "Native PIF entry failed"

    .line 237
    .line 238
    invoke-static {p1, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 239
    .line 240
    .line 241
    monitor-exit v2

    .line 242
    return v1

    .line 243
    :cond_b
    :goto_4
    monitor-exit v2

    .line 244
    return v4

    .line 245
    :goto_5
    :try_start_d
    monitor-exit v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    .line 246
    throw p0
.end method

.method public static installPropertyOverrides([Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 5

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_4

    .line 3
    .line 4
    if-eqz p1, :cond_4

    .line 5
    .line 6
    array-length v1, p0

    .line 7
    array-length v2, p1

    .line 8
    if-eq v1, v2, :cond_0

    .line 9
    .line 10
    goto :goto_2

    .line 11
    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    .line 12
    .line 13
    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 14
    .line 15
    .line 16
    move v2, v0

    .line 17
    :goto_0
    array-length v3, p0

    .line 18
    if-ge v2, v3, :cond_3

    .line 19
    .line 20
    aget-object v3, p0, v2

    .line 21
    .line 22
    aget-object v4, p1, v2

    .line 23
    .line 24
    if-eqz v3, :cond_2

    .line 25
    .line 26
    if-nez v4, :cond_1

    .line 27
    .line 28
    goto :goto_1

    .line 29
    :cond_1
    invoke-interface {v1, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 30
    .line 31
    .line 32
    add-int/lit8 v2, v2, 0x1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_2
    :goto_1
    return v0

    .line 36
    :cond_3
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    sput-object p0, Landroid/security/kaorios/KaoriosPifInstaller;->sFallbackPropertyOverrides:Ljava/util/Map;

    .line 41
    .line 42
    const/4 p0, 0x1

    .line 43
    return p0

    .line 44
    :cond_4
    :goto_2
    return v0
.end method

.method public static isInstalled()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sInstalled:Z

    .line 2
    .line 3
    return v0
.end method

.method public static isLibraryLoaded()Z
    .locals 1

    .line 1
    sget-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z

    .line 2
    .line 3
    return v0
.end method

.method private static native nativeInstallPif([Ljava/lang/String;[Ljava/lang/String;)I
.end method

.method public static resetStateForTest()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    sput-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sContext:Landroid/content/Context;

    .line 3
    .line 4
    const/4 v0, 0x0

    .line 5
    sput-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoadAttempted:Z

    .line 6
    .line 7
    sput-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sLibraryLoaded:Z

    .line 8
    .line 9
    sput-boolean v0, Landroid/security/kaorios/KaoriosPifInstaller;->sInstalled:Z

    .line 10
    .line 11
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 12
    .line 13
    sput-object v0, Landroid/security/kaorios/KaoriosPifInstaller;->sFallbackPropertyOverrides:Ljava/util/Map;

    .line 14
    .line 15
    return-void
.end method

.method public static setContext(Landroid/content/Context;)V
    .locals 0

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    sput-object p0, Landroid/security/kaorios/KaoriosPifInstaller;->sContext:Landroid/content/Context;

    .line 4
    .line 5
    :cond_0
    return-void
.end method
