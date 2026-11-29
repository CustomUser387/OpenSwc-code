.class public final synthetic Lcom/lituty/megacraftpe/j0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Lcom/lituty/megacraftpe/h;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/MainActivity;

.field public final synthetic b:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/MainActivity;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/j0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/j0;->b:Landroid/net/Uri;

    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final a()Ljava/io/InputStream;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/j0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/j0;->b:Landroid/net/Uri;

    .line 4
    .line 5
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/MainActivity;->i(Lcom/lituty/megacraftpe/MainActivity;Landroid/net/Uri;)Ljava/io/InputStream;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    return-object v0
.end method
