.class public final Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kousei/framework/KaoriosFramework;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "InstalledAppEntry"
.end annotation


# instance fields
.field public final appLabel:Ljava/lang/String;

.field public final isSystemApp:Z

.field public final packageName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 2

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
    const-wide v0, -0xce7f07f661e1L

    .line 8
    .line 9
    .line 10
    .line 11
    .line 12
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    :goto_0
    iput-object p1, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;->packageName:Ljava/lang/String;

    .line 17
    .line 18
    if-eqz p2, :cond_1

    .line 19
    .line 20
    goto :goto_1

    .line 21
    :cond_1
    move-object p2, p1

    .line 22
    :goto_1
    iput-object p2, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;->appLabel:Ljava/lang/String;

    .line 23
    .line 24
    iput-boolean p3, p0, Lcom/kousei/framework/KaoriosFramework$InstalledAppEntry;->isSystemApp:Z

    .line 25
    .line 26
    return-void
.end method
