.class Lcom/lituty/megacraftpe/m0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Landroid/text/TextWatcher;


# instance fields
.field final synthetic a:Lcom/lituty/megacraftpe/MainActivity;


# direct methods
.method constructor <init>(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/m0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 1
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 1
    iget-object p2, p0, Lcom/lituty/megacraftpe/m0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 2
    .line 3
    invoke-static {p2}, Lcom/lituty/megacraftpe/MainActivity;->C(Lcom/lituty/megacraftpe/MainActivity;)Z

    .line 4
    .line 5
    .line 6
    move-result p2

    .line 7
    if-nez p2, :cond_0

    .line 8
    .line 9
    iget-object p2, p0, Lcom/lituty/megacraftpe/m0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 10
    .line 11
    invoke-static {p2}, Lcom/lituty/megacraftpe/MainActivity;->D(Lcom/lituty/megacraftpe/MainActivity;)Z

    .line 12
    .line 13
    .line 14
    move-result p2

    .line 15
    if-eqz p2, :cond_0

    .line 16
    .line 17
    iget-object p2, p0, Lcom/lituty/megacraftpe/m0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 18
    .line 19
    invoke-static {p2}, Lcom/lituty/megacraftpe/MainActivity;->E(Lcom/lituty/megacraftpe/MainActivity;)Z

    .line 20
    .line 21
    .line 22
    move-result p2

    .line 23
    if-nez p2, :cond_0

    .line 24
    .line 25
    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    iget-object p2, p0, Lcom/lituty/megacraftpe/m0;->a:Lcom/lituty/megacraftpe/MainActivity;

    .line 30
    .line 31
    invoke-static {p2}, Lcom/lituty/megacraftpe/MainActivity;->F(Lcom/lituty/megacraftpe/MainActivity;)I

    .line 32
    .line 33
    .line 34
    move-result p2

    .line 35
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnTextChanged(Ljava/lang/String;I)V

    .line 36
    .line 37
    .line 38
    :cond_0
    return-void
.end method
