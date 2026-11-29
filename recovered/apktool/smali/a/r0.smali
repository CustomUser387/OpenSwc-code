.class public final synthetic La/r0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# instance fields
.field public final synthetic a:Lcom/lituty/megacraftpe/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, La/r0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public final onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 1
    iget-object v0, p0, La/r0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    invoke-static {v0, p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->o(Lcom/lituty/megacraftpe/MainActivity;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    return-object p1
.end method
