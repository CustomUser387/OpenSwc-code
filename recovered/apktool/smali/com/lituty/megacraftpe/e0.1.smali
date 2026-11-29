.class public final synthetic Lcom/lituty/megacraftpe/e0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/MainActivity;

.field public final synthetic b:Lcom/lituty/megacraftpe/i;

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/MainActivity;Lcom/lituty/megacraftpe/i;I)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/e0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/e0;->b:Lcom/lituty/megacraftpe/i;

    .line 7
    .line 8
    iput p3, p0, Lcom/lituty/megacraftpe/e0;->c:I

    .line 9
    .line 10
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/e0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/e0;->b:Lcom/lituty/megacraftpe/i;

    .line 4
    .line 5
    iget v2, p0, Lcom/lituty/megacraftpe/e0;->c:I

    .line 6
    .line 7
    invoke-static {v0, v1, v2}, Lcom/lituty/megacraftpe/MainActivity;->e(Lcom/lituty/megacraftpe/MainActivity;Lcom/lituty/megacraftpe/i;I)V

    .line 8
    .line 9
    .line 10
    return-void
.end method
