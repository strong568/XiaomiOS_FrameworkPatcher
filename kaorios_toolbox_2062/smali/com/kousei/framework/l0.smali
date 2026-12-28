.class public final Lcom/kousei/framework/l0;
.super Landroid/database/ContentObserver;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# instance fields
.field public final synthetic a:Landroid/content/ContentResolver;

.field public final synthetic b:Lcom/kousei/framework/o0;


# direct methods
.method public constructor <init>(Lcom/kousei/framework/o0;Landroid/os/Handler;Landroid/content/ContentResolver;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/kousei/framework/l0;->b:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    iput-object p3, p0, Lcom/kousei/framework/l0;->a:Landroid/content/ContentResolver;

    .line 4
    .line 5
    invoke-direct {p0, p2}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final onChange(ZLandroid/net/Uri;)V
    .locals 1

    .line 1
    iget-object p1, p0, Lcom/kousei/framework/l0;->b:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    iget-object v0, p0, Lcom/kousei/framework/l0;->a:Landroid/content/ContentResolver;

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Lcom/kousei/framework/o0;->n(Landroid/content/ContentResolver;)V

    .line 6
    .line 7
    .line 8
    new-instance p1, Ljava/lang/StringBuilder;

    .line 9
    .line 10
    const-string v0, "TrickyStore settings changed ("

    .line 11
    .line 12
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    const-string v0, "), reloaded"

    .line 19
    .line 20
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    const-string v0, "TrickyStoreSettings"

    .line 28
    .line 29
    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    .line 31
    .line 32
    iget-object p1, p0, Lcom/kousei/framework/l0;->b:Lcom/kousei/framework/o0;

    .line 33
    .line 34
    iget-boolean p1, p1, Lcom/kousei/framework/o0;->c:Z

    .line 35
    .line 36
    if-eqz p1, :cond_0

    .line 37
    .line 38
    :try_start_0
    iget-object p1, p0, Lcom/kousei/framework/l0;->b:Lcom/kousei/framework/o0;

    .line 39
    .line 40
    invoke-static {p1, p2}, Lcom/kousei/framework/o0;->a(Lcom/kousei/framework/o0;Landroid/net/Uri;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p1

    .line 45
    const-string p2, "handleForceStop failed"

    .line 46
    .line 47
    invoke-static {v0, p2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 48
    .line 49
    .line 50
    :cond_0
    :goto_0
    iget-object p0, p0, Lcom/kousei/framework/l0;->b:Lcom/kousei/framework/o0;

    .line 51
    .line 52
    iget-object p0, p0, Lcom/kousei/framework/o0;->a:Lcom/kousei/framework/m0;

    .line 53
    .line 54
    if-eqz p0, :cond_1

    .line 55
    .line 56
    :try_start_1
    invoke-interface {p0}, Lcom/kousei/framework/m0;->a()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 57
    .line 58
    .line 59
    goto :goto_1

    .line 60
    :catchall_1
    move-exception p0

    .line 61
    const-string p1, "onSettingsChanged listener failed"

    .line 62
    .line 63
    invoke-static {v0, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 64
    .line 65
    .line 66
    :cond_1
    :goto_1
    return-void
.end method
