.class Lcom/lituty/megacraftpe/l0;
.super Landroid/widget/EditText;
.source "Source"


# instance fields
.field final synthetic a:Lcom/lituty/megacraftpe/MainActivity;


# direct methods
.method constructor <init>(Lcom/lituty/megacraftpe/MainActivity;Landroid/content/Context;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    invoke-direct {p0, p2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/widget/EditText;->onCreateInputConnection(Landroid/view/inputmethod/EditorInfo;)Landroid/view/inputmethod/InputConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    iget-object v0, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 8
    .line 9
    invoke-static {v0}, Lcom/lituty/megacraftpe/MainActivity;->y(Lcom/lituty/megacraftpe/MainActivity;)Lcom/lituty/megacraftpe/x;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    iget-object v0, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 16
    .line 17
    invoke-static {v0}, Lcom/lituty/megacraftpe/MainActivity;->y(Lcom/lituty/megacraftpe/MainActivity;)Lcom/lituty/megacraftpe/x;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 22
    .line 23
    .line 24
    :cond_0
    return-object p1
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 1

    .line 1
    const/4 v0, 0x4

    .line 2
    if-ne p1, v0, :cond_0

    .line 3
    .line 4
    iget-object p1, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 5
    .line 6
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->B(Lcom/lituty/megacraftpe/MainActivity;Landroid/view/KeyEvent;)Z

    .line 7
    .line 8
    .line 9
    move-result p1

    .line 10
    return p1

    .line 11
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/EditText;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    .line 12
    .line 13
    .line 14
    move-result p1

    .line 15
    return p1
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    .line 1
    const/4 p1, 0x0

    .line 2
    return p1
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/widget/EditText;->onWindowFocusChanged(Z)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 5
    .line 6
    invoke-static {v0}, Lcom/lituty/megacraftpe/MainActivity;->z(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 7
    .line 8
    .line 9
    if-eqz p1, :cond_1

    .line 10
    .line 11
    iget-object p1, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 12
    .line 13
    invoke-static {p1}, Lcom/lituty/megacraftpe/MainActivity;->y(Lcom/lituty/megacraftpe/MainActivity;)Lcom/lituty/megacraftpe/x;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    if-eqz p1, :cond_0

    .line 18
    .line 19
    iget-object p1, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 20
    .line 21
    invoke-static {p1}, Lcom/lituty/megacraftpe/MainActivity;->y(Lcom/lituty/megacraftpe/MainActivity;)Lcom/lituty/megacraftpe/x;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/x;->q()V

    .line 26
    .line 27
    .line 28
    :cond_0
    iget-object p1, p0, Lcom/lituty/megacraftpe/l0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 29
    .line 30
    invoke-static {p1}, Lcom/lituty/megacraftpe/MainActivity;->A(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 31
    .line 32
    .line 33
    :cond_1
    return-void
.end method
