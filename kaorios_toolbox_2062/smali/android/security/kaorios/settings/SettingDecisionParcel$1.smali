.class Landroid/security/kaorios/settings/SettingDecisionParcel$1;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroid/security/kaorios/settings/SettingDecisionParcel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroid/security/kaorios/settings/SettingDecisionParcel;",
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
.method public createFromParcel(Landroid/os/Parcel;)Landroid/security/kaorios/settings/SettingDecisionParcel;
    .locals 0

    .line 1
    new-instance p0, Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Landroid/security/kaorios/settings/SettingDecisionParcel;-><init>(Landroid/os/Parcel;)V

    .line 4
    .line 5
    .line 6
    return-object p0
.end method

.method public bridge synthetic createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 0

    .line 7
    invoke-virtual {p0, p1}, Landroid/security/kaorios/settings/SettingDecisionParcel$1;->createFromParcel(Landroid/os/Parcel;)Landroid/security/kaorios/settings/SettingDecisionParcel;

    move-result-object p0

    return-object p0
.end method

.method public newArray(I)[Landroid/security/kaorios/settings/SettingDecisionParcel;
    .locals 0

    .line 6
    new-array p0, p1, [Landroid/security/kaorios/settings/SettingDecisionParcel;

    return-object p0
.end method

.method public bridge synthetic newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0, p1}, Landroid/security/kaorios/settings/SettingDecisionParcel$1;->newArray(I)[Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method
