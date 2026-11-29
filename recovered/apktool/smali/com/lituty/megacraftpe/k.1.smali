.class final Lcom/lituty/megacraftpe/k;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/view/WindowManager;

.field private final b:Landroid/view/View;

.field private final c:Landroid/widget/EditText;

.field private final d:Landroid/widget/FrameLayout$LayoutParams;

.field private e:Landroid/view/ViewGroup;


# direct methods
.method constructor <init>(Landroid/view/WindowManager;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/FrameLayout$LayoutParams;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/k;->a:Landroid/view/WindowManager;

    .line 5
    .line 6
    iput-object p2, p0, Lcom/lituty/megacraftpe/k;->b:Landroid/view/View;

    .line 7
    .line 8
    iput-object p3, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 9
    .line 10
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    .line 11
    .line 12
    invoke-direct {p1, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    .line 13
    .line 14
    .line 15
    iput-object p1, p0, Lcom/lituty/megacraftpe/k;->d:Landroid/widget/FrameLayout$LayoutParams;

    .line 16
    .line 17
    return-void
.end method


# virtual methods
.method a(Z)V
    .locals 3

    .line 1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/k;->e:Landroid/view/ViewGroup;

    .line 9
    .line 10
    const/4 v1, 0x0

    .line 11
    iput-object v1, p0, Lcom/lituty/megacraftpe/k;->e:Landroid/view/ViewGroup;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/lituty/megacraftpe/k;->a:Landroid/view/WindowManager;

    .line 14
    .line 15
    iget-object v2, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 16
    .line 17
    invoke-interface {v1, v2}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V

    .line 18
    .line 19
    .line 20
    if-eqz p1, :cond_1

    .line 21
    .line 22
    iget-object p1, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 23
    .line 24
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 25
    .line 26
    iget-object v2, p0, Lcom/lituty/megacraftpe/k;->d:Landroid/widget/FrameLayout$LayoutParams;

    .line 27
    .line 28
    invoke-direct {v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {v0, p1, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 32
    .line 33
    .line 34
    :cond_1
    return-void
.end method

.method b()Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/k;->e:Landroid/view/ViewGroup;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x1

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    const/4 v0, 0x0

    .line 8
    :goto_0
    return v0
.end method

.method c()V
    .locals 7

    .line 1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    iget-object v0, p0, Lcom/lituty/megacraftpe/k;->b:Landroid/view/View;

    .line 8
    .line 9
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    if-nez v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    new-instance v0, Landroid/view/WindowManager$LayoutParams;

    .line 17
    .line 18
    iget-object v1, p0, Lcom/lituty/megacraftpe/k;->d:Landroid/widget/FrameLayout$LayoutParams;

    .line 19
    .line 20
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 21
    .line 22
    iget v3, v1, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 23
    .line 24
    const/16 v5, 0x30

    .line 25
    .line 26
    const/4 v6, -0x3

    .line 27
    const/16 v4, 0x3e8

    .line 28
    .line 29
    move-object v1, v0

    .line 30
    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    .line 31
    .line 32
    .line 33
    iget-object v1, p0, Lcom/lituty/megacraftpe/k;->b:Landroid/view/View;

    .line 34
    .line 35
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 36
    .line 37
    .line 38
    move-result-object v1

    .line 39
    iput-object v1, v0, Landroid/view/WindowManager$LayoutParams;->token:Landroid/os/IBinder;

    .line 40
    .line 41
    const/16 v1, 0x31

    .line 42
    .line 43
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    .line 44
    .line 45
    iget-object v1, p0, Lcom/lituty/megacraftpe/k;->d:Landroid/widget/FrameLayout$LayoutParams;

    .line 46
    .line 47
    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 48
    .line 49
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    .line 50
    .line 51
    const/16 v1, 0x10

    .line 52
    .line 53
    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    .line 54
    .line 55
    iget-object v1, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 56
    .line 57
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    .line 58
    .line 59
    .line 60
    move-result-object v1

    .line 61
    check-cast v1, Landroid/view/ViewGroup;

    .line 62
    .line 63
    iget-object v2, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 64
    .line 65
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 66
    .line 67
    .line 68
    :try_start_0
    iget-object v2, p0, Lcom/lituty/megacraftpe/k;->a:Landroid/view/WindowManager;

    .line 69
    .line 70
    iget-object v3, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 71
    .line 72
    invoke-interface {v2, v3, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 73
    .line 74
    .line 75
    iput-object v1, p0, Lcom/lituty/megacraftpe/k;->e:Landroid/view/ViewGroup;
    :try_end_0
    .catch Landroid/view/WindowManager$BadTokenException; {:try_start_0 .. :try_end_0} :catch_0

    .line 76
    .line 77
    goto :goto_0

    .line 78
    :catch_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/k;->c:Landroid/widget/EditText;

    .line 79
    .line 80
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 81
    .line 82
    iget-object v3, p0, Lcom/lituty/megacraftpe/k;->d:Landroid/widget/FrameLayout$LayoutParams;

    .line 83
    .line 84
    invoke-direct {v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(Landroid/widget/FrameLayout$LayoutParams;)V

    .line 85
    .line 86
    .line 87
    invoke-virtual {v1, v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 88
    .line 89
    .line 90
    :cond_1
    :goto_0
    return-void
.end method
