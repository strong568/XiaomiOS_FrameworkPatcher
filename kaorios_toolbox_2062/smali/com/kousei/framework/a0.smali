.class public final Lcom/kousei/framework/a0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final c:Ljava/lang/ThreadLocal;

.field public static final d:Lcom/kousei/framework/a0;


# instance fields
.field public final a:Lcom/kousei/framework/z;

.field public final b:Lcom/kousei/framework/y;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    const-wide v0, -0xd6c607f661e1L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    new-instance v0, Ljava/lang/ThreadLocal;

    .line 10
    .line 11
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 12
    .line 13
    .line 14
    sput-object v0, Lcom/kousei/framework/a0;->c:Ljava/lang/ThreadLocal;

    .line 15
    .line 16
    new-instance v0, Lcom/kousei/framework/a0;

    .line 17
    .line 18
    invoke-direct {v0}, Lcom/kousei/framework/a0;-><init>()V

    .line 19
    .line 20
    .line 21
    sput-object v0, Lcom/kousei/framework/a0;->d:Lcom/kousei/framework/a0;

    .line 22
    .line 23
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/kousei/framework/z;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/kousei/framework/a0;->a:Lcom/kousei/framework/z;

    .line 10
    .line 11
    new-instance v0, Lcom/kousei/framework/y;

    .line 12
    .line 13
    invoke-direct {v0}, Lcom/kousei/framework/y;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/kousei/framework/a0;->b:Lcom/kousei/framework/y;

    .line 17
    .line 18
    return-void
.end method

.method public static a(IILcom/kousei/framework/v;Ljava/lang/String;)I
    .locals 4

    .line 1
    invoke-virtual {p2}, Lcom/kousei/framework/v;->a()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v1, Lcom/kousei/framework/a0;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    :goto_0
    const/4 p0, 0x0

    return p0

    .line 3
    :cond_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v2

    .line 4
    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 5
    :try_start_0
    sget-object v0, Lcom/kousei/framework/a0;->d:Lcom/kousei/framework/a0;

    iget-object v0, v0, Lcom/kousei/framework/a0;->a:Lcom/kousei/framework/z;

    invoke-static {p2, v0, p0, p1, p3}, Lcom/kousei/framework/y;->e(Lcom/kousei/framework/v;Lcom/kousei/framework/w;IILjava/lang/String;)I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 7
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return p0

    :catchall_0
    move-exception p0

    .line 8
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 9
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 10
    throw p0
.end method

.method public static b(Landroid/security/kaorios/settings/AdvancedPolicySnapshot;ILjava/lang/String;)Z
    .locals 5

    .line 1
    iget-object v0, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->legacyHideCallers:Ljava/util/Set;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    .line 11
    .line 12
    sget-object v1, Lcom/kousei/framework/a0;->c:Ljava/lang/ThreadLocal;

    .line 13
    .line 14
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    invoke-virtual {v0, v2}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-eqz v2, :cond_1

    .line 23
    .line 24
    :goto_0
    const/4 p0, 0x0

    .line 25
    return p0

    .line 26
    :cond_1
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    .line 27
    .line 28
    .line 29
    move-result-wide v2

    .line 30
    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 31
    .line 32
    .line 33
    :try_start_0
    iget-object v0, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->hmaPolicy:Lcom/kousei/framework/v;

    .line 34
    .line 35
    iget-object p0, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->legacyHideCallers:Ljava/util/Set;

    .line 36
    .line 37
    sget-object v4, Lcom/kousei/framework/a0;->d:Lcom/kousei/framework/a0;

    .line 38
    .line 39
    iget-object v4, v4, Lcom/kousei/framework/a0;->a:Lcom/kousei/framework/z;

    .line 40
    .line 41
    invoke-static {v0, p0, v4, p1, p2}, Lcom/kousei/framework/y;->j(Lcom/kousei/framework/v;Ljava/util/Set;Lcom/kousei/framework/w;ILjava/lang/String;)Z

    .line 42
    .line 43
    .line 44
    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 45
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 46
    .line 47
    .line 48
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 49
    .line 50
    .line 51
    return p0

    .line 52
    :catchall_0
    move-exception p0

    .line 53
    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->remove()V

    .line 54
    .line 55
    .line 56
    invoke-static {v2, v3}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 57
    .line 58
    .line 59
    throw p0
