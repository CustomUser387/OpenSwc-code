.class final Lcom/lituty/megacraftpe/F;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/view/Window;

.field private final b:Z

.field private c:Landroid/view/WindowInsetsController;

.field private d:I

.field private e:Z

.field private final f:Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;


# direct methods
.method constructor <init>(Landroid/view/Window;Ljava/lang/Runnable;Z)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/F;->a:Landroid/view/Window;

    .line 5
    .line 6
    iput-boolean p3, p0, Lcom/lituty/megacraftpe/F;->b:Z

    .line 7
    .line 8
    new-instance p1, Lcom/lituty/megacraftpe/E;

    .line 9
    .line 10
    invoke-direct {p1, p0, p2}, Lcom/lituty/megacraftpe/E;-><init>(Lcom/lituty/megacraftpe/F;Ljava/lang/Runnable;)V

    .line 11
    .line 12
    .line 13
    iput-object p1, p0, Lcom/lituty/megacraftpe/F;->f:Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    .line 14
    .line 15
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/F;Ljava/lang/Runnable;Landroid/view/WindowInsetsController;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/F;->f(Ljava/lang/Runnable;Landroid/view/WindowInsetsController;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic f(Ljava/lang/Runnable;Landroid/view/WindowInsetsController;I)V
    .locals 0

    .line 1
    invoke-static {}, La/C;->a()I

    .line 2
    .line 3
    .line 4
    move-result p2

    .line 5
    and-int/2addr p2, p3

    .line 6
    iget p3, p0, Lcom/lituty/megacraftpe/F;->d:I

    .line 7
    .line 8
    xor-int/lit8 p3, p3, -0x1

    .line 9
    .line 10
    and-int/2addr p3, p2

    .line 11
    if-eqz p3, :cond_0

    .line 12
    .line 13
    const/4 p3, 0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    const/4 p3, 0x0

    .line 16
    :goto_0
    iput p2, p0, Lcom/lituty/megacraftpe/F;->d:I

    .line 17
    .line 18
    if-eqz p3, :cond_1

    .line 19
    .line 20
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 21
    .line 22
    .line 23
    :cond_1
    return-void
.end method

.method static h(Landroid/view/WindowInsets;)I
    .locals 4

    .line 1
    invoke-static {}, La/y;->a()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    invoke-static {}, La/z;->a()I

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    invoke-static {p0, v0}, La/s;->a(Landroid/view/WindowInsets;I)Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    const/4 v3, 0x0

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    goto :goto_0

    .line 17
    :cond_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    invoke-static {p0, v1}, La/s;->a(Landroid/view/WindowInsets;I)Z

    .line 19
    .line 20
    .line 21
    move-result p0

    .line 22
    if-eqz p0, :cond_1

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_1
    const/4 v1, 0x0

    .line 26
    :goto_1
    or-int p0, v0, v1

    .line 27
    .line 28
    return p0
.end method


# virtual methods
.method b()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v1, p0, Lcom/lituty/megacraftpe/F;->f:Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    .line 6
    .line 7
    invoke-static {v0, v1}, La/E;->a(Landroid/view/WindowInsetsController;Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V

    .line 8
    .line 9
    .line 10
    :cond_0
    const/4 v0, 0x0

    .line 11
    iput-object v0, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/lituty/megacraftpe/F;->d:I

    .line 15
    .line 16
    return-void
.end method

.method c(I)I
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    goto :goto_0

    .line 7
    :cond_0
    iget v0, p0, Lcom/lituty/megacraftpe/F;->d:I

    .line 8
    .line 9
    and-int/2addr p1, v0

    .line 10
    :goto_0
    return p1
.end method

.method d()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/F;->a:Landroid/view/Window;

    .line 2
    .line 3
    invoke-static {v0}, La/u;->a(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object v1, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 11
    .line 12
    if-eq v1, v0, :cond_1

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/F;->b()V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/F;->e:Z

    .line 21
    .line 22
    iget-object v1, p0, Lcom/lituty/megacraftpe/F;->f:Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;

    .line 23
    .line 24
    invoke-static {v0, v1}, La/A;->a(Landroid/view/WindowInsetsController;Landroid/view/WindowInsetsController$OnControllableInsetsChangedListener;)V

    .line 25
    .line 26
    .line 27
    :cond_1
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/F;->e:Z

    .line 28
    .line 29
    if-eqz v1, :cond_2

    .line 30
    .line 31
    return-void

    .line 32
    :cond_2
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/F;->b:Z

    .line 33
    .line 34
    const/4 v2, 0x1

    .line 35
    if-eqz v1, :cond_3

    .line 36
    .line 37
    const/4 v1, 0x1

    .line 38
    goto :goto_0

    .line 39
    :cond_3
    const/4 v1, 0x2

    .line 40
    :goto_0
    invoke-static {v0, v1}, La/B;->a(Landroid/view/WindowInsetsController;I)V

    .line 41
    .line 42
    .line 43
    iput-boolean v2, p0, Lcom/lituty/megacraftpe/F;->e:Z

    .line 44
    .line 45
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/F;->b:Z

    .line 46
    .line 47
    if-eqz v1, :cond_4

    .line 48
    .line 49
    invoke-static {}, La/y;->a()I

    .line 50
    .line 51
    .line 52
    move-result v1

    .line 53
    invoke-static {}, La/z;->a()I

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    or-int/2addr v1, v2

    .line 58
    goto :goto_1

    .line 59
    :cond_4
    invoke-static {}, La/C;->a()I

    .line 60
    .line 61
    .line 62
    move-result v1

    .line 63
    :goto_1
    invoke-static {v0, v1}, La/D;->a(Landroid/view/WindowInsetsController;I)V

    .line 64
    .line 65
    .line 66
    return-void
.end method

.method e()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/F;->e:Z

    .line 3
    .line 4
    return-void
.end method

.method g(I)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/F;->c:Landroid/view/WindowInsetsController;

    .line 2
    .line 3
    invoke-static {v0, p1}, La/v;->a(Landroid/view/WindowInsetsController;I)V

    .line 4
    .line 5
    .line 6
    return-void
.end method
