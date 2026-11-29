.class abstract Lcom/lituty/megacraftpe/w;
.super Ljava/lang/Object;
.source "Source"


# direct methods
.method static a(Landroid/view/Window;Landroid/widget/EditText;)V
    .locals 0

    .line 1
    invoke-static {p1}, La/t;->a(Landroid/widget/EditText;)Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    invoke-static {p0}, La/u;->a(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    :cond_0
    if-eqz p1, :cond_1

    .line 12
    .line 13
    invoke-static {}, La/p;->a()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    invoke-static {p1, p0}, La/v;->a(Landroid/view/WindowInsetsController;I)V

    .line 18
    .line 19
    .line 20
    :cond_1
    return-void
.end method
