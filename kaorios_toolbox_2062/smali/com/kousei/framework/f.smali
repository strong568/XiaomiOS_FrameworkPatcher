.class public final Lcom/kousei/framework/f;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final c:Lcom/kousei/framework/f;

.field public static final d:Lcom/kousei/framework/f;


# instance fields
.field public final a:Lcom/kousei/framework/e;

.field public final b:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/kousei/framework/f;

    .line 2
    .line 3
    sget-object v1, Lcom/kousei/framework/e;->a:Lcom/kousei/framework/e;

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lcom/kousei/framework/f;-><init>(Lcom/kousei/framework/e;Ljava/lang/String;)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/kousei/framework/f;->c:Lcom/kousei/framework/f;

    .line 10
    .line 11
    new-instance v0, Lcom/kousei/framework/f;

    .line 12
    .line 13
    sget-object v1, Lcom/kousei/framework/e;->c:Lcom/kousei/framework/e;

    .line 14
    .line 15
    invoke-direct {v0, v1, v2}, Lcom/kousei/framework/f;-><init>(Lcom/kousei/framework/e;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    sput-object v0, Lcom/kousei/framework/f;->d:Lcom/kousei/framework/f;

    .line 19
    .line 20
    return-void
.end method

.method public constructor <init>(Lcom/kousei/framework/e;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/kousei/framework/f;->a:Lcom/kousei/framework/e;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/kousei/framework/f;->b:Ljava/lang/String;

    .line 7
    .line 8
    return-void
.end method