.end method

.method public static c(IILcom/kousei/framework/v;Ljava/lang/String;)Z
    .locals 9

    .line 1
    invoke-virtual {p2}, Lcom/kousei/framework/v;->a()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_a

    .line 2
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    sget-object v2, Lcom/kousei/framework/a0;->c:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_4

    .line 3
    :cond_0
    invoke-static {}, Landroid/os/Binder;->clearCallingIdentity()J

    move-result-wide v3

    .line 4
    invoke-virtual {v2, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 5
    :try_start_0
    sget-object v0, Lcom/kousei/framework/a0;->d:Lcom/kousei/framework/a0;

    iget-object v0, v0, Lcom/kousei/framework/a0;->a:Lcom/kousei/framework/z;

    .line 6
    iget-object v5, p2, Lcom/kousei/framework/v;->g:Ljava/lang/String;

    invoke-virtual {p2}, Lcom/kousei/framework/v;->a()Z

    move-result v6

    if-eqz v6, :cond_9

    if-lez p0, :cond_1

    .line 7
    invoke-static {p0}, Lcom/kousei/framework/t;->b(I)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-eqz v6, :cond_1

    .line 8
    :try_start_1
    invoke-static {p0}, Lcom/kousei/framework/t;->a(I)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    :cond_1
    if-lez p0, :cond_9

    const v6, 0x186a0

    .line 9
    :try_start_2
    rem-int v6, p0, v6

    const/16 v7, 0x2710

    if-lt v6, v7, :cond_9

    .line 10
    sget-object v6, Lcom/kousei/framework/y;->b:Ljava/util/Set;

    invoke-interface {v6, p3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    const/4 v7, 0x1

    if-nez v6, :cond_3

    invoke-static {p3, v5}, Lcom/kousei/framework/y;->g(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    move v6, v1

    goto :goto_1

    :cond_3
    :goto_0
    move v6, v7

    :goto_1
    if-eqz v6, :cond_4

    goto :goto_3

    .line 11
    :cond_4
    :try_start_3
    invoke-virtual {v0, p3, p1}, Lcom/kousei/framework/z;->e(Ljava/lang/String;I)I

    move-result v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-ne v6, p0, :cond_5

    goto :goto_3

    .line 12
    :catchall_1
    :cond_5
    :try_start_4
    invoke-virtual {v0, p0}, Lcom/kousei/framework/z;->d(I)[Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_9

    .line 13
    array-length v6, p0

    if-nez v6, :cond_6

    goto :goto_3

    .line 14
    :cond_6
    invoke-static {p0, v5}, Lcom/kousei/framework/y;->c([Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_3

    .line 15
    :cond_7
    array-length v5, p0

    move v6, v1

    :goto_2
    if-ge v6, v5, :cond_9

    aget-object v8, p0, v6

    .line 16
    invoke-static {p1, p2, v0, v8, p3}, Lcom/kousei/framework/y;->i(ILcom/kousei/framework/v;Lcom/kousei/framework/w;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v8, :cond_8

    move v1, v7

    goto :goto_3

    :cond_8
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 17
    :catchall_2
    :cond_9
    :goto_3
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 18
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    return v1

    :catchall_3
    move-exception p0

    .line 19
    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    .line 20
    invoke-static {v3, v4}, Landroid/os/Binder;->restoreCallingIdentity(J)V

    .line 21
    throw p0

    :cond_a
    :goto_4
    return v1
.end method
