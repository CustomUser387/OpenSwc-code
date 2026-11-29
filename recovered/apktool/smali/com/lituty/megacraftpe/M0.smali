.class public final synthetic Lcom/lituty/megacraftpe/M0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/O0;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/M0;->a:Lcom/lituty/megacraftpe/O0;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/M0;->b:Ljava/lang/String;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/lituty/megacraftpe/M0;->c:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/lituty/megacraftpe/M0;->d:Lorg/json/JSONObject;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/M0;->a:Lcom/lituty/megacraftpe/O0;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/M0;->b:Ljava/lang/String;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/lituty/megacraftpe/M0;->c:Ljava/lang/String;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/lituty/megacraftpe/M0;->d:Lorg/json/JSONObject;

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Lcom/lituty/megacraftpe/O0;->a(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
