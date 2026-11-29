.class final Lcom/lituty/megacraftpe/H;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/view/Window;

.field private final b:Z

.field private final c:Z

.field private final d:Z

.field private final e:Z

.field private f:Z

.field private g:Z

.field private h:Z

.field private i:Z

.field private j:Z

.field private k:Z

.field private l:Z

.field private m:I

.field private n:I

.field private o:Z

.field private p:Z

.field private q:Z

.field private r:Lcom/lituty/megacraftpe/F;

.field private final s:Ljava/lang/Runnable;

.field private final t:Ljava/lang/Runnable;

.field private final u:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Landroid/view/Window;Lcom/lituty/megacraftpe/G;)V
    .locals 7

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/4 v0, -0x1

    .line 5
    iput v0, p0, Lcom/lituty/megacraftpe/H;->m:I

    .line 6
    .line 7
    new-instance v0, Lcom/lituty/megacraftpe/z;

    .line 8
    .line 9
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/z;-><init>(Lcom/lituty/megacraftpe/H;)V

    .line 10
    .line 11
    .line 12
    iput-object v0, p0, Lcom/lituty/megacraftpe/H;->s:Ljava/lang/Runnable;

    .line 13
    .line 14
    new-instance v0, Lcom/lituty/megacraftpe/A;

    .line 15
    .line 16
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/A;-><init>(Lcom/lituty/megacraftpe/H;)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lcom/lituty/megacraftpe/H;->t:Ljava/lang/Runnable;

    .line 20
    .line 21
    new-instance v0, Lcom/lituty/megacraftpe/B;

    .line 22
    .line 23
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/B;-><init>(Lcom/lituty/megacraftpe/H;)V

    .line 24
    .line 25
    .line 26
    iput-object v0, p0, Lcom/lituty/megacraftpe/H;->u:Ljava/lang/Runnable;

    .line 27
    .line 28
    iput-object p1, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 29
    .line 30
    sget-object v0, Lcom/lituty/megacraftpe/G;->a:Lcom/lituty/megacraftpe/G;

    .line 31
    .line 32
    const/4 v1, 0x0

    .line 33
    const/4 v2, 0x1

    .line 34
    if-eq p2, v0, :cond_0

    .line 35
    .line 36
    const/4 v0, 0x1

    .line 37
    goto :goto_0

    .line 38
    :cond_0
    const/4 v0, 0x0

    .line 39
    :goto_0
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 40
    .line 41
    sget-object v0, Lcom/lituty/megacraftpe/G;->c:Lcom/lituty/megacraftpe/G;

    .line 42
    .line 43
    if-ne p2, v0, :cond_1

    .line 44
    .line 45
    const/4 v0, 0x1

    .line 46
    goto :goto_1

    .line 47
    :cond_1
    const/4 v0, 0x0

    .line 48
    :goto_1
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 49
    .line 50
    sget-object v3, Lcom/lituty/megacraftpe/G;->e:Lcom/lituty/megacraftpe/G;

    .line 51
    .line 52
    if-ne p2, v3, :cond_2

    .line 53
    .line 54
    const/4 v3, 0x1

    .line 55
    goto :goto_2

    .line 56
    :cond_2
    const/4 v3, 0x0

    .line 57
    :goto_2
    iput-boolean v3, p0, Lcom/lituty/megacraftpe/H;->e:Z

    .line 58
    .line 59
    sget-object v4, Lcom/lituty/megacraftpe/G;->d:Lcom/lituty/megacraftpe/G;

    .line 60
    .line 61
    if-eq p2, v4, :cond_4

    .line 62
    .line 63
    if-eqz v3, :cond_3

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_3
    const/4 p2, 0x0

    .line 67
    goto :goto_4

    .line 68
    :cond_4
    :goto_3
    const/4 p2, 0x1

    .line 69
    :goto_4
    iput-boolean p2, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 70
    .line 71
    if-nez v0, :cond_5

    .line 72
    .line 73
    const v3, 0x20408

    .line 74
    .line 75
    .line 76
    goto :goto_5

    .line 77
    :cond_5
    const v3, 0x20008

    .line 78
    .line 79
    .line 80
    :goto_5
    invoke-virtual {p1, v3}, Landroid/view/Window;->clearFlags(I)V

    .line 81
    .line 82
    .line 83
    const/16 v3, 0x10

    .line 84
    .line 85
    invoke-virtual {p1, v3}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 86
    .line 87
    .line 88
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 89
    .line 90
    const/16 v4, 0x1c

    .line 91
    .line 92
    const/16 v5, 0x1e

    .line 93
    .line 94
    if-lt v3, v4, :cond_7

    .line 95
    .line 96
    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 97
    .line 98
    .line 99
    move-result-object v4

    .line 100
    if-lt v3, v5, :cond_6

    .line 101
    .line 102
    const/4 v6, 0x3

    .line 103
    goto :goto_6

    .line 104
    :cond_6
    const/4 v6, 0x1

    .line 105
    :goto_6
    invoke-static {v4, v6}, La/w;->a(Landroid/view/WindowManager$LayoutParams;I)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {p1, v4}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 109
    .line 110
    .line 111
    :cond_7
    iput-boolean v2, p0, Lcom/lituty/megacraftpe/H;->f:Z

    .line 112
    .line 113
    if-lt v3, v5, :cond_8

    .line 114
    .line 115
    if-nez v0, :cond_8

    .line 116
    .line 117
    invoke-static {p1, v1}, La/x;->a(Landroid/view/Window;Z)V

    .line 118
    .line 119
    .line 120
    new-instance v0, Lcom/lituty/megacraftpe/F;

    .line 121
    .line 122
    new-instance v1, Lcom/lituty/megacraftpe/C;

    .line 123
    .line 124
    invoke-direct {v1, p0}, Lcom/lituty/megacraftpe/C;-><init>(Lcom/lituty/megacraftpe/H;)V

    .line 125
    .line 126
    .line 127
    invoke-direct {v0, p1, v1, p2}, Lcom/lituty/megacraftpe/F;-><init>(Landroid/view/Window;Ljava/lang/Runnable;Z)V

    .line 128
    .line 129
    .line 130
    iput-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 131
    .line 132
    goto :goto_7

    .line 133
    :cond_8
    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 134
    .line 135
    .line 136
    move-result-object p1

    .line 137
    new-instance p2, Lcom/lituty/megacraftpe/D;

    .line 138
    .line 139
    invoke-direct {p2, p0}, Lcom/lituty/megacraftpe/D;-><init>(Lcom/lituty/megacraftpe/H;)V

    .line 140
    .line 141
    .line 142
    invoke-virtual {p1, p2}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 143
    .line 144
    .line 145
    :goto_7
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H;->n()V

    .line 146
    .line 147
    .line 148
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/H;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->q()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lcom/lituty/megacraftpe/H;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/H;->m(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Lcom/lituty/megacraftpe/H;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->x()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic d(Lcom/lituty/megacraftpe/H;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->i()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Lcom/lituty/megacraftpe/H;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->p()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private f()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->f:Z

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->j:Z

    .line 14
    .line 15
    if-nez v0, :cond_2

    .line 16
    .line 17
    :cond_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->k:Z

    .line 22
    .line 23
    if-nez v0, :cond_2

    .line 24
    .line 25
    :cond_1
    const/4 v0, 0x1

    .line 26
    goto :goto_0

    .line 27
    :cond_2
    const/4 v0, 0x0

    .line 28
    :goto_0
    return v0
.end method

.method private g()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 8
    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->s:Ljava/lang/Runnable;

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 14
    .line 15
    .line 16
    :cond_0
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 17
    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->t:Ljava/lang/Runnable;

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 23
    .line 24
    .line 25
    :cond_1
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 26
    .line 27
    if-eqz v1, :cond_2

    .line 28
    .line 29
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->u:Ljava/lang/Runnable;

    .line 30
    .line 31
    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 32
    .line 33
    .line 34
    :cond_2
    const/4 v0, 0x0

    .line 35
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 36
    .line 37
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 38
    .line 39
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 40
    .line 41
    return-void
.end method

.method private i()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 3
    .line 4
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->f()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 12
    .line 13
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/F;->e()V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H;->n()V

    .line 17
    .line 18
    .line 19
    return-void
.end method

.method private m(I)V
    .locals 2

    .line 1
    const/4 v0, 0x6

    .line 2
    and-int/2addr p1, v0

    .line 3
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 4
    .line 5
    if-nez v1, :cond_0

    .line 6
    .line 7
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 8
    .line 9
    if-eqz v1, :cond_1

    .line 10
    .line 11
    :cond_0
    iget v1, p0, Lcom/lituty/megacraftpe/H;->m:I

    .line 12
    .line 13
    if-ne p1, v1, :cond_1

    .line 14
    .line 15
    return-void

    .line 16
    :cond_1
    iput p1, p0, Lcom/lituty/megacraftpe/H;->m:I

    .line 17
    .line 18
    if-eq p1, v0, :cond_2

    .line 19
    .line 20
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 21
    .line 22
    if-nez p1, :cond_2

    .line 23
    .line 24
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->u()V

    .line 25
    .line 26
    .line 27
    :cond_2
    return-void
.end method

.method private o(Z)V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_6

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 8
    .line 9
    if-nez v0, :cond_6

    .line 10
    .line 11
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 12
    .line 13
    if-nez v0, :cond_6

    .line 14
    .line 15
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 16
    .line 17
    if-nez v0, :cond_6

    .line 18
    .line 19
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 20
    .line 21
    if-eqz v0, :cond_0

    .line 22
    .line 23
    goto :goto_3

    .line 24
    :cond_0
    const/4 v0, 0x1

    .line 25
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 26
    .line 27
    const/4 v1, 0x0

    .line 28
    :try_start_0
    iget-object v2, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 29
    .line 30
    if-eqz v2, :cond_1

    .line 31
    .line 32
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/F;->d()V

    .line 33
    .line 34
    .line 35
    goto :goto_1

    .line 36
    :catchall_0
    move-exception p1

    .line 37
    goto :goto_2

    .line 38
    :cond_1
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 39
    .line 40
    if-eqz v2, :cond_2

    .line 41
    .line 42
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->k:Z

    .line 43
    .line 44
    if-nez v2, :cond_2

    .line 45
    .line 46
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->l:Z

    .line 47
    .line 48
    if-nez v2, :cond_2

    .line 49
    .line 50
    iget-object v2, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 51
    .line 52
    const/16 v3, 0x400

    .line 53
    .line 54
    invoke-virtual {v2, v3}, Landroid/view/Window;->addFlags(I)V

    .line 55
    .line 56
    .line 57
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->l:Z

    .line 58
    .line 59
    :cond_2
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 60
    .line 61
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 62
    .line 63
    .line 64
    move-result-object v0

    .line 65
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 66
    .line 67
    if-eqz v2, :cond_3

    .line 68
    .line 69
    const/16 v2, 0x800

    .line 70
    .line 71
    goto :goto_0

    .line 72
    :cond_3
    const/16 v2, 0x1000

    .line 73
    .line 74
    :goto_0
    or-int/lit16 v2, v2, 0x706

    .line 75
    .line 76
    if-nez p1, :cond_4

    .line 77
    .line 78
    invoke-virtual {v0}, Landroid/view/View;->getSystemUiVisibility()I

    .line 79
    .line 80
    .line 81
    move-result p1

    .line 82
    if-eq p1, v2, :cond_5

    .line 83
    .line 84
    :cond_4
    invoke-virtual {v0, v2}, Landroid/view/View;->setSystemUiVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 85
    .line 86
    .line 87
    :cond_5
    :goto_1
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 88
    .line 89
    return-void

    .line 90
    :goto_2
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 91
    .line 92
    throw p1

    .line 93
    :cond_6
    :goto_3
    return-void
.end method

.method private p()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 3
    .line 4
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->r()V

    .line 9
    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H;->n()V

    .line 13
    .line 14
    .line 15
    :goto_0
    return-void
.end method

.method private q()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 6
    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->s()V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->r()V

    .line 14
    .line 15
    .line 16
    :cond_1
    :goto_0
    return-void
.end method

.method private r()V
    .locals 4

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->f()Z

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
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/F;->e()V

    .line 13
    .line 14
    .line 15
    :cond_1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 16
    .line 17
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/H;->o(Z)V

    .line 18
    .line 19
    .line 20
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 21
    .line 22
    if-eqz v0, :cond_3

    .line 23
    .line 24
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 25
    .line 26
    if-eqz v0, :cond_3

    .line 27
    .line 28
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->q:Z

    .line 29
    .line 30
    if-nez v0, :cond_3

    .line 31
    .line 32
    const/4 v0, 0x1

    .line 33
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 34
    .line 35
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 36
    .line 37
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->t:Ljava/lang/Runnable;

    .line 42
    .line 43
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->e:Z

    .line 44
    .line 45
    if-eqz v2, :cond_2

    .line 46
    .line 47
    const-wide/16 v2, 0x15e

    .line 48
    .line 49
    goto :goto_0

    .line 50
    :cond_2
    const-wide/16 v2, 0x190

    .line 51
    .line 52
    :goto_0
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 53
    .line 54
    .line 55
    :cond_3
    return-void
.end method

.method private s()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->e:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const-wide/16 v0, 0x64

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    const-wide/16 v0, 0x1f4

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const-wide/16 v0, 0x0

    .line 16
    .line 17
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/lituty/megacraftpe/H;->t(J)V

    .line 18
    .line 19
    .line 20
    return-void
.end method

.method private t(J)V
    .locals 2

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->f()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_1

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 12
    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 16
    .line 17
    if-eqz v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    const/4 v0, 0x1

    .line 21
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 22
    .line 23
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 24
    .line 25
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->s:Ljava/lang/Runnable;

    .line 30
    .line 31
    invoke-virtual {v0, v1, p1, p2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 32
    .line 33
    .line 34
    :cond_1
    :goto_0
    return-void
.end method

.method private u()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 2
    .line 3
    if-eqz v0, :cond_1

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->e:Z

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-wide/16 v0, 0x2ee

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    const-wide/16 v0, 0x5dc

    .line 13
    .line 14
    :goto_0
    invoke-direct {p0, v0, v1}, Lcom/lituty/megacraftpe/H;->t(J)V

    .line 15
    .line 16
    .line 17
    goto :goto_1

    .line 18
    :cond_1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->s()V

    .line 19
    .line 20
    .line 21
    :goto_1
    return-void
.end method

.method private x()V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 3
    .line 4
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->f()Z

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eqz v0, :cond_4

    .line 9
    .line 10
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->q:Z

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    goto :goto_2

    .line 15
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 16
    .line 17
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-static {v0}, La/n;->a(Landroid/view/View;)Landroid/view/WindowInsets;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    if-nez v0, :cond_1

    .line 26
    .line 27
    iget v0, p0, Lcom/lituty/megacraftpe/H;->n:I

    .line 28
    .line 29
    goto :goto_0

    .line 30
    :cond_1
    invoke-static {v0}, Lcom/lituty/megacraftpe/F;->h(Landroid/view/WindowInsets;)I

    .line 31
    .line 32
    .line 33
    move-result v0

    .line 34
    :goto_0
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 35
    .line 36
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/F;->c(I)I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    if-nez v0, :cond_2

    .line 41
    .line 42
    return-void

    .line 43
    :cond_2
    const/4 v1, 0x1

    .line 44
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 45
    .line 46
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/H;->q:Z

    .line 47
    .line 48
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 49
    .line 50
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/F;->g(I)V

    .line 51
    .line 52
    .line 53
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 54
    .line 55
    if-eqz v0, :cond_4

    .line 56
    .line 57
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 58
    .line 59
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 60
    .line 61
    .line 62
    move-result-object v0

    .line 63
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->u:Ljava/lang/Runnable;

    .line 64
    .line 65
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/H;->e:Z

    .line 66
    .line 67
    if-eqz v2, :cond_3

    .line 68
    .line 69
    const-wide/16 v2, 0x28

    .line 70
    .line 71
    goto :goto_1

    .line 72
    :cond_3
    const-wide/16 v2, 0x50

    .line 73
    .line 74
    :goto_1
    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 75
    .line 76
    .line 77
    :cond_4
    :goto_2
    return-void
.end method


# virtual methods
.method h()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->g:Z

    .line 3
    .line 4
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->g()V

    .line 5
    .line 6
    .line 7
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 12
    .line 13
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const/4 v1, 0x0

    .line 18
    invoke-virtual {v0, v1}, Landroid/view/View;->setOnSystemUiVisibilityChangeListener(Landroid/view/View$OnSystemUiVisibilityChangeListener;)V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/H;->r:Lcom/lituty/megacraftpe/F;

    .line 22
    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/F;->b()V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method

.method j()V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->s()V

    .line 6
    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H;->n()V

    .line 10
    .line 11
    .line 12
    :goto_0
    return-void
.end method

.method k(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->j:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    const/4 v0, 0x1

    .line 8
    goto :goto_0

    .line 9
    :cond_0
    const/4 v0, 0x0

    .line 10
    :goto_0
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/H;->j:Z

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 15
    .line 16
    if-eqz p1, :cond_1

    .line 17
    .line 18
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->g()V

    .line 19
    .line 20
    .line 21
    :cond_1
    if-eqz v0, :cond_2

    .line 22
    .line 23
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->q()V

    .line 24
    .line 25
    .line 26
    :cond_2
    return-void
.end method

.method l(Landroid/view/WindowInsets;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->b:Z

    .line 2
    .line 3
    if-eqz v0, :cond_4

    .line 4
    .line 5
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 6
    .line 7
    const/16 v1, 0x1e

    .line 8
    .line 9
    if-ge v0, v1, :cond_0

    .line 10
    .line 11
    goto :goto_0

    .line 12
    :cond_0
    invoke-static {p1}, Lcom/lituty/megacraftpe/F;->h(Landroid/view/WindowInsets;)I

    .line 13
    .line 14
    .line 15
    move-result p1

    .line 16
    iget v0, p0, Lcom/lituty/megacraftpe/H;->n:I

    .line 17
    .line 18
    if-ne p1, v0, :cond_1

    .line 19
    .line 20
    return-void

    .line 21
    :cond_1
    iput p1, p0, Lcom/lituty/megacraftpe/H;->n:I

    .line 22
    .line 23
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 24
    .line 25
    if-eqz v0, :cond_3

    .line 26
    .line 27
    if-nez p1, :cond_3

    .line 28
    .line 29
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->p:Z

    .line 30
    .line 31
    if-nez v0, :cond_3

    .line 32
    .line 33
    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->q:Z

    .line 35
    .line 36
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 37
    .line 38
    if-eqz v1, :cond_2

    .line 39
    .line 40
    iget-object v1, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 41
    .line 42
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 43
    .line 44
    .line 45
    move-result-object v1

    .line 46
    iget-object v2, p0, Lcom/lituty/megacraftpe/H;->t:Ljava/lang/Runnable;

    .line 47
    .line 48
    invoke-virtual {v1, v2}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 49
    .line 50
    .line 51
    :cond_2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H;->o:Z

    .line 52
    .line 53
    :cond_3
    if-eqz p1, :cond_4

    .line 54
    .line 55
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/H;->h:Z

    .line 56
    .line 57
    if-nez p1, :cond_4

    .line 58
    .line 59
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->u()V

    .line 60
    .line 61
    .line 62
    :cond_4
    :goto_0
    return-void
.end method

.method n()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/H;->o(Z)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method v(Z)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->f:Z

    .line 7
    .line 8
    const/4 v1, 0x0

    .line 9
    if-eq v0, p1, :cond_1

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_1
    const/4 v0, 0x0

    .line 14
    :goto_0
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/H;->f:Z

    .line 15
    .line 16
    if-eqz p1, :cond_3

    .line 17
    .line 18
    if-eqz v0, :cond_2

    .line 19
    .line 20
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->q()V

    .line 21
    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_2
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/H;->i:Z

    .line 25
    .line 26
    if-nez p1, :cond_4

    .line 27
    .line 28
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H;->n()V

    .line 29
    .line 30
    .line 31
    goto :goto_1

    .line 32
    :cond_3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->g()V

    .line 33
    .line 34
    .line 35
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/H;->q:Z

    .line 36
    .line 37
    :cond_4
    :goto_1
    return-void
.end method

.method w(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->d:Z

    .line 10
    .line 11
    if-eqz v0, :cond_3

    .line 12
    .line 13
    :cond_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H;->k:Z

    .line 14
    .line 15
    if-ne v0, p1, :cond_1

    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/H;->k:Z

    .line 19
    .line 20
    if-eqz p1, :cond_2

    .line 21
    .line 22
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->g()V

    .line 23
    .line 24
    .line 25
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/H;->c:Z

    .line 26
    .line 27
    if-eqz p1, :cond_3

    .line 28
    .line 29
    iget-object p1, p0, Lcom/lituty/megacraftpe/H;->a:Landroid/view/Window;

    .line 30
    .line 31
    const/16 v0, 0x400

    .line 32
    .line 33
    invoke-virtual {p1, v0}, Landroid/view/Window;->clearFlags(I)V

    .line 34
    .line 35
    .line 36
    const/4 p1, 0x0

    .line 37
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/H;->l:Z

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    invoke-direct {p0}, Lcom/lituty/megacraftpe/H;->q()V

    .line 41
    .line 42
    .line 43
    :cond_3
    :goto_0
    return-void
.end method
