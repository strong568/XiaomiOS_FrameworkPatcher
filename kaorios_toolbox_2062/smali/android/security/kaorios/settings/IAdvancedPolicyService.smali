.class public interface abstract Landroid/security/kaorios/settings/IAdvancedPolicyService;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Landroid/os/IInterface;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroid/security/kaorios/settings/IAdvancedPolicyService$Stub;
    }
.end annotation


# static fields
.field public static final DESCRIPTOR:Ljava/lang/String; = "android.security.kaorios.settings.IAdvancedPolicyService"

.field public static final TRANSACTION_evaluateSetting:I = 0x1

.field public static final TRANSACTION_getRuntimeStatus:I = 0x2


# virtual methods
.method public abstract evaluateSetting(ILjava/lang/String;Ljava/lang/String;)Landroid/security/kaorios/settings/SettingDecisionParcel;
.end method

.method public abstract getRuntimeStatus()Landroid/security/kaorios/settings/AdvancedPolicyRuntimeStatus;
.end method
