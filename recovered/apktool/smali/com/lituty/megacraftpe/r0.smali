.class public final synthetic Lcom/lituty/megacraftpe/r0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/u0;

.field public final synthetic b:Lcom/lituty/megacraftpe/t0;

.field public final synthetic c:Landroid/content/ContentResolver;

.field public final synthetic d:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/u0;Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/r0;->a:Lcom/lituty/megacraftpe/u0;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/r0;->b:Lcom/lituty/megacraftpe/t0;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/lituty/megacraftpe/r0;->c:Landroid/content/ContentResolver;

    .line 9
    .line 10
    iput-object p4, p0, Lcom/lituty/megacraftpe/r0;->d:Landroid/net/Uri;

    .line 11
    .line 12
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/r0;->a:Lcom/lituty/megacraftpe/u0;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/r0;->b:Lcom/lituty/megacraftpe/t0;

    .line 4
    .line 5
    iget-object v2, p0, Lcom/lituty/megacraftpe/r0;->c:Landroid/content/ContentResolver;

    .line 6
    .line 7
    iget-object v3, p0, Lcom/lituty/megacraftpe/r0;->d:Landroid/net/Uri;

    .line 8
    .line 9
    invoke-static {v0, v1, v2, v3}, Lcom/lituty/megacraftpe/u0;->b(Lcom/lituty/megacraftpe/u0;Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 10
    .line 11
    .line 12
    return-void
.end method
