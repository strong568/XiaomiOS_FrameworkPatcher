.class public final Landroid/security/kaorios/settings/AdvancedPolicySnapshot;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final EMPTY:Landroid/security/kaorios/settings/AdvancedPolicySnapshot;


# instance fields
.field public final enabled:Z

.field public final generationToken:Ljava/lang/String;

.field public final hmaPolicy:Lcom/kousei/framework/v;

.field public final legacyHideCallers:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final managerPackage:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 2
    .line 3
    sget-object v2, Lcom/kousei/framework/v;->h:Lcom/kousei/framework/v;

    .line 4
    .line 5
    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 6
    .line 7
    const-wide v4, -0xc6b407f661e1L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    invoke-static {v4, v5}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v4

    .line 16
    const-wide v5, -0xc6b607f661e1L

    .line 17
    .line 18
    .line 19
    .line 20
    .line 21
    invoke-static {v5, v6}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v5

    .line 25
    const/4 v1, 0x0

    .line 26
    invoke-direct/range {v0 .. v5}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;-><init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->EMPTY:Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 30
    .line 31
    return-void
.end method

.method public constructor <init>(ZLcom/kousei/framework/v;Ljava/lang/String;)V
    .locals 6

    .line 60
    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    const-wide v0, -0xc76c07f661e1L

    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;-><init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ZLcom/kousei/framework/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 59
    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;-><init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lcom/kousei/framework/v;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->enabled:Z

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    sget-object p2, Lcom/kousei/framework/v;->h:Lcom/kousei/framework/v;

    .line 10
    .line 11
    :goto_0
    iput-object p2, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->hmaPolicy:Lcom/kousei/framework/v;

    .line 12
    .line 13
    if-eqz p3, :cond_1

    .line 14
    .line 15
    invoke-static {p3}, Ljava/util/Set;->copyOf(Ljava/util/Collection;)Ljava/util/Set;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    goto :goto_1

    .line 20
    :cond_1
    sget-object p1, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    .line 21
    .line 22
    :goto_1
    iput-object p1, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->legacyHideCallers:Ljava/util/Set;

    .line 23
    .line 24
    if-eqz p4, :cond_2

    .line 25
    .line 26
    goto :goto_2

    .line 27
    :cond_2
    const-wide p1, -0xc74107f661e1L

    .line 28
    .line 29
    .line 30
    .line 31
    .line 32
    invoke-static {p1, p2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object p4

    .line 36
    :goto_2
    iput-object p4, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->generationToken:Ljava/lang/String;

    .line 37
    .line 38
    if-eqz p5, :cond_3

    .line 39
    .line 40
    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    .line 41
    .line 42
    .line 43
    move-result p1

    .line 44
    if-nez p1, :cond_3

    .line 45
    .line 46
    goto :goto_3

    .line 47
    :cond_3
    const-wide p1, -0xc74307f661e1L

    .line 48
    .line 49
    .line 50
    .line 51
    .line 52
    invoke-static {p1, p2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object p5

    .line 56
    :goto_3
    iput-object p5, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->managerPackage:Ljava/lang/String;

    .line 57
    .line 58
    return-void
.end method

.method public static disabled(Ljava/lang/String;)Landroid/security/kaorios/settings/AdvancedPolicySnapshot;
    .locals 2

    .line 1
    const-wide v0, -0xc77b07f661e1L

    .line 2
    .line 3
    .line 4
    .line 5
    .line 6
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    invoke-static {p0, v0}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->disabled(Ljava/lang/String;Ljava/lang/String;)Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    return-object p0
.end method

.method public static disabled(Ljava/lang/String;Ljava/lang/String;)Landroid/security/kaorios/settings/AdvancedPolicySnapshot;
    .locals 6

    .line 15
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;

    sget-object v2, Lcom/kousei/framework/v;->h:Lcom/kousei/framework/v;

    sget-object v3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    const/4 v1, 0x0

    move-object v4, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v5}, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;-><init>(ZLcom/kousei/framework/v;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public getGeneration()J
    .locals 2

    .line 1
    :try_start_0
    iget-object p0, p0, Landroid/security/kaorios/settings/AdvancedPolicySnapshot;->generationToken:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 4
    .line 5
    .line 6
    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    return-wide v0

    .line 8
    :catchall_0
    const-wide/16 v0, 0x0

    .line 9
    .line 10
    return-wide v0
.end method
