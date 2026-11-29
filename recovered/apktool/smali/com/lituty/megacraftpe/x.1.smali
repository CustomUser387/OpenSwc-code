.class final Lcom/lituty/megacraftpe/x;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/view/Window;

.field private final b:Landroid/widget/EditText;

.field private final c:Landroid/view/inputmethod/InputMethodManager;

.field private final d:Ljava/lang/Runnable;

.field private e:Z

.field private f:Z

.field private g:Lcom/lituty/megacraftpe/v;

.field private h:J

.field private i:J

.field private j:Ljava/lang/Runnable;

.field private final k:Landroid/view/View$OnAttachStateChangeListener;

.field private final l:Landroid/view/View$OnLayoutChangeListener;


# direct methods
.method constructor <init>(Landroid/view/Window;Landroid/widget/EditText;Landroid/view/inputmethod/InputMethodManager;Ljava/lang/Runnable;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/lituty/megacraftpe/t;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/t;-><init>(Lcom/lituty/megacraftpe/x;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/lituty/megacraftpe/x;->k:Landroid/view/View$OnAttachStateChangeListener;

    .line 10
    .line 11
    new-instance v1, Lcom/lituty/megacraftpe/s;

    .line 12
    .line 13
    invoke-direct {v1, p0}, Lcom/lituty/megacraftpe/s;-><init>(Lcom/lituty/megacraftpe/x;)V

    .line 14
    .line 15
    .line 16
    iput-object v1, p0, Lcom/lituty/megacraftpe/x;->l:Landroid/view/View$OnLayoutChangeListener;

    .line 17
    .line 18
    iput-object p1, p0, Lcom/lituty/megacraftpe/x;->a:Landroid/view/Window;

    .line 19
    .line 20
    iput-object p2, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 21
    .line 22
    iput-object p3, p0, Lcom/lituty/megacraftpe/x;->c:Landroid/view/inputmethod/InputMethodManager;

    .line 23
    .line 24
    iput-object p4, p0, Lcom/lituty/megacraftpe/x;->d:Ljava/lang/Runnable;

    .line 25
    .line 26
    invoke-virtual {p2, v0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {p2, v1}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 30
    .line 31
    .line 32
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/x;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p9}, Lcom/lituty/megacraftpe/x;->p(Landroid/view/View;IIIIIIII)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static synthetic b(Lcom/lituty/megacraftpe/x;)Ljava/lang/Runnable;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic c(Lcom/lituty/megacraftpe/x;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 2
    .line 3
    return-object p1
.end method

.method static synthetic d(Lcom/lituty/megacraftpe/x;)Z
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/x;->m()Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static synthetic e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic f(Lcom/lituty/megacraftpe/x;)Lcom/lituty/megacraftpe/v;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic g(Lcom/lituty/megacraftpe/x;Lcom/lituty/megacraftpe/v;)Lcom/lituty/megacraftpe/v;
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 2
    .line 3
    return-object p1
.end method

.method static synthetic h(Lcom/lituty/megacraftpe/x;)Ljava/lang/Runnable;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->d:Ljava/lang/Runnable;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic i(Lcom/lituty/megacraftpe/x;J)J
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/lituty/megacraftpe/x;->i:J

    .line 2
    .line 3
    return-wide p1
.end method

.method static synthetic j(Lcom/lituty/megacraftpe/x;J)J
    .locals 0

    .line 1
    iput-wide p1, p0, Lcom/lituty/megacraftpe/x;->h:J

    .line 2
    .line 3
    return-wide p1
.end method

.method static synthetic k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->c:Landroid/view/inputmethod/InputMethodManager;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic l(Lcom/lituty/megacraftpe/x;)Landroid/view/Window;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/x;->a:Landroid/view/Window;

    .line 2
    .line 3
    return-object p0
.end method

.method private m()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->e:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 6
    .line 7
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    if-eqz v0, :cond_0

    .line 20
    .line 21
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 22
    .line 23
    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    .line 24
    .line 25
    .line 26
    move-result v0

    .line 27
    if-eqz v0, :cond_0

    .line 28
    .line 29
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 30
    .line 31
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-lez v0, :cond_0

    .line 36
    .line 37
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 38
    .line 39
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    .line 40
    .line 41
    .line 42
    move-result v0

    .line 43
    if-lez v0, :cond_0

    .line 44
    .line 45
    const/4 v0, 0x1

    .line 46
    goto :goto_0

    .line 47
    :cond_0
    const/4 v0, 0x0

    .line 48
    :goto_0
    return v0
.end method

.method private synthetic p(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private r(Lcom/lituty/megacraftpe/v;)V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->f:Z

    .line 2
    .line 3
    if-nez v0, :cond_4

    .line 4
    .line 5
    sget-object v0, Lcom/lituty/megacraftpe/v;->b:Lcom/lituty/megacraftpe/v;

    .line 6
    .line 7
    if-ne p1, v0, :cond_0

    .line 8
    .line 9
    iget-object v1, p0, Lcom/lituty/megacraftpe/x;->c:Landroid/view/inputmethod/InputMethodManager;

    .line 10
    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 15
    .line 16
    .line 17
    move-result-wide v1

    .line 18
    sget-object v3, Lcom/lituty/megacraftpe/v;->a:Lcom/lituty/megacraftpe/v;

    .line 19
    .line 20
    if-ne p1, v3, :cond_2

    .line 21
    .line 22
    iget-object v3, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 23
    .line 24
    if-eq v3, v0, :cond_1

    .line 25
    .line 26
    iget-wide v3, p0, Lcom/lituty/megacraftpe/x;->h:J

    .line 27
    .line 28
    cmp-long v5, v1, v3

    .line 29
    .line 30
    if-gez v5, :cond_2

    .line 31
    .line 32
    :cond_1
    return-void

    .line 33
    :cond_2
    if-ne p1, v0, :cond_3

    .line 34
    .line 35
    iget-wide v3, p0, Lcom/lituty/megacraftpe/x;->i:J

    .line 36
    .line 37
    cmp-long v0, v1, v3

    .line 38
    .line 39
    if-gez v0, :cond_3

    .line 40
    .line 41
    return-void

    .line 42
    :cond_3
    iput-object p1, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 43
    .line 44
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 45
    .line 46
    .line 47
    :cond_4
    :goto_0
    return-void
.end method


# virtual methods
.method n()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 3
    .line 4
    iget-object v1, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v2, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 9
    .line 10
    invoke-virtual {v2, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 11
    .line 12
    .line 13
    :cond_0
    iput-object v0, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 14
    .line 15
    return-void
.end method

.method o()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->f:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->n()V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/x;->f:Z

    .line 11
    .line 12
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 13
    .line 14
    iget-object v1, p0, Lcom/lituty/megacraftpe/x;->k:Landroid/view/View$OnAttachStateChangeListener;

    .line 15
    .line 16
    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    .line 17
    .line 18
    .line 19
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 20
    .line 21
    iget-object v1, p0, Lcom/lituty/megacraftpe/x;->l:Landroid/view/View$OnLayoutChangeListener;

    .line 22
    .line 23
    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method q()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->f:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->g:Lcom/lituty/megacraftpe/v;

    .line 6
    .line 7
    if-eqz v0, :cond_1

    .line 8
    .line 9
    iget-object v0, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    invoke-direct {p0}, Lcom/lituty/megacraftpe/x;->m()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance v0, Lcom/lituty/megacraftpe/u;

    .line 21
    .line 22
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/u;-><init>(Lcom/lituty/megacraftpe/x;)V

    .line 23
    .line 24
    .line 25
    iput-object v0, p0, Lcom/lituty/megacraftpe/x;->j:Ljava/lang/Runnable;

    .line 26
    .line 27
    iget-object v1, p0, Lcom/lituty/megacraftpe/x;->b:Landroid/widget/EditText;

    .line 28
    .line 29
    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 30
    .line 31
    .line 32
    :cond_1
    :goto_0
    return-void
.end method

.method s()V
    .locals 1

    .line 1
    sget-object v0, Lcom/lituty/megacraftpe/v;->b:Lcom/lituty/megacraftpe/v;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/x;->r(Lcom/lituty/megacraftpe/v;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method t()V
    .locals 1

    .line 1
    sget-object v0, Lcom/lituty/megacraftpe/v;->a:Lcom/lituty/megacraftpe/v;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/x;->r(Lcom/lituty/megacraftpe/v;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method u()V
    .locals 2

    .line 1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->n()V

    .line 2
    .line 3
    .line 4
    const-wide/16 v0, 0x0

    .line 5
    .line 6
    iput-wide v0, p0, Lcom/lituty/megacraftpe/x;->i:J

    .line 7
    .line 8
    iput-wide v0, p0, Lcom/lituty/megacraftpe/x;->h:J

    .line 9
    .line 10
    return-void
.end method

.method v(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->f:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/x;->e:Z

    .line 6
    .line 7
    if-ne v0, p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/x;->e:Z

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 15
    .line 16
    .line 17
    goto :goto_0

    .line 18
    :cond_1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/x;->n()V

    .line 19
    .line 20
    .line 21
    :cond_2
    :goto_0
    return-void
.end method
