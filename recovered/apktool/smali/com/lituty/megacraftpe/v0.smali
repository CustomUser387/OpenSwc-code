.class public final synthetic Lcom/lituty/megacraftpe/v0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/C0;

.field public final synthetic b:J

.field public final synthetic c:J

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I

.field public final synthetic f:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/C0;JJLjava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/v0;->a:Lcom/lituty/megacraftpe/C0;

    .line 5
    .line 6
    iput-wide p2, p0, Lcom/lituty/megacraftpe/v0;->b:J

    .line 7
    .line 8
    iput-wide p4, p0, Lcom/lituty/megacraftpe/v0;->c:J

    .line 9
    .line 10
    iput-object p6, p0, Lcom/lituty/megacraftpe/v0;->d:Ljava/lang/String;

    .line 11
    .line 12
    iput p7, p0, Lcom/lituty/megacraftpe/v0;->e:I

    .line 13
    .line 14
    iput-object p8, p0, Lcom/lituty/megacraftpe/v0;->f:Ljava/lang/String;

    .line 15
    .line 16
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/v0;->a:Lcom/lituty/megacraftpe/C0;

    .line 2
    .line 3
    iget-wide v1, p0, Lcom/lituty/megacraftpe/v0;->b:J

    .line 4
    .line 5
    iget-wide v3, p0, Lcom/lituty/megacraftpe/v0;->c:J

    .line 6
    .line 7
    iget-object v5, p0, Lcom/lituty/megacraftpe/v0;->d:Ljava/lang/String;

    .line 8
    .line 9
    iget v6, p0, Lcom/lituty/megacraftpe/v0;->e:I

    .line 10
    .line 11
    iget-object v7, p0, Lcom/lituty/megacraftpe/v0;->f:Ljava/lang/String;

    .line 12
    .line 13
    invoke-static/range {v0 .. v7}, Lcom/lituty/megacraftpe/C0;->a(Lcom/lituty/megacraftpe/C0;JJLjava/lang/String;ILjava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
