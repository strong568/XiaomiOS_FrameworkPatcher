.class Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus$1;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public createFromParcel(Landroid/os/Parcel;)Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
    .locals 4

    .line 1
    new-instance p0, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    .line 2
    .line 3
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/4 v2, 0x1

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    move v0, v2

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    move v0, v1

    .line 14
    :goto_0
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    move v1, v2

    .line 21
    :cond_1
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-direct {p0, v0, v1, p1}, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;-><init>(ZZLjava/lang/String;)V

    .line 26
    .line 27
    .line 28
    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 29
    invoke-virtual {p0, p1}, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus$1;->createFromParcel(Landroid/os/Parcel;)Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
    .locals 0

    .line 6
    new-array p0, p1, [Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus$1;->newArray(I)[Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
