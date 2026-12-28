.class public final Lcom/kousei/framework/i0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/Parcelable$Creator;


# instance fields
.field public final a:Landroid/content/pm/Signature;


# direct methods
.method public constructor <init>(Landroid/content/pm/Signature;)V
    .locals 1

    .line 1
    sget-object v0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    iput-object p1, p0, Lcom/kousei/framework/i0;->a:Landroid/content/pm/Signature;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .locals 3

    .line 1
    sget-object v0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2
    .line 3
    invoke-interface {v0, p1}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    check-cast p1, Landroid/content/pm/PackageInfo;

    .line 8
    .line 9
    const-string v0, "android"

    .line 10
    .line 11
    iget-object v1, p1, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    .line 20
    .line 21
    iget-object p0, p0, Lcom/kousei/framework/i0;->a:Landroid/content/pm/Signature;

    .line 22
    .line 23
    const/4 v1, 0x0

    .line 24
    if-eqz v0, :cond_0

    .line 25
    .line 26
    array-length v2, v0

    .line 27
    if-lez v2, :cond_0

    .line 28
    .line 29
    aput-object p0, v0, v1

    .line 30
    .line 31
    :cond_0
    iget-object v0, p1, Landroid/content/pm/PackageInfo;->signingInfo:Landroid/content/pm/SigningInfo;

    .line 32
    .line 33
    if-eqz v0, :cond_1

    .line 34
    .line 35
    invoke-virtual {v0}, Landroid/content/pm/SigningInfo;->getApkContentsSigners()[Landroid/content/pm/Signature;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    if-eqz v0, :cond_1

    .line 40
    .line 41
    array-length v2, v0

    .line 42
    if-lez v2, :cond_1

    .line 43
    .line 44
    aput-object p0, v0, v1

    .line 45
    .line 46
    :cond_1
    return-object p1
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .locals 0

    .line 1
    sget-object p0, Landroid/content/pm/PackageInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    .line 2
    .line 3
    invoke-interface {p0, p1}, Landroid/os/Parcelable$Creator;->newArray(I)[Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object p0

    .line 7
    check-cast p0, [Landroid/content/pm/PackageInfo;

    .line 8
    .line 9
    return-object p0
.end method
