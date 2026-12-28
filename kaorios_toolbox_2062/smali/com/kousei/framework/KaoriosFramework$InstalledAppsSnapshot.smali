.class public final Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kousei/framework/KaoriosFramework;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InstalledAppsSnapshot"
.end annotation


# instance fields
.field public final generatedAtMillis:J

.field public final systemApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;",
            ">;"
        }
    .end annotation
.end field

.field public final userApps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/util/List;Ljava/util/List;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;",
            ">;",
            "Ljava/util/List<",
            "Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;",
            ">;J)V"
        }
    .end annotation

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
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 8
    .line 9
    :goto_0
    iput-object p1, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;->userApps:Ljava/util/List;

    .line 10
    .line 11
    if-eqz p2, :cond_1

    .line 12
    .line 13
    goto :goto_1

    .line 14
    :cond_1
    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 15
    .line 16
    :goto_1
    iput-object p2, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;->systemApps:Ljava/util/List;

    .line 17
    .line 18
    iput-wide p3, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;->generatedAtMillis:J

    .line 19
    .line 20
    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/List;Ljava/util/List;JI)V
    .locals 0

    .line 21
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;-><init>(Ljava/util/List;Ljava/util/List;J)V

    return-void
.end method

.method public static empty()Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;
    .locals 4

    .line 1
    new-instance v0, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;

    .line 2
    .line 3
    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    .line 4
    .line 5
    const-wide/16 v2, 0x0

    .line 6
    .line 7
    invoke-direct {v0, v1, v1, v2, v3}, Lcom/kousei/framework/KaoriosFramework$InstalledAppsSnapshot;-><init>(Ljava/util/List;Ljava/util/List;J)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method
