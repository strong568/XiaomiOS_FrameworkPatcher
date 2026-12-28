.class public final Landroid/security/kaorios/settings/SettingDecisionParcel;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/Parcelable;


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroid/security/kaorios/settings/SettingDecisionParcel;",
            ">;"
        }
    .end annotation
.end field

.field public static final REMOVE:Landroid/security/kaorios/settings/SettingDecisionParcel;

.field public static final STOCK:Landroid/security/kaorios/settings/SettingDecisionParcel;

.field public static final TYPE_REMOVE:I = 0x2

.field public static final TYPE_STOCK:I = 0x0

.field public static final TYPE_VALUE:I = 0x1


# instance fields
.field public final type:I

.field public final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x0

    .line 5
    invoke-direct {v0, v1, v2}, Landroid/security/kaorios/settings/SettingDecisionParcel;-><init>(ILjava/lang/String;)V

    .line 6
    .line 7
    .line 8
    sput-object v0, Landroid/security/kaorios/settings/SettingDecisionParcel;->STOCK:Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 9
    .line 10
    new-instance v0, Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 11
    .line 12
    const/4 v1, 0x2

    .line 13
    invoke-direct {v0, v1, v2}, Landroid/security/kaorios/settings/SettingDecisionParcel;-><init>(ILjava/lang/String;)V

    .line 14
    .line 15
    .line 16
    sput-object v0, Landroid/security/kaorios/settings/SettingDecisionParcel;->REMOVE:Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 17
    .line 18
    new-instance v0, Landroid/security/kaorios/settings/SettingDecisionParcel$1;

    .line 19
    .line 20
    invoke-direct {v0}, Landroid/security/kaorios/settings/SettingDecisionParcel$1;-><init>()V

    .line 21
    .line 22
    .line 23
    sput-object v0, Landroid/security/kaorios/settings/SettingDecisionParcel;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 24
    .line 25
    return-void
.end method

.method public constructor <init>(ILjava/lang/String;)V
    .locals 0

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->type:I

    .line 19
    iput-object p2, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->value:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    iput v0, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->type:I

    .line 9
    .line 10
    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    iput-object p1, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->value:Ljava/lang/String;

    .line 15
    .line 16
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Landroid/security/kaorios/settings/SettingDecisionParcel;
    .locals 2

    .line 1
    new-instance v0, Landroid/security/kaorios/settings/SettingDecisionParcel;

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-direct {v0, v1, p0}, Landroid/security/kaorios/settings/SettingDecisionParcel;-><init>(ILjava/lang/String;)V

    .line 5
    .line 6
    .line 7
    return-object v0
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
    iget p2, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->type:I

    .line 2
    .line 3
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    .line 4
    .line 5
    .line 6
    iget-object p0, p0, Landroid/security/kaorios/settings/SettingDecisionParcel;->value:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    return-void
.end method
