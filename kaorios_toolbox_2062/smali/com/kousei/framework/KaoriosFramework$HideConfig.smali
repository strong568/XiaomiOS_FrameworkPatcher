.class public Lcom/kousei/framework/KaoriosFramework$HideConfig;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/kousei/framework/KaoriosFramework;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HideConfig"
.end annotation


# instance fields
.field public final hideApp:Z

.field public final hideDev:Z


# direct methods
.method public constructor <init>(ZZ)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Lcom/kousei/framework/KaoriosFramework$HideConfig;->hideDev:Z

    .line 5
    .line 6
    iput-boolean p2, p0, Lcom/kousei/framework/KaoriosFramework$HideConfig;->hideApp:Z

    .line 7
    .line 8
    return-void
.end method
