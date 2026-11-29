.class public final synthetic Lcom/lituty/megacraftpe/g;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/i;

.field public final synthetic b:Ljava/io/File;

.field public final synthetic c:Lorg/json/JSONObject;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/i;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/g;->a:Lcom/lituty/megacraftpe/i;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/g;->b:Ljava/io/File;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/lituty/megacraftpe/g;->c:Lorg/json/JSONObject;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/lituty/megacraftpe/g;->d:Ljava/lang/String;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/g;->a:Lcom/lituty/megacraftpe/i;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/g;->b:Ljava/io/File;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/lituty/megacraftpe/g;->c:Lorg/json/JSONObject;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/lituty/megacraftpe/g;->d:Ljava/lang/String;

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Lcom/lituty/megacraftpe/i;->e(Lcom/lituty/megacraftpe/i;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    return-object v0
.end method
