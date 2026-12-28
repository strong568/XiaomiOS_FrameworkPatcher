.class public abstract Lcom/kousei/framework/e0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final a:Ljava/lang/ThreadLocal;

.field public static volatile b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/ThreadLocal;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/lang/ThreadLocal;

    .line 7
    .line 8
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 9
    .line 10
    .line 11
    sput-object v0, Lcom/kousei/framework/e0;->a:Ljava/lang/ThreadLocal;

    .line 12
    .line 13
    return-void
.end method

.method public static a(Ljava/lang/Object;Ljava/lang/String;[Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    .locals 6

    .line 1
    const-string v0, "KaoriosHooks"

    .line 2
    .line 3
    invoke-static {p1}, Lcom/kousei/framework/e0;->i(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    return-object p2

    .line 10
    :cond_0
    invoke-static {p2}, Lcom/kousei/framework/e0;->b([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    if-eqz v1, :cond_6

    .line 15
    .line 16
    if-eq v1, p2, :cond_6

    .line 17
    .line 18
    array-length p2, v1

    .line 19
    if-eqz p2, :cond_6

    .line 20
    .line 21
    if-eqz p1, :cond_6

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 24
    .line 25
    .line 26
    move-result p2

    .line 27
    if-eqz p2, :cond_1

    .line 28
    .line 29
    goto/16 :goto_5

    .line 30
    .line 31
    :cond_1
    :try_start_0
    const-string p2, "mNamespace"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 32
    .line 33
    const/4 v2, -0x1

    .line 34
    const/4 v3, 0x1

    .line 35
    if-nez p0, :cond_2

    .line 36
    .line 37
    goto :goto_1

    .line 38
    :cond_2
    :try_start_1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 39
    .line 40
    .line 41
    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 42
    :goto_0
    if-eqz v4, :cond_3

    .line 43
    .line 44
    :try_start_2
    invoke-virtual {v4, p2}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    invoke-virtual {v5, v3}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v5, p0}, Ljava/lang/reflect/Field;->getInt(Ljava/lang/Object;)I

    .line 52
    .line 53
    .line 54
    move-result p0
    :try_end_2
    .catch Ljava/lang/NoSuchFieldException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 55
    goto :goto_2

    .line 56
    :catch_0
    :try_start_3
    invoke-virtual {v4}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    .line 57
    .line 58
    .line 59
    move-result-object v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 60
    goto :goto_0

    .line 61
    :catchall_0
    :cond_3
    :goto_1
    move p0, v2

    .line 62
    :goto_2
    if-eq p0, v2, :cond_4

    .line 63
    .line 64
    goto :goto_5

    .line 65
    :cond_4
    :try_start_4
    new-instance p2, Landroid/system/keystore2/KeyDescriptor;

    .line 66
    .line 67
    invoke-direct {p2}, Landroid/system/keystore2/KeyDescriptor;-><init>()V

    .line 68
    .line 69
    .line 70
    const/4 v2, 0x0

    .line 71
    iput v2, p2, Landroid/system/keystore2/KeyDescriptor;->domain:I

    .line 72
    .line 73
    int-to-long v4, p0

    .line 74
    iput-wide v4, p2, Landroid/system/keystore2/KeyDescriptor;->nspace:J

    .line 75
    .line 76
    iput-object p1, p2, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    .line 77
    .line 78
    const/4 p0, 0x0

    .line 79
    iput-object p0, p2, Landroid/system/keystore2/KeyDescriptor;->blob:[B

    .line 80
    .line 81
    aget-object p0, v1, v2

    .line 82
    .line 83
    invoke-virtual {p0}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 84
    .line 85
    .line 86
    move-result-object p0

    .line 87
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    .line 88
    .line 89
    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 90
    .line 91
    .line 92
    :goto_3
    array-length v4, v1

    .line 93
    if-ge v3, v4, :cond_5

    .line 94
    .line 95
    aget-object v4, v1, v3

    .line 96
    .line 97
    invoke-virtual {v4}, Ljava/security/cert/Certificate;->getEncoded()[B

    .line 98
    .line 99
    .line 100
    move-result-object v4

    .line 101
    invoke-virtual {v2, v4}, Ljava/io/OutputStream;->write([B)V

    .line 102
    .line 103
    .line 104
    add-int/lit8 v3, v3, 0x1

    .line 105
    .line 106
    goto :goto_3

    .line 107
    :catchall_1
    move-exception p0

    .line 108
    goto :goto_4

    .line 109
    :cond_5
    invoke-static {}, Landroid/security/KeyStore2;->getInstance()Landroid/security/KeyStore2;

    .line 110
    .line 111
    .line 112
    move-result-object v3

    .line 113
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 114
    .line 115
    .line 116
    move-result-object v2

    .line 117
    invoke-virtual {v3, p2, p0, v2}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V

    .line 118
    .line 119
    .line 120
    new-instance p0, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    const-string p2, "persisted SELF chain alias="

    .line 126
    .line 127
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    const-string p2, " length="

    .line 134
    .line 135
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 136
    .line 137
    .line 138
    array-length p2, v1

    .line 139
    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 140
    .line 141
    .line 142
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 143
    .line 144
    .line 145
    move-result-object p0

    .line 146
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 147
    .line 148
    .line 149
    move-result p2

    .line 150
    if-eqz p2, :cond_6

    .line 151
    .line 152
    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 153
    .line 154
    .line 155
    goto :goto_5

    .line 156
    :goto_4
    const-string p2, "persist SELF chain failed alias="

    .line 157
    .line 158
    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p1

    .line 162
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 163
    .line 164
    .line 165
    move-result p2

    .line 166
    if-eqz p2, :cond_6

    .line 167
    .line 168
    invoke-static {v0, p1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 169
    .line 170
    .line 171
    :cond_6
    :goto_5
    return-object v1
.end method

.method public static b([Ljava/security/cert/Certificate;)[Ljava/security/cert/Certificate;
    .locals 4

    .line 1
    sget-object v0, Lcom/kousei/framework/e0;->a:Ljava/lang/ThreadLocal;

    .line 2
    .line 3
    if-eqz p0, :cond_4

    .line 4
    .line 5
    array-length v1, p0

    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    goto :goto_1

    .line 9
    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 12
    .line 13
    .line 14
    move-result-object v2

    .line 15
    invoke-virtual {v1, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_1
    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 23
    .line 24
    .line 25
    :try_start_0
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    invoke-static {}, Landroid/app/ActivityThread;->getPackageManager()Landroid/content/pm/IPackageManager;

    .line 30
    .line 31
    .line 32
    move-result-object v2

    .line 33
    invoke-interface {v2, v1}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    iget-object v3, v2, Lcom/kousei/framework/v0;->l:Lcom/kousei/framework/g0;

    .line 42
    .line 43
    iget-object v3, v3, Lcom/kousei/framework/g0;->a:Ljava/util/concurrent/ConcurrentHashMap;

    .line 44
    .line 45
    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentHashMap;->isEmpty()Z

    .line 46
    .line 47
    .line 48
    move-result v3

    .line 49
    if-nez v3, :cond_2

    .line 50
    .line 51
    invoke-virtual {v2, v1}, Lcom/kousei/framework/v0;->k([Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v2

    .line 55
    if-eqz v2, :cond_2

    .line 56
    .line 57
    invoke-static {p0, v1}, Lcom/kousei/framework/o;->e([Ljava/security/cert/Certificate;[Ljava/lang/String;)[Ljava/security/cert/Certificate;

    .line 58
    .line 59
    .line 60
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    if-eqz v1, :cond_2

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 64
    .line 65
    .line 66
    return-object v1

    .line 67
    :catchall_0
    :cond_2
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    .line 68
    .line 69
    .line 70
    invoke-static {}, Lcom/kousei/framework/j0;->r()Z

    .line 71
    .line 72
    .line 73
    move-result v0

    .line 74
    if-nez v0, :cond_3

    .line 75
    .line 76
    :goto_0
    return-object p0

    .line 77
    :cond_3
    new-instance p0, Ljava/lang/UnsupportedOperationException;

    .line 78
    .line 79
    invoke-direct {p0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    .line 80
    .line 81
    .line 82
    throw p0

    .line 83
    :cond_4
    :goto_1
    return-object p0
.end method

.method public static c(Ljava/lang/String;Ljava/lang/String;)[B
    .locals 1

    .line 1
    :try_start_0
    const-string v0, ""

    .line 2
    .line 3
    invoke-static {p0, v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    const-string v0, "unknown"

    .line 16
    .line 17
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-eqz v0, :cond_1

    .line 22
    .line 23
    :cond_0
    move-object p0, p1

    .line 24
    :cond_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 25
    .line 26
    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 27
    .line 28
    .line 29
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    return-object p0

    .line 31
    :catchall_0
    if-eqz p1, :cond_2

    .line 32
    .line 33
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 34
    .line 35
    invoke-virtual {p1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const/4 p0, 0x0

    .line 41
    :goto_0
    return-object p0
.end method

.method public static d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    :goto_0
    if-eqz v0, :cond_0

    .line 6
    .line 7
    :try_start_0
    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const/4 v2, 0x1

    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {v1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 16
    .line 17
    .line 18
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/NoSuchFieldException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 19
    return-object p0

    .line 20
    :catch_0
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    goto :goto_0

    .line 25
    :catchall_0
    :cond_0
    const/4 p0, 0x0

    .line 26
    return-object p0
.end method

.method public static e(Ljava/lang/String;)Ljava/lang/Boolean;
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_a

    .line 3
    .line 4
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const v2, -0x12aabf4c

    .line 9
    .line 10
    .line 11
    if-eq v1, v2, :cond_2

    .line 12
    .line 13
    const v2, 0x1dd08d0d

    .line 14
    .line 15
    .line 16
    if-eq v1, v2, :cond_1

    .line 17
    .line 18
    const v2, 0x6f2b1e68

    .line 19
    .line 20
    .line 21
    if-eq v1, v2, :cond_0

    .line 22
    .line 23
    goto/16 :goto_4

    .line 24
    .line 25
    :cond_0
    const-string v1, "android.hardware.keystore.app_attest_key"

    .line 26
    .line 27
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result p0

    .line 31
    if-eqz p0, :cond_a

    .line 32
    .line 33
    goto :goto_0

    .line 34
    :cond_1
    const-string v1, "android.software.device_id_attestation"

    .line 35
    .line 36
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-eqz p0, :cond_a

    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    const-string v1, "android.hardware.strongbox_keystore"

    .line 44
    .line 45
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    if-eqz p0, :cond_a

    .line 50
    .line 51
    :goto_0
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 52
    .line 53
    .line 54
    move-result-object p0

    .line 55
    sget-object v1, Lcom/kousei/framework/e0;->b:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 56
    .line 57
    if-eqz v1, :cond_3

    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_3
    :try_start_1
    invoke-static {}, Landroid/app/ActivityThread;->currentPackageName()Ljava/lang/String;

    .line 61
    .line 62
    .line 63
    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 64
    if-nez v1, :cond_5

    .line 65
    .line 66
    :try_start_2
    sget-object v2, Lcom/kousei/framework/o0;->q:Landroid/content/Context;

    .line 67
    .line 68
    if-nez v2, :cond_4

    .line 69
    .line 70
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    .line 71
    .line 72
    .line 73
    move-result-object v2

    .line 74
    :cond_4
    if-eqz v2, :cond_5

    .line 75
    .line 76
    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 77
    .line 78
    .line 79
    move-result-object v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 80
    goto :goto_1

    .line 81
    :catchall_0
    move-object v1, v0

    .line 82
    :catchall_1
    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    .line 83
    .line 84
    :try_start_3
    sput-object v1, Lcom/kousei/framework/e0;->b:Ljava/lang/String;

    .line 85
    .line 86
    :cond_6
    :goto_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 87
    .line 88
    .line 89
    const/4 v2, 0x0

    .line 90
    if-eqz v1, :cond_9

    .line 91
    .line 92
    sget-object v3, Lcom/kousei/framework/v0;->p:Ljava/util/Set;

    .line 93
    .line 94
    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 95
    .line 96
    .line 97
    move-result v3

    .line 98
    if-eqz v3, :cond_7

    .line 99
    .line 100
    goto :goto_3

    .line 101
    :cond_7
    invoke-virtual {p0}, Lcom/kousei/framework/v0;->i()V

    .line 102
    .line 103
    .line 104
    iget-object v3, p0, Lcom/kousei/framework/v0;->a:Ljava/util/Map;

    .line 105
    .line 106
    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    .line 108
    .line 109
    move-result-object v1

    .line 110
    check-cast v1, Lcom/kousei/framework/t0;

    .line 111
    .line 112
    if-eqz v1, :cond_8

    .line 113
    .line 114
    sget-object p0, Lcom/kousei/framework/t0;->d:Lcom/kousei/framework/t0;

    .line 115
    .line 116
    if-eq v1, p0, :cond_9

    .line 117
    .line 118
    const/4 v2, 0x1

    .line 119
    goto :goto_3

    .line 120
    :cond_8
    iget-object p0, p0, Lcom/kousei/framework/v0;->m:Lcom/kousei/framework/o0;

    .line 121
    .line 122
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->g()Z

    .line 123
    .line 124
    .line 125
    move-result v2

    .line 126
    :cond_9
    :goto_3
    if-eqz v2, :cond_a

    .line 127
    .line 128
    sget-object p0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 129
    .line 130
    return-object p0

    .line 131
    :catchall_2
    :cond_a
    :goto_4
    return-object v0
.end method

.method public static f(Landroid/content/Context;)V
    .locals 8

    .line 1
    const-string v0, "KaoriosHooks"

    .line 2
    .line 3
    const-string v1, "PIF process="

    .line 4
    .line 5
    const-string v2, "gameprops enabled="

    .line 6
    .line 7
    sput-object p0, Lcom/kousei/framework/o0;->q:Landroid/content/Context;

    .line 8
    .line 9
    const/4 v3, 0x0

    .line 10
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception v4

    .line 16
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 17
    .line 18
    .line 19
    move-result v5

    .line 20
    if-eqz v5, :cond_0

    .line 21
    .line 22
    const-string v5, "getPackageName failed"

    .line 23
    .line 24
    invoke-static {v0, v5, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 25
    .line 26
    .line 27
    :cond_0
    move-object v4, v3

    .line 28
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    .line 29
    .line 30
    const-string v6, "initContext pkg="

    .line 31
    .line 32
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    if-eqz v6, :cond_1

    .line 47
    .line 48
    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 49
    .line 50
    .line 51
    :cond_1
    :try_start_1
    invoke-static {}, Lcom/kousei/framework/q;->c()Lcom/kousei/framework/q;

    .line 52
    .line 53
    .line 54
    move-result-object v5

    .line 55
    invoke-virtual {v5}, Lcom/kousei/framework/q;->f()V

    .line 56
    .line 57
    .line 58
    invoke-virtual {v5}, Lcom/kousei/framework/q;->e()Z

    .line 59
    .line 60
    .line 61
    move-result v6

    .line 62
    new-instance v7, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    invoke-direct {v7, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v2, " pkg="

    .line 71
    .line 72
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 76
    .line 77
    .line 78
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v2

    .line 82
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 83
    .line 84
    .line 85
    move-result v7

    .line 86
    if-eqz v7, :cond_2

    .line 87
    .line 88
    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 89
    .line 90
    .line 91
    :cond_2
    if-eqz v6, :cond_3

    .line 92
    .line 93
    if-eqz v4, :cond_3

    .line 94
    .line 95
    invoke-virtual {v5, v4}, Lcom/kousei/framework/q;->j(Ljava/lang/String;)V

    .line 96
    .line 97
    .line 98
    goto :goto_1

    .line 99
    :catchall_1
    move-exception p0

    .line 100
    goto :goto_2

    .line 101
    :cond_3
    :goto_1
    invoke-virtual {v5, p0}, Lcom/kousei/framework/q;->a(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    .line 103
    .line 104
    goto :goto_3

    .line 105
    :goto_2
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 106
    .line 107
    .line 108
    move-result v2

    .line 109
    if-eqz v2, :cond_4

    .line 110
    .line 111
    const-string v2, "gameprops error"

    .line 112
    .line 113
    invoke-static {v0, v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 114
    .line 115
    .line 116
    :cond_4
    :goto_3
    :try_start_2
    invoke-static {}, Lcom/kousei/framework/j0;->f()Lcom/kousei/framework/j0;

    .line 117
    .line 118
    .line 119
    move-result-object p0

    .line 120
    invoke-virtual {p0}, Lcom/kousei/framework/j0;->j()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 121
    .line 122
    .line 123
    :try_start_3
    invoke-static {}, Landroid/app/Application;->getProcessName()Ljava/lang/String;

    .line 124
    .line 125
    .line 126
    move-result-object v3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 127
    :catchall_2
    if-nez v3, :cond_5

    .line 128
    .line 129
    goto :goto_4

    .line 130
    :cond_5
    move-object v4, v3

    .line 131
    :goto_4
    :try_start_4
    new-instance v2, Ljava/lang/StringBuilder;

    .line 132
    .line 133
    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 134
    .line 135
    .line 136
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    .line 138
    .line 139
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 140
    .line 141
    .line 142
    move-result-object v1

    .line 143
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 144
    .line 145
    .line 146
    move-result v2

    .line 147
    if-eqz v2, :cond_6

    .line 148
    .line 149
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 150
    .line 151
    .line 152
    :cond_6
    invoke-virtual {p0, v4}, Lcom/kousei/framework/j0;->s(Ljava/lang/String;)Z

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    if-eqz v1, :cond_b

    .line 157
    .line 158
    invoke-virtual {p0, v4}, Lcom/kousei/framework/j0;->t(Ljava/lang/String;)V

    .line 159
    .line 160
    .line 161
    invoke-virtual {p0}, Lcom/kousei/framework/j0;->i()Z

    .line 162
    .line 163
    .line 164
    move-result v1

    .line 165
    if-eqz v1, :cond_7

    .line 166
    .line 167
    invoke-virtual {p0, v4}, Lcom/kousei/framework/j0;->v(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    goto :goto_5

    .line 171
    :catchall_3
    move-exception p0

    .line 172
    goto :goto_7

    .line 173
    :cond_7
    :goto_5
    invoke-virtual {p0}, Lcom/kousei/framework/j0;->d()V

    .line 174
    .line 175
    .line 176
    iget-boolean v1, p0, Lcom/kousei/framework/j0;->g:Z

    .line 177
    .line 178
    const/4 v2, 0x0

    .line 179
    const/4 v3, 0x1

    .line 180
    if-eqz v1, :cond_8

    .line 181
    .line 182
    iget-boolean v1, p0, Lcom/kousei/framework/j0;->p:Z

    .line 183
    .line 184
    if-eqz v1, :cond_8

    .line 185
    .line 186
    move v1, v3

    .line 187
    goto :goto_6

    .line 188
    :cond_8
    move v1, v2

    .line 189
    :goto_6
    if-eqz v1, :cond_9

    .line 190
    .line 191
    invoke-virtual {p0, v4}, Lcom/kousei/framework/j0;->w(Ljava/lang/String;)V

    .line 192
    .line 193
    .line 194
    :cond_9
    invoke-virtual {p0}, Lcom/kousei/framework/j0;->d()V

    .line 195
    .line 196
    .line 197
    iget-boolean v1, p0, Lcom/kousei/framework/j0;->h:Z

    .line 198
    .line 199
    if-eqz v1, :cond_a

    .line 200
    .line 201
    iget-boolean v1, p0, Lcom/kousei/framework/j0;->p:Z

    .line 202
    .line 203
    if-eqz v1, :cond_a

    .line 204
    .line 205
    move v2, v3

    .line 206
    :cond_a
    if-eqz v2, :cond_b

    .line 207
    .line 208
    invoke-virtual {p0, v4}, Lcom/kousei/framework/j0;->y(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 209
    .line 210
    .line 211
    goto :goto_8

    .line 212
    :goto_7
    invoke-static {}, Lcom/kousei/framework/o0;->f()Z

    .line 213
    .line 214
    .line 215
    move-result v1

    .line 216
    if-eqz v1, :cond_b

    .line 217
    .line 218
    const-string v1, "pif error"

    .line 219
    .line 220
    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 221
    .line 222
    .line 223
    :cond_b
    :goto_8
    return-void
.end method

.method public static g(Ljava/lang/Object;Landroid/security/KeyStore2;Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;[Ljava/lang/String;I)Ljava/security/KeyPair;
    .locals 14

    .line 1
    const-string v6, "KaoriosHooks"

    const/4 v7, 0x0

    :try_start_0
    const-string v0, "mKeySizeBits"

    .line 2
    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 3
    instance-of v1, v0, Ljava/lang/Number;

    if-eqz v1, :cond_0

    .line 4
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x100

    .line 5
    :goto_0
    const-string v1, "mKeymasterAlgorithm"

    .line 6
    invoke-static {p0, v1}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    .line 7
    instance-of v2, v1, Ljava/lang/Number;

    if-eqz v2, :cond_1

    .line 8
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    :goto_1
    move v8, v1

    goto :goto_2

    :cond_1
    const/4 v1, 0x3

    goto :goto_1

    .line 9
    :goto_2
    const-string v1, "mSpec"

    invoke-static {p0, v1}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/security/keystore/KeyGenParameterSpec;

    .line 10
    new-instance v2, Lcom/kousei/framework/j;

    .line 11
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 12
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/kousei/framework/j;->i:Ljava/util/ArrayList;

    .line 13
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/kousei/framework/j;->j:Ljava/util/ArrayList;

    .line 14
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/kousei/framework/j;->k:Ljava/util/ArrayList;

    .line 15
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    if-eqz p4, :cond_2

    .line 16
    invoke-virtual/range {p4 .. p4}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_17

    :cond_2
    move-object v3, v7

    :goto_3
    iput-object v3, v2, Lcom/kousei/framework/j;->m:[Ljava/lang/String;

    .line 17
    iput v0, v2, Lcom/kousei/framework/j;->a:I

    .line 18
    iput v8, v2, Lcom/kousei/framework/j;->b:I

    .line 19
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getCertificateSubject()Ljavax/security/auth/x500/X500Principal;

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->f:Ljavax/security/auth/x500/X500Principal;

    .line 20
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getCertificateSerialNumber()Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->c:Ljava/math/BigInteger;

    .line 21
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getCertificateNotBefore()Ljava/util/Date;

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->d:Ljava/util/Date;

    .line 22
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getCertificateNotAfter()Ljava/util/Date;

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->e:Ljava/util/Date;

    .line 23
    const-string v0, "mRSAPublicExponent"

    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 24
    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_3

    .line 25
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/math/BigInteger;->valueOf(J)Ljava/math/BigInteger;

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->g:Ljava/math/BigInteger;

    goto :goto_4

    .line 26
    :cond_3
    instance-of v3, v0, Ljava/math/BigInteger;

    if-eqz v3, :cond_4

    .line 27
    check-cast v0, Ljava/math/BigInteger;

    iput-object v0, v2, Lcom/kousei/framework/j;->g:Ljava/math/BigInteger;

    .line 28
    :cond_4
    :goto_4
    const-string v0, "mEcCurveName"

    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 29
    instance-of v3, v0, Ljava/lang/String;

    if-eqz v3, :cond_5

    .line 30
    check-cast v0, Ljava/lang/String;

    iput-object v0, v2, Lcom/kousei/framework/j;->h:Ljava/lang/String;

    goto :goto_5

    .line 31
    :cond_5
    instance-of v3, v0, Ljava/lang/Number;

    if-eqz v3, :cond_6

    .line 32
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    .line 33
    :cond_6
    :goto_5
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getAttestationChallenge()[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->n:[B

    if-eqz v0, :cond_7

    .line 34
    array-length v0, v0

    const/16 v3, 0x80

    if-le v0, v3, :cond_7

    goto/16 :goto_16

    .line 35
    :cond_7
    const-string v0, "mKeymasterPurposes"

    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 36
    instance-of v3, v0, [I

    const/4 v9, 0x0

    if-eqz v3, :cond_8

    .line 37
    check-cast v0, [I

    array-length v3, v0

    move v4, v9

    :goto_6
    if-ge v4, v3, :cond_8

    aget v5, v0, v4

    iget-object v10, v2, Lcom/kousei/framework/j;->i:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 38
    :cond_8
    const-string v0, "mKeymasterDigests"

    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 39
    instance-of v3, v0, [I

    if-eqz v3, :cond_9

    .line 40
    check-cast v0, [I

    array-length v3, v0

    move v4, v9

    :goto_7
    if-ge v4, v3, :cond_9

    aget v5, v0, v4

    iget-object v10, v2, Lcom/kousei/framework/j;->j:Ljava/util/ArrayList;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_9
    const/4 v10, 0x1

    .line 41
    :try_start_1
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getEncryptionPaddings()[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move v4, v9

    :goto_8
    if-ge v4, v3, :cond_b

    aget-object v5, v0, v4

    .line 42
    invoke-static {v5, v9}, Lcom/kousei/framework/e0;->k(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_a

    .line 43
    iget-object v11, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_a

    iget-object v11, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 44
    :cond_b
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->getSignaturePaddings()[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move v4, v9

    :goto_9
    if-ge v4, v3, :cond_d

    aget-object v5, v0, v4

    .line 45
    invoke-static {v5, v10}, Lcom/kousei/framework/e0;->k(Ljava/lang/String;Z)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_c

    .line 46
    iget-object v11, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_c

    iget-object v11, v2, Lcom/kousei/framework/j;->l:Ljava/util/ArrayList;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :cond_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_9

    .line 47
    :catchall_1
    :cond_d
    :try_start_2
    const-string v0, "mKeymasterMgf1Digests"

    invoke-static {p0, v0}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/4 v3, 0x2

    if-ne v8, v10, :cond_11

    .line 48
    instance-of v4, v0, [I

    if-eqz v4, :cond_11

    .line 49
    const-string v4, "mKeymasterEncryptionPaddings"

    invoke-static {p0, v4}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    .line 50
    instance-of v5, v4, [I

    if-eqz v5, :cond_e

    check-cast v4, [I

    goto :goto_a

    :cond_e
    move-object v4, v7

    :goto_a
    if-eqz v4, :cond_11

    .line 51
    array-length v5, v4

    move v11, v9

    :goto_b
    if-ge v11, v5, :cond_11

    aget v12, v4, v11

    if-ne v12, v3, :cond_10

    .line 52
    check-cast v0, [I

    array-length v4, v0

    move v5, v9

    :goto_c
    if-ge v5, v4, :cond_11

    aget v11, v0, v5

    .line 53
    iget-object v12, v2, Lcom/kousei/framework/j;->k:Ljava/util/ArrayList;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_f

    .line 54
    iget-object v12, v2, Lcom/kousei/framework/j;->k:Ljava/util/ArrayList;

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v12, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_f
    add-int/lit8 v5, v5, 0x1

    goto :goto_c

    :cond_10
    add-int/lit8 v11, v11, 0x1

    goto :goto_b

    .line 55
    :cond_11
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->isDevicePropertiesAttestationIncluded()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 56
    const-string v0, "ro.product.brand_for_attestation"

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/kousei/framework/e0;->c(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->o:[B

    .line 57
    const-string v0, "ro.product.device_for_attestation"

    sget-object v4, Landroid/os/Build;->DEVICE:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/kousei/framework/e0;->c(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->p:[B

    .line 58
    const-string v0, "ro.product.name_for_attestation"

    sget-object v4, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/kousei/framework/e0;->c(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->q:[B

    .line 59
    const-string v0, "ro.product.manufacturer_for_attestation"

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/kousei/framework/e0;->c(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->r:[B

    .line 60
    const-string v0, "ro.product.model_for_attestation"

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-static {v0, v4}, Lcom/kousei/framework/e0;->c(Ljava/lang/String;Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, v2, Lcom/kousei/framework/j;->s:[B

    .line 61
    :cond_12
    invoke-static {v2}, Lcom/kousei/framework/k;->d(Lcom/kousei/framework/j;)Ljava/security/KeyPair;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 62
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->isStrongBoxBacked()Z

    move-result v4

    if-eqz v4, :cond_13

    :goto_d
    move/from16 v4, p5

    goto :goto_e

    :cond_13
    move v3, v10

    goto :goto_d

    .line 63
    :goto_e
    invoke-static {v0, v2, v3, v4}, Lcom/kousei/framework/k;->c(Ljava/security/KeyPair;Lcom/kousei/framework/j;II)Ljava/util/ArrayList;

    move-result-object v11

    if-eqz v11, :cond_1d

    .line 64
    invoke-virtual {v11}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_14

    goto/16 :goto_15

    .line 65
    :cond_14
    invoke-virtual {v0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    move-result-object v0

    invoke-interface {v0}, Ljava/security/Key;->getEncoded()[B

    move-result-object v5

    .line 66
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_f
    if-eqz v0, :cond_15

    .line 67
    :try_start_3
    const-string v2, "constructKeyImportArguments"

    invoke-virtual {v0, v2, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_3
    .catch Ljava/lang/NoSuchMethodException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_10

    .line 68
    :catch_0
    :try_start_4
    const-string v2, "constructKeyGenerationArguments"

    invoke-virtual {v0, v2, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_10

    .line 69
    :catch_1
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Class;->getSuperclass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_f

    :cond_15
    move-object v0, v7

    :goto_10
    if-nez v0, :cond_16

    goto/16 :goto_16

    .line 70
    :cond_16
    invoke-virtual {v0, v10}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 71
    invoke-virtual {v0, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    .line 72
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 73
    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_17
    :goto_11
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .line 74
    check-cast v0, Landroid/hardware/security/keymint/KeyParameter;

    .line 75
    iget v2, v0, Landroid/hardware/security/keymint/KeyParameter;->tag:I

    const v4, -0x6ffffd3c

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd3b

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd3a

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd39

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd38

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd37

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd36

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd35

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd34

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd33

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffd2d

    if-eq v2, v4, :cond_17

    const v4, -0x7ffffc12

    if-eq v2, v4, :cond_17

    const v4, -0x6ffffc11

    if-eq v2, v4, :cond_17

    const v4, 0x600003f0

    if-eq v2, v4, :cond_17

    const v4, 0x600003f1

    if-eq v2, v4, :cond_17

    const v4, 0x700000ca

    if-eq v2, v4, :cond_17

    const v4, 0x700003ec

    if-eq v2, v4, :cond_17

    const v4, 0x700002d0

    if-ne v2, v4, :cond_18

    goto :goto_11

    .line 76
    :cond_18
    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    .line 77
    :cond_19
    invoke-virtual {v1}, Landroid/security/keystore/KeyGenParameterSpec;->isCriticalToDeviceEncryption()Z

    move-result p0

    if-eqz p0, :cond_1a

    const/4 p0, 0x4

    move v4, p0

    goto :goto_12

    :cond_1a
    move v4, v9

    :goto_12
    const/4 v2, 0x0

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 78
    invoke-virtual/range {v0 .. v5}, Landroid/security/KeyStoreSecurityLevel;->importKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;

    move-result-object p0

    .line 79
    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/cert/Certificate;

    invoke-virtual {v0}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v0

    .line 80
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-le v2, v10, :cond_1c

    .line 81
    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v11, v10, v2}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v2

    .line 82
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 83
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/security/cert/Certificate;

    .line 84
    invoke-virtual {v4}, Ljava/security/cert/Certificate;->getEncoded()[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/io/OutputStream;->write([B)V

    goto :goto_13

    .line 85
    :cond_1b
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    goto :goto_14

    :cond_1c
    move-object v2, v7

    .line 86
    :goto_14
    invoke-virtual {p1, v1, v0, v2}, Landroid/security/KeyStore2;->updateSubcomponents(Landroid/system/keystore2/KeyDescriptor;[B[B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 87
    :try_start_6
    const-class v0, Landroid/security/keystore2/AndroidKeyStoreProvider;

    const-string v2, "makeAndroidKeyStorePublicKeyFromKeyEntryResponse"

    const-class v3, Landroid/system/keystore2/KeyDescriptor;

    const-class v4, Landroid/system/keystore2/KeyMetadata;

    const-class v5, Landroid/security/KeyStoreSecurityLevel;

    sget-object v9, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v3, v4, v5, v9}, [Ljava/lang/Class;

    move-result-object v3

    .line 88
    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 89
    invoke-virtual {v0, v10}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 90
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    move-object/from16 v3, p2

    filled-new-array {v1, p0, v3, v2}, [Ljava/lang/Object;

    move-result-object p0

    invoke-virtual {v0, v7, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/security/keystore2/AndroidKeyStorePublicKey;
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_3
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 91
    :try_start_7
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "getPrivateKey"

    invoke-virtual {v0, v1, v7}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    .line 92
    invoke-virtual {v0, v10}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V

    .line 93
    invoke-virtual {v0, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/security/PrivateKey;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 94
    :try_start_8
    new-instance v1, Ljava/security/KeyPair;

    invoke-direct {v1, p0, v0}, Ljava/security/KeyPair;-><init>(Ljava/security/PublicKey;Ljava/security/PrivateKey;)V

    return-object v1

    :catch_2
    move-exception v0

    move-object p0, v0

    .line 95
    const-string v0, "getPrivateKey reflection failed"

    invoke-static {v6, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16

    :catch_3
    move-exception v0

    move-object p0, v0

    .line 96
    const-string v0, "makeAndroidKeyStorePublicKeyFromKeyEntryResponse failed"

    invoke-static {v6, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_16

    .line 97
    :cond_1d
    :goto_15
    const-string p0, "generateCertificateChain returned empty chain in GEN mode; falling back to hardware"

    invoke-static {v6, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_16
    return-object v7

    .line 98
    :cond_1e
    new-instance p0, Ljava/security/ProviderException;

    const-string v0, "Failed to generate software key"

    invoke-direct {p0, v0}, Ljava/security/ProviderException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 99
    :goto_17
    const-string v0, "initGenerateKeyPair failed in GEN mode; falling back to hardware"

    invoke-static {v6, v0, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v7
.end method

.method public static h(Ljava/lang/Object;)Ljava/security/KeyPair;
    .locals 11

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    const-string v1, "mKeyStore"

    .line 3
    .line 4
    invoke-static {p0, v1}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v1

    .line 8
    const-string v2, "mSpec"

    .line 9
    .line 10
    invoke-static {p0, v2}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    instance-of v3, v1, Landroid/security/KeyStore2;

    .line 15
    .line 16
    if-eqz v3, :cond_7

    .line 17
    .line 18
    instance-of v3, v2, Landroid/security/keystore/KeyGenParameterSpec;

    .line 19
    .line 20
    if-nez v3, :cond_0

    .line 21
    .line 22
    goto :goto_2

    .line 23
    :cond_0
    const-string v3, "mEntryAlias"

    .line 24
    .line 25
    invoke-static {p0, v3}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 26
    .line 27
    .line 28
    move-result-object v3

    .line 29
    check-cast v3, Ljava/lang/String;

    .line 30
    .line 31
    invoke-static {v3}, Lcom/kousei/framework/e0;->i(Ljava/lang/String;)Z

    .line 32
    .line 33
    .line 34
    move-result v4

    .line 35
    if-eqz v4, :cond_1

    .line 36
    .line 37
    goto :goto_2

    .line 38
    :cond_1
    invoke-static {}, Landroid/app/ActivityThread;->getPackageManager()Landroid/content/pm/IPackageManager;

    .line 39
    .line 40
    .line 41
    move-result-object v4

    .line 42
    if-nez v4, :cond_2

    .line 43
    .line 44
    goto :goto_2

    .line 45
    :cond_2
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    .line 46
    .line 47
    .line 48
    move-result v10

    .line 49
    invoke-interface {v4, v10}, Landroid/content/pm/IPackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v9

    .line 53
    invoke-static {}, Lcom/kousei/framework/v0;->e()Lcom/kousei/framework/v0;

    .line 54
    .line 55
    .line 56
    move-result-object v4

    .line 57
    invoke-virtual {v4, v9}, Lcom/kousei/framework/v0;->j([Ljava/lang/String;)Z

    .line 58
    .line 59
    .line 60
    move-result v4

    .line 61
    if-nez v4, :cond_3

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_3
    move-object v6, v1

    .line 65
    check-cast v6, Landroid/security/KeyStore2;

    .line 66
    .line 67
    check-cast v2, Landroid/security/keystore/KeyGenParameterSpec;

    .line 68
    .line 69
    invoke-virtual {v2}, Landroid/security/keystore/KeyGenParameterSpec;->isStrongBoxBacked()Z

    .line 70
    .line 71
    .line 72
    move-result v1

    .line 73
    const/4 v2, 0x2

    .line 74
    if-eqz v1, :cond_4

    .line 75
    .line 76
    move v1, v2

    .line 77
    goto :goto_0

    .line 78
    :cond_4
    const/4 v1, 0x1

    .line 79
    :goto_0
    invoke-virtual {v6, v1}, Landroid/security/KeyStore2;->getSecurityLevel(I)Landroid/security/KeyStoreSecurityLevel;

    .line 80
    .line 81
    .line 82
    move-result-object v7

    .line 83
    new-instance v8, Landroid/system/keystore2/KeyDescriptor;

    .line 84
    .line 85
    invoke-direct {v8}, Landroid/system/keystore2/KeyDescriptor;-><init>()V

    .line 86
    .line 87
    .line 88
    iput-object v3, v8, Landroid/system/keystore2/KeyDescriptor;->alias:Ljava/lang/String;

    .line 89
    .line 90
    const-string v1, "mEntryNamespace"

    .line 91
    .line 92
    invoke-static {p0, v1}, Lcom/kousei/framework/e0;->d(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    .line 93
    .line 94
    .line 95
    move-result-object v1

    .line 96
    instance-of v3, v1, Ljava/lang/Number;

    .line 97
    .line 98
    const/4 v4, -0x1

    .line 99
    if-eqz v3, :cond_5

    .line 100
    .line 101
    check-cast v1, Ljava/lang/Number;

    .line 102
    .line 103
    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    goto :goto_1

    .line 108
    :cond_5
    move v1, v4

    .line 109
    :goto_1
    if-ne v1, v4, :cond_6

    .line 110
    .line 111
    const/4 v2, 0x0

    .line 112
    :cond_6
    iput v2, v8, Landroid/system/keystore2/KeyDescriptor;->domain:I

    .line 113
    .line 114
    int-to-long v1, v1

    .line 115
    iput-wide v1, v8, Landroid/system/keystore2/KeyDescriptor;->nspace:J

    .line 116
    .line 117
    iput-object v0, v8, Landroid/system/keystore2/KeyDescriptor;->blob:[B

    .line 118
    .line 119
    move-object v5, p0

    .line 120
    invoke-static/range {v5 .. v10}, Lcom/kousei/framework/e0;->g(Ljava/lang/Object;Landroid/security/KeyStore2;Landroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;[Ljava/lang/String;I)Ljava/security/KeyPair;

    .line 121
    .line 122
    .line 123
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 124
    return-object p0

    .line 125
    :catchall_0
    :cond_7
    :goto_2
    return-object v0
.end method

.method public static i(Ljava/lang/String;)Z
    .locals 1

    .line 1
    const-string v0, "TrickyStoreTeeCheck"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    const-string v0, "trickystore_attestation_key"

    .line 10
    .line 11
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1

    .line 16
    .line 17
    const-string v0, "OmkTeeCheck"

    .line 18
    .line 19
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-nez v0, :cond_1

    .line 24
    .line 25
    const-string v0, "omk_attestation_key"

    .line 26
    .line 27
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 28
    .line 29
    .line 30
    move-result v0

    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    const-string v0, "omk_challenge_probe"

    .line 34
    .line 35
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 36
    .line 37
    .line 38
    move-result p0

    .line 39
    if-eqz p0, :cond_0

    .line 40
    .line 41
    goto :goto_0

    .line 42
    :cond_0
    const/4 p0, 0x0

    .line 43
    return p0

    .line 44
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 45
    return p0
.end method

.method public static j()Z
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    .line 3
    .line 4
    .line 5
    move-result-object v1

    .line 6
    if-nez v1, :cond_0

    .line 7
    .line 8
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    if-eqz v2, :cond_0

    .line 13
    .line 14
    invoke-virtual {v2}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    :cond_0
    if-eqz v1, :cond_1

    .line 19
    .line 20
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    const-string v2, "kaorios_secure_flag"

    .line 25
    .line 26
    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    .line 27
    .line 28
    .line 29
    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    if-eqz v1, :cond_1

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    :catchall_0
    :cond_1
    return v0
.end method

.method public static k(Ljava/lang/String;Z)Ljava/lang/Integer;
    .locals 5

    .line 1
    if-nez p0, :cond_0

    .line 2
    .line 3
    goto :goto_1

    .line 4
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    const/4 v1, 0x3

    .line 9
    const/4 v2, 0x2

    .line 10
    const/4 v3, 0x1

    .line 11
    const/4 v4, -0x1

    .line 12
    sparse-switch v0, :sswitch_data_0

    .line 13
    .line 14
    .line 15
    goto :goto_0

    .line 16
    :sswitch_0
    const-string v0, "RSA_PKCS1"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-nez p0, :cond_1

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_1
    move v4, v1

    .line 26
    goto :goto_0

    .line 27
    :sswitch_1
    const-string v0, "NONE"

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result p0

    .line 33
    if-nez p0, :cond_2

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_2
    move v4, v2

    .line 37
    goto :goto_0

    .line 38
    :sswitch_2
    const-string v0, "RSA_OAEP"

    .line 39
    .line 40
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 41
    .line 42
    .line 43
    move-result p0

    .line 44
    if-nez p0, :cond_3

    .line 45
    .line 46
    goto :goto_0

    .line 47
    :cond_3
    move v4, v3

    .line 48
    goto :goto_0

    .line 49
    :sswitch_3
    const-string v0, "RSA_PSS"

    .line 50
    .line 51
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result p0

    .line 55
    if-nez p0, :cond_4

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_4
    const/4 v4, 0x0

    .line 59
    :goto_0
    packed-switch v4, :pswitch_data_0

    .line 60
    .line 61
    .line 62
    :goto_1
    const/4 p0, 0x0

    .line 63
    return-object p0

    .line 64
    :pswitch_0
    if-eqz p1, :cond_5

    .line 65
    .line 66
    goto :goto_2

    .line 67
    :cond_5
    const/4 v1, 0x4

    .line 68
    :goto_2
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 69
    .line 70
    .line 71
    move-result-object p0

    .line 72
    return-object p0

    .line 73
    :pswitch_1
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 74
    .line 75
    .line 76
    move-result-object p0

    .line 77
    return-object p0

    .line 78
    :pswitch_2
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0

    .line 83
    :pswitch_3
    const/4 p0, 0x5

    .line 84
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 85
    .line 86
    .line 87
    move-result-object p0

    .line 88
    return-object p0

    .line 89
    :sswitch_data_0
    .sparse-switch
        -0x7cde6bef -> :sswitch_3
        -0x1eefcb44 -> :sswitch_2
        0x24a738 -> :sswitch_1
        0x4108ff07 -> :sswitch_0
    .end sparse-switch

    .line 90
    .line 91
    .line 92
    .line 93
    .line 94
    .line 95
    .line 96
    .line 97
    .line 98
    .line 99
    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
