.class public final Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public final enabled:Z

.field public final generationToken:Ljava/lang/String;

.field public final serviceReady:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus$1;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus$1;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>(ZZLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p1, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->serviceReady:Z

    .line 5
    .line 6
    iput-boolean p2, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->enabled:Z

    .line 7
    .line 8
    iput-object p3, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->generationToken:Ljava/lang/String;

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public describeContents()I
    .locals 0

    .line 1
    const/4 p0, 0x0

    .line 2
    return p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 0

    .line 1
    iget-boolean p2, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->serviceReady:Z

    .line 2
    .line 3
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    .line 5
    .line 6
    iget-boolean p2, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->enabled:Z

    .line 7
    .line 8
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 9
    .line 10
    .line 11
    iget-object p0, p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;->generationToken:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
