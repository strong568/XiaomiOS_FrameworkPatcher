.class public final Lcom/kousei/framework/b;
.super Landroid/database/ContentObserver;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# instance fields
.field public final synthetic a:Landroid/content/ContentResolver;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .locals 0

    .line 1
    iput-object p2, p0, Lcom/kousei/framework/b;->a:Landroid/content/ContentResolver;

    .line 2
    .line 3
    invoke-direct {p0, p1}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onChange(Z)V
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/kousei/framework/b;->a:Landroid/content/ContentResolver;

    .line 2
    .line 3
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->refreshConfiguration(Landroid/content/ContentResolver;)Lcom/kousei/framework/d;

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public final onChange(ZLandroid/net/Uri;)V
    .locals 0

    .line 7
    iget-object p0, p0, Lcom/kousei/framework/b;->a:Landroid/content/ContentResolver;

    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->refreshConfiguration(Landroid/content/ContentResolver;)Lcom/kousei/framework/d;

    return-void
.end method
