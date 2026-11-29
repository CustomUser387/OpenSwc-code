.class public Lcom/lituty/megacraftpe/MainActivity;
.super Landroid/app/NativeActivity;
.source "Source"


# instance fields
.field private A:Lcom/lituty/megacraftpe/k;

.field private a:Z

.field private b:Landroid/hardware/input/InputManager;

.field private final c:Landroid/hardware/input/InputManager$InputDeviceListener;

.field private volatile d:Ljava/lang/String;

.field private volatile e:Lcom/lituty/megacraftpe/i;

.field private f:Lcom/lituty/megacraftpe/O0;

.field private g:Lcom/lituty/megacraftpe/u0;

.field private volatile h:Lcom/lituty/megacraftpe/K0;

.field private i:Lcom/lituty/megacraftpe/q0;

.field private volatile j:Lcom/lituty/megacraftpe/N;

.field private volatile k:Lcom/lituty/megacraftpe/Y;

.field private volatile l:Lcom/lituty/megacraftpe/C0;

.field private m:Lcom/lituty/megacraftpe/a0;

.field private n:I

.field private o:Landroid/widget/EditText;

.field private p:I

.field private q:Z

.field private r:Landroid/window/OnBackInvokedCallback;

.field private s:Z

.field private t:Z

.field private u:Z

.field private v:Z

.field private w:Lcom/lituty/megacraftpe/m;

.field private x:Lcom/lituty/megacraftpe/H;

.field private y:Lcom/lituty/megacraftpe/r;

.field private z:Lcom/lituty/megacraftpe/x;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    const-string v0, "megacraftpe"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Landroid/app/NativeActivity;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/lituty/megacraftpe/k0;

    .line 5
    .line 6
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/k0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->c:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 10
    .line 11
    const-string v0, "en"

    .line 12
    .line 13
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->d:Ljava/lang/String;

    .line 14
    .line 15
    const/4 v0, 0x0

    .line 16
    iput v0, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 17
    .line 18
    return-void
.end method

.method static synthetic A(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->j0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static synthetic B(Lcom/lituty/megacraftpe/MainActivity;Landroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->I(Landroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static synthetic C(Lcom/lituty/megacraftpe/MainActivity;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/lituty/megacraftpe/MainActivity;->q:Z

    .line 2
    .line 3
    return p0
.end method

.method static synthetic D(Lcom/lituty/megacraftpe/MainActivity;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 2
    .line 3
    return p0
.end method

.method static synthetic E(Lcom/lituty/megacraftpe/MainActivity;)Z
    .locals 0

    .line 1
    iget-boolean p0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    return p0
.end method

.method static synthetic F(Lcom/lituty/megacraftpe/MainActivity;)I
    .locals 0

    .line 1
    iget p0, p0, Lcom/lituty/megacraftpe/MainActivity;->p:I

    .line 2
    .line 3
    return p0
.end method

.method private G()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/x;->n()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method private H(I)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-static {p1}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnBackPressed(I)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method private I(Landroid/view/KeyEvent;)Z
    .locals 3

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getRepeatCount()I

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    if-nez p1, :cond_2

    .line 13
    .line 14
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->v:Z

    .line 15
    .line 16
    goto :goto_1

    .line 17
    :cond_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    .line 18
    .line 19
    .line 20
    move-result v0

    .line 21
    if-ne v0, v1, :cond_2

    .line 22
    .line 23
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->v:Z

    .line 24
    .line 25
    const/4 v2, 0x0

    .line 26
    if-eqz v0, :cond_1

    .line 27
    .line 28
    invoke-virtual {p1}, Landroid/view/KeyEvent;->isCanceled()Z

    .line 29
    .line 30
    .line 31
    move-result p1

    .line 32
    if-nez p1, :cond_1

    .line 33
    .line 34
    const/4 p1, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_1
    const/4 p1, 0x0

    .line 37
    :goto_0
    iput-boolean v2, p0, Lcom/lituty/megacraftpe/MainActivity;->v:Z

    .line 38
    .line 39
    if-eqz p1, :cond_2

    .line 40
    .line 41
    invoke-direct {p0, v1}, Lcom/lituty/megacraftpe/MainActivity;->H(I)V

    .line 42
    .line 43
    .line 44
    :cond_2
    :goto_1
    return v1
.end method

.method private J()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 12
    .line 13
    .line 14
    move-result v2

    .line 15
    if-eqz v2, :cond_0

    .line 16
    .line 17
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 18
    .line 19
    invoke-static {v2}, La/t;->a(Landroid/widget/EditText;)Landroid/view/WindowInsetsController;

    .line 20
    .line 21
    .line 22
    move-result-object v2

    .line 23
    goto :goto_0

    .line 24
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 25
    .line 26
    .line 27
    move-result-object v2

    .line 28
    invoke-static {v2}, La/u;->a(Landroid/view/Window;)Landroid/view/WindowInsetsController;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    goto :goto_0

    .line 33
    :cond_1
    const/4 v2, 0x0

    .line 34
    :goto_0
    if-eqz v2, :cond_2

    .line 35
    .line 36
    if-lt v0, v1, :cond_3

    .line 37
    .line 38
    invoke-static {}, La/p;->a()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    invoke-static {v2, v0}, La/D;->a(Landroid/view/WindowInsetsController;I)V

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :cond_2
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 49
    .line 50
    .line 51
    move-result-object v0

    .line 52
    if-eqz v0, :cond_3

    .line 53
    .line 54
    const-string v0, "input_method"

    .line 55
    .line 56
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 61
    .line 62
    if-eqz v0, :cond_3

    .line 63
    .line 64
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 65
    .line 66
    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    .line 67
    .line 68
    .line 69
    move-result-object v1

    .line 70
    const/4 v2, 0x0

    .line 71
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 72
    .line 73
    .line 74
    :cond_3
    :goto_1
    return-void
.end method

.method private synthetic K()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    invoke-virtual {p0, v0}, Landroid/app/Activity;->moveTaskToBack(Z)Z

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private synthetic L(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lcom/lituty/megacraftpe/O0;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/O0;-><init>(Landroid/app/Activity;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 15
    .line 16
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 17
    .line 18
    invoke-virtual {v0, p1, p2}, Lcom/lituty/megacraftpe/O0;->m(Ljava/lang/String;Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    :cond_1
    return-void
.end method

.method private synthetic M(Ljava/lang/String;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 7
    .line 8
    if-nez v0, :cond_1

    .line 9
    .line 10
    new-instance v0, Lcom/lituty/megacraftpe/u0;

    .line 11
    .line 12
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/u0;-><init>(Landroid/app/Activity;)V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 16
    .line 17
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/u0;->o(Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    return-void
.end method

.method private synthetic N(Lcom/lituty/megacraftpe/i;I)V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget v0, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    goto :goto_1

    .line 10
    :cond_0
    iput p2, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 11
    .line 12
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    .line 13
    .line 14
    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    .line 15
    .line 16
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    const-string v1, "android.intent.category.OPENABLE"

    .line 20
    .line 21
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 22
    .line 23
    .line 24
    const-string v1, "*/*"

    .line 25
    .line 26
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 27
    .line 28
    .line 29
    const-string v1, "android.intent.extra.MIME_TYPES"

    .line 30
    .line 31
    const-string v2, "application/zip"

    .line 32
    .line 33
    const-string v3, "application/x-zip-compressed"

    .line 34
    .line 35
    const-string v4, "application/octet-stream"

    .line 36
    .line 37
    filled-new-array {v2, v3, v4}, [Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 42
    .line 43
    .line 44
    const/4 v1, 0x1

    .line 45
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 46
    .line 47
    .line 48
    const/16 v1, 0x3ea

    .line 49
    .line 50
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 51
    .line 52
    .line 53
    goto :goto_0

    .line 54
    :catch_0
    const/4 v0, 0x0

    .line 55
    iput v0, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 56
    .line 57
    invoke-virtual {p1, p2}, Lcom/lituty/megacraftpe/i;->h(I)V

    .line 58
    .line 59
    .line 60
    :goto_0
    return-void

    .line 61
    :cond_1
    :goto_1
    invoke-virtual {p1, p2}, Lcom/lituty/megacraftpe/i;->h(I)V

    .line 62
    .line 63
    .line 64
    return-void
.end method

.method private synthetic O()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 2
    .line 3
    if-eqz v0, :cond_5

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->G()V

    .line 11
    .line 12
    .line 13
    const/4 v0, 0x0

    .line 14
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 15
    .line 16
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 17
    .line 18
    if-eqz v1, :cond_1

    .line 19
    .line 20
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/r;->e(Z)V

    .line 21
    .line 22
    .line 23
    :cond_1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->J()V

    .line 24
    .line 25
    .line 26
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 27
    .line 28
    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    .line 29
    .line 30
    .line 31
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 32
    .line 33
    const/16 v2, 0x8

    .line 34
    .line 35
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 36
    .line 37
    .line 38
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 39
    .line 40
    const/4 v2, 0x1

    .line 41
    if-eqz v1, :cond_2

    .line 42
    .line 43
    invoke-virtual {v1, v2}, Lcom/lituty/megacraftpe/k;->a(Z)V

    .line 44
    .line 45
    .line 46
    :cond_2
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->n0()V

    .line 47
    .line 48
    .line 49
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 50
    .line 51
    .line 52
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 53
    .line 54
    if-eqz v1, :cond_3

    .line 55
    .line 56
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/H;->w(Z)V

    .line 57
    .line 58
    .line 59
    :cond_3
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 60
    .line 61
    invoke-virtual {v1}, Landroid/widget/TextView;->getInputType()I

    .line 62
    .line 63
    .line 64
    move-result v1

    .line 65
    and-int/lit16 v1, v1, 0xff0

    .line 66
    .line 67
    const/16 v3, 0x80

    .line 68
    .line 69
    if-ne v1, v3, :cond_4

    .line 70
    .line 71
    iput-boolean v2, p0, Lcom/lituty/megacraftpe/MainActivity;->q:Z

    .line 72
    .line 73
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 74
    .line 75
    const-string v2, ""

    .line 76
    .line 77
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 78
    .line 79
    .line 80
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->q:Z

    .line 81
    .line 82
    :cond_4
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->j0()V

    .line 83
    .line 84
    .line 85
    :cond_5
    :goto_0
    return-void
.end method

.method private synthetic P(Landroid/net/Uri;)Ljava/io/InputStream;
    .locals 1

    .line 1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 6
    .line 7
    .line 8
    move-result-object p1

    .line 9
    return-object p1
.end method

.method private synthetic Q()I
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1e

    .line 4
    .line 5
    if-lt v0, v1, :cond_0

    .line 6
    .line 7
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    invoke-static {v0}, La/S;->a(Landroid/view/WindowManager;)Landroid/view/WindowMetrics;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-static {v0}, La/T;->a(Landroid/view/WindowMetrics;)Landroid/graphics/Rect;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_0
    const/4 v0, 0x0

    .line 23
    :goto_0
    return v0
.end method

.method private synthetic R(IIZ)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0, p3}, Lcom/lituty/megacraftpe/H;->k(Z)V

    .line 10
    .line 11
    .line 12
    :cond_0
    invoke-static {p1, p2, p3}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnImeGeometry(IIZ)V

    .line 13
    .line 14
    .line 15
    :cond_1
    return-void
.end method

.method private synthetic S()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/r;->e(Z)V

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 10
    .line 11
    const/4 v1, 0x0

    .line 12
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/r;->f(Landroid/view/WindowInsets;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method private synthetic T(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p2}, Lcom/lituty/megacraftpe/r;->f(Landroid/view/WindowInsets;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    invoke-virtual {v0, p2}, Lcom/lituty/megacraftpe/H;->l(Landroid/view/WindowInsets;)V

    .line 13
    .line 14
    .line 15
    :cond_1
    invoke-static {p1, p2}, La/P;->a(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    return-object p1
.end method

.method private synthetic U(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    const/4 p1, 0x4

    .line 2
    if-eq p2, p1, :cond_1

    .line 3
    .line 4
    const/4 p1, 0x6

    .line 5
    if-eq p2, p1, :cond_1

    .line 6
    .line 7
    if-eqz p3, :cond_0

    .line 8
    .line 9
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 10
    .line 11
    .line 12
    move-result p1

    .line 13
    const/16 p2, 0x42

    .line 14
    .line 15
    if-ne p1, p2, :cond_0

    .line 16
    .line 17
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    .line 18
    .line 19
    .line 20
    move-result p1

    .line 21
    if-nez p1, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 p1, 0x0

    .line 25
    return p1

    .line 26
    :cond_1
    :goto_0
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 27
    .line 28
    if-eqz p1, :cond_2

    .line 29
    .line 30
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 31
    .line 32
    if-nez p1, :cond_2

    .line 33
    .line 34
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 35
    .line 36
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    .line 37
    .line 38
    .line 39
    move-result-object p1

    .line 40
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    iget p2, p0, Lcom/lituty/megacraftpe/MainActivity;->p:I

    .line 45
    .line 46
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnTextChanged(Ljava/lang/String;I)V

    .line 47
    .line 48
    .line 49
    iget p1, p0, Lcom/lituty/megacraftpe/MainActivity;->p:I

    .line 50
    .line 51
    invoke-static {p1}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnInputDone(I)V

    .line 52
    .line 53
    .line 54
    :cond_2
    const/4 p1, 0x1

    .line 55
    return p1
.end method

.method private synthetic V(FFLjava/lang/String;)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-static {p1, p2, p3}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnDisplayInfo(FFLjava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method private static synthetic W(IILjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 3

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-interface {p5, v1, p6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p6

    invoke-interface {p6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p6

    invoke-virtual {v0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2
    invoke-interface {p5}, Ljava/lang/CharSequence;->length()I

    move-result p6

    invoke-interface {p5, p7, p6}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p5

    invoke-virtual {v0, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 3
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p6

    invoke-virtual {p5, v1, p6}, Ljava/lang/String;->codePointCount(II)I

    move-result p5

    sub-int/2addr p0, p5

    invoke-static {v1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    .line 4
    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    move p6, p3

    :cond_0
    :goto_0
    if-ge p6, p4, :cond_8

    if-lez p0, :cond_8

    .line 5
    invoke-static {p2, p6}, Ljava/lang/Character;->codePointAt(Ljava/lang/CharSequence;I)I

    move-result p7

    .line 6
    invoke-static {p7}, Ljava/lang/Character;->charCount(I)I

    move-result v0

    add-int/2addr p6, v0

    if-le p6, p4, :cond_1

    goto :goto_1

    :cond_1
    const/16 v0, 0x20

    if-lt p7, v0, :cond_0

    const/16 v0, 0x7f

    if-eq p7, v0, :cond_0

    const v0, 0xd800

    if-lt p7, v0, :cond_2

    const v0, 0xdfff

    if-gt p7, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x2

    const/16 v1, 0x39

    const/16 v2, 0x30

    if-ne p1, v0, :cond_3

    if-lt p7, v2, :cond_0

    if-le p7, v1, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    const/16 v0, 0x41

    if-lt p7, v0, :cond_4

    const/16 v0, 0x5a

    if-le p7, v0, :cond_7

    :cond_4
    const/16 v0, 0x61

    if-lt p7, v0, :cond_5

    const/16 v0, 0x7a

    if-le p7, v0, :cond_7

    :cond_5
    if-lt p7, v2, :cond_6

    if-le p7, v1, :cond_7

    :cond_6
    const/16 v0, 0x5f

    if-eq p7, v0, :cond_7

    goto :goto_0

    .line 7
    :cond_7
    invoke-virtual {p5, p7}, Ljava/lang/StringBuilder;->appendCodePoint(I)Ljava/lang/StringBuilder;

    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    .line 8
    :cond_8
    :goto_1
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 9
    invoke-interface {p2, p3, p4}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_9

    const/4 p0, 0x0

    :cond_9
    return-object p0
.end method

.method private synthetic X(IZIILjava/lang/String;)V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 1
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_e

    iget-boolean v2, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    if-nez v2, :cond_e

    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    if-eqz v2, :cond_e

    iget-boolean v3, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    if-nez v3, :cond_0

    goto/16 :goto_3

    .line 2
    :cond_0
    iget-boolean v3, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    if-eqz v3, :cond_1

    iget v3, p0, Lcom/lituty/megacraftpe/MainActivity;->p:I

    if-ne v3, p1, :cond_1

    .line 3
    invoke-direct {p0, p2}, Lcom/lituty/megacraftpe/MainActivity;->l0(Z)V

    return-void

    .line 4
    :cond_1
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/x;->u()V

    .line 5
    iput p1, p0, Lcom/lituty/megacraftpe/MainActivity;->p:I

    .line 6
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->q:Z

    .line 7
    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 p3, 0x2

    const/4 v2, 0x5

    if-ne p4, p3, :cond_2

    goto :goto_0

    :cond_2
    if-ne p4, v1, :cond_3

    const p3, 0x80091

    goto :goto_0

    :cond_3
    const/4 p3, 0x3

    if-ne p4, p3, :cond_4

    const p3, 0x80011

    goto :goto_0

    :cond_4
    if-ne p4, v2, :cond_5

    const p3, 0x80081

    goto :goto_0

    :cond_5
    const p3, 0x80001

    .line 8
    :goto_0
    iget-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    invoke-virtual {v3, p3}, Landroid/widget/TextView;->setInputType(I)V

    .line 9
    iget-object p3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    const/4 v3, 0x0

    if-ne p4, v2, :cond_6

    new-instance v4, Lcom/lituty/megacraftpe/n0;

    invoke-direct {v4, p0}, Lcom/lituty/megacraftpe/n0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    goto :goto_1

    :cond_6
    move-object v4, v3

    :goto_1
    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setTransformationMethod(Landroid/text/method/TransformationMethod;)V

    .line 10
    iget-object p3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    invoke-virtual {p3, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p3, 0x4

    if-ne p4, p3, :cond_7

    goto :goto_2

    :cond_7
    const/4 p3, 0x6

    :goto_2
    const/high16 v4, 0x12000000

    or-int/2addr v4, p3

    if-ne p4, v1, :cond_8

    const/high16 v4, -0x6e000000

    or-int/2addr v4, p3

    :cond_8
    if-ne p4, v2, :cond_9

    .line 11
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt p3, v2, :cond_9

    const/high16 p3, 0x1000000

    or-int/2addr v4, p3

    .line 12
    :cond_9
    iget-object p3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    invoke-virtual {p3, v4}, Landroid/widget/TextView;->setImeOptions(I)V

    .line 13
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt p3, v2, :cond_b

    .line 14
    iget-object p3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    if-ne p4, v1, :cond_a

    .line 15
    new-instance v3, Landroid/os/LocaleList;

    new-array v2, v1, [Ljava/util/Locale;

    sget-object v4, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    aput-object v4, v2, v0

    invoke-direct {v3, v2}, Landroid/os/LocaleList;-><init>([Ljava/util/Locale;)V

    .line 16
    :cond_a
    invoke-static {p3, v3}, La/O;->a(Landroid/widget/EditText;Landroid/os/LocaleList;)V

    .line 17
    :cond_b
    iget-object p3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    new-instance v2, La/t0;

    invoke-direct {v2, p1, p4}, La/t0;-><init>(II)V

    new-array p1, v1, [Landroid/text/InputFilter;

    aput-object v2, p1, v0

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setFilters([Landroid/text/InputFilter;)V

    .line 18
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    if-nez p5, :cond_c

    const-string p5, ""

    :cond_c
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 19
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/TextView;->length()I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->setSelection(I)V

    .line 20
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->q:Z

    .line 21
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 22
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 23
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    if-eqz p1, :cond_d

    invoke-virtual {p1, v1}, Lcom/lituty/megacraftpe/H;->w(Z)V

    .line 24
    :cond_d
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 25
    invoke-direct {p0, p2}, Lcom/lituty/megacraftpe/MainActivity;->l0(Z)V

    :cond_e
    :goto_3
    return-void
.end method

.method private synthetic Y(Ljava/lang/String;)V
    .locals 7

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/o0;->a(Landroid/app/Activity;Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-nez p1, :cond_0

    .line 10
    .line 11
    const-string v5, "Nie uda\u0142o si\u0119 otworzy\u0107 raportu"

    .line 12
    .line 13
    const-string v6, "Impossible d\u2019ouvrir le rapport"

    .line 14
    .line 15
    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u0442\u0447\u0451\u0442"

    .line 16
    .line 17
    const-string v2, "Could not open report"

    .line 18
    .line 19
    const-string v3, "No se pudo abrir el informe"

    .line 20
    .line 21
    const-string v4, "Rapor a\u00e7\u0131lamad\u0131"

    .line 22
    .line 23
    move-object v0, p0

    .line 24
    invoke-direct/range {v0 .. v6}, Lcom/lituty/megacraftpe/MainActivity;->o0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 25
    .line 26
    .line 27
    move-result-object p1

    .line 28
    const/4 v0, 0x0

    .line 29
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 34
    .line 35
    .line 36
    :cond_0
    return-void
.end method

.method private synthetic Z()V
    .locals 2

    .line 1
    new-instance v0, Landroid/content/Intent;

    .line 2
    .line 3
    const-string v1, "android.intent.action.OPEN_DOCUMENT"

    .line 4
    .line 5
    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v1, "android.intent.category.OPENABLE"

    .line 9
    .line 10
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 11
    .line 12
    .line 13
    const-string v1, "image/*"

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 16
    .line 17
    .line 18
    const/4 v1, 0x1

    .line 19
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 20
    .line 21
    .line 22
    const/16 v1, 0x3e9

    .line 23
    .line 24
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/MainActivity;IIZ)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/MainActivity;->R(IIZ)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic a0()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/MainActivity;->H(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public static synthetic b(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->L(Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic b0(I)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/m;->h(I)V

    .line 10
    .line 11
    .line 12
    :cond_0
    return-void
.end method

.method public static synthetic c(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->f0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic c0(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/MainActivity;->a:Z

    .line 2
    .line 3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method public static synthetic d(Lcom/lituty/megacraftpe/MainActivity;IZIILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p5}, Lcom/lituty/megacraftpe/MainActivity;->X(IZIILjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic d0(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    new-instance v0, Lcom/lituty/megacraftpe/a0;

    .line 10
    .line 11
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/a0;-><init>(Landroid/content/Context;)V

    .line 12
    .line 13
    .line 14
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 15
    .line 16
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 17
    .line 18
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/a0;->c(Z)V

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 22
    .line 23
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 24
    .line 25
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/a0;->b(Z)V

    .line 26
    .line 27
    .line 28
    :cond_1
    return-void
.end method

.method public static synthetic e(Lcom/lituty/megacraftpe/MainActivity;Lcom/lituty/megacraftpe/i;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->N(Lcom/lituty/megacraftpe/i;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic e0()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string v6, "Zastosowano sk\u00f3rk\u0119"

    .line 6
    .line 7
    const-string v7, "Apparence appliqu\u00e9e"

    .line 8
    .line 9
    const-string v2, "\u0421\u043a\u0438\u043d \u043f\u0440\u0438\u043c\u0435\u043d\u0451\u043d"

    .line 10
    .line 11
    const-string v3, "Skin applied"

    .line 12
    .line 13
    const-string v4, "Aspecto aplicado"

    .line 14
    .line 15
    const-string v5, "G\u00f6r\u00fcn\u00fcm uyguland\u0131"

    .line 16
    .line 17
    move-object v1, p0

    .line 18
    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/MainActivity;->o0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v1, 0x0

    .line 23
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public static synthetic f(Lcom/lituty/megacraftpe/MainActivity;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->c0(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic f0()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string v6, "Nie uda\u0142o si\u0119 wczyta\u0107 sk\u00f3rki. Wybierz obraz 64\u00d732 lub 64\u00d764"

    .line 6
    .line 7
    const-string v7, "Impossible de charger l\u2019apparence. Choisissez une image de 64\u00d732 ou 64\u00d764"

    .line 8
    .line 9
    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0441\u043a\u0438\u043d. \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0438\u0437\u043e\u0431\u0440\u0430\u0436\u0435\u043d\u0438\u0435 64\u00d732 \u0438\u043b\u0438 64\u00d764"

    .line 10
    .line 11
    const-string v3, "Could not load the skin. Choose a 64\u00d732 or 64\u00d764 image"

    .line 12
    .line 13
    const-string v4, "No se pudo cargar el aspecto. Elige una imagen de 64\u00d732 o 64\u00d764"

    .line 14
    .line 15
    const-string v5, "G\u00f6r\u00fcn\u00fcm y\u00fcklenemedi. 64\u00d732 veya 64\u00d764 bir g\u00f6rsel se\u00e7in"

    .line 16
    .line 17
    move-object v1, p0

    .line 18
    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/MainActivity;->o0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const/4 v1, 0x1

    .line 23
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 28
    .line 29
    .line 30
    :cond_0
    return-void
.end method

.method public static synthetic g(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->O()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic g0()V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 2
    .line 3
    if-nez v0, :cond_7

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    goto :goto_4

    .line 10
    :cond_0
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 11
    .line 12
    const/16 v1, 0x1f

    .line 13
    .line 14
    if-lt v0, v1, :cond_2

    .line 15
    .line 16
    const-string v1, "vibrator_manager"

    .line 17
    .line 18
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    invoke-static {v1}, La/J;->a(Ljava/lang/Object;)Landroid/os/VibratorManager;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    if-nez v1, :cond_1

    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    goto :goto_0

    .line 30
    :cond_1
    invoke-static {v1}, La/K;->a(Landroid/os/VibratorManager;)Landroid/os/Vibrator;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    goto :goto_0

    .line 35
    :catch_0
    move-exception v0

    .line 36
    goto :goto_3

    .line 37
    :cond_2
    const-string v1, "vibrator"

    .line 38
    .line 39
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    check-cast v1, Landroid/os/Vibrator;

    .line 44
    .line 45
    :goto_0
    if-eqz v1, :cond_6

    .line 46
    .line 47
    invoke-virtual {v1}, Landroid/os/Vibrator;->hasVibrator()Z

    .line 48
    .line 49
    .line 50
    move-result v2

    .line 51
    if-nez v2, :cond_3

    .line 52
    .line 53
    goto :goto_2

    .line 54
    :cond_3
    const/16 v2, 0x1a

    .line 55
    .line 56
    const-wide/16 v3, 0x23

    .line 57
    .line 58
    if-lt v0, v2, :cond_5

    .line 59
    .line 60
    invoke-static {v1}, La/L;->a(Landroid/os/Vibrator;)Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-eqz v0, :cond_4

    .line 65
    .line 66
    const/16 v0, 0xb4

    .line 67
    .line 68
    goto :goto_1

    .line 69
    :cond_4
    const/4 v0, -0x1

    .line 70
    :goto_1
    invoke-static {v3, v4, v0}, La/M;->a(JI)Landroid/os/VibrationEffect;

    .line 71
    .line 72
    .line 73
    move-result-object v0

    .line 74
    invoke-static {v1, v0}, La/N;->a(Landroid/os/Vibrator;Landroid/os/VibrationEffect;)V

    .line 75
    .line 76
    .line 77
    goto :goto_4

    .line 78
    :cond_5
    invoke-virtual {v1, v3, v4}, Landroid/os/Vibrator;->vibrate(J)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 79
    .line 80
    .line 81
    goto :goto_4

    .line 82
    :cond_6
    :goto_2
    return-void

    .line 83
    :goto_3
    const-string v1, "MegaCraft"

    .line 84
    .line 85
    const-string v2, "Block haptics unavailable"

    .line 86
    .line 87
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 88
    .line 89
    .line 90
    :cond_7
    :goto_4
    return-void
.end method

.method public static synthetic h(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->S()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private h0(Ljava/lang/String;IIIZ)V
    .locals 8

    .line 1
    new-instance v7, La/k0;

    .line 2
    .line 3
    move-object v0, v7

    .line 4
    move-object v1, p0

    .line 5
    move v2, p4

    .line 6
    move v3, p5

    .line 7
    move v4, p2

    .line 8
    move v5, p3

    .line 9
    move-object v6, p1

    .line 10
    invoke-direct/range {v0 .. v6}, La/k0;-><init>(Lcom/lituty/megacraftpe/MainActivity;IZIILjava/lang/String;)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v7}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public static synthetic i(Lcom/lituty/megacraftpe/MainActivity;Landroid/net/Uri;)Ljava/io/InputStream;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->P(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private i0()V
    .locals 4

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    const/4 v2, 0x1

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const/4 v0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 v0, 0x0

    .line 14
    :goto_0
    if-eqz v0, :cond_1

    .line 15
    .line 16
    iget-boolean v3, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 17
    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    iget-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 21
    .line 22
    if-eqz v3, :cond_1

    .line 23
    .line 24
    invoke-virtual {v3}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 25
    .line 26
    .line 27
    move-result v3

    .line 28
    if-eqz v3, :cond_1

    .line 29
    .line 30
    iget-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 31
    .line 32
    invoke-virtual {v3}, Landroid/view/View;->hasWindowFocus()Z

    .line 33
    .line 34
    .line 35
    move-result v3

    .line 36
    if-eqz v3, :cond_1

    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    :cond_1
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnButtonAudioFocus(ZZ)V

    .line 40
    .line 41
    .line 42
    return-void
.end method

.method public static synthetic j(Lcom/lituty/megacraftpe/MainActivity;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->b0(I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private j0()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x21

    .line 4
    .line 5
    if-lt v0, v1, :cond_1

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 8
    .line 9
    if-nez v0, :cond_1

    .line 10
    .line 11
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 12
    .line 13
    if-eqz v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 16
    .line 17
    if-nez v0, :cond_0

    .line 18
    .line 19
    new-instance v0, La/l0;

    .line 20
    .line 21
    invoke-direct {v0, p0}, La/l0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 22
    .line 23
    .line 24
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 25
    .line 26
    :cond_0
    invoke-static {p0}, La/X;->a(Lcom/lituty/megacraftpe/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 31
    .line 32
    const v2, 0xf4240

    .line 33
    .line 34
    .line 35
    invoke-static {v0, v2, v1}, La/Y;->a(Landroid/window/OnBackInvokedDispatcher;ILandroid/window/OnBackInvokedCallback;)V

    .line 36
    .line 37
    .line 38
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 39
    .line 40
    if-eqz v0, :cond_1

    .line 41
    .line 42
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 43
    .line 44
    .line 45
    move-result v0

    .line 46
    if-eqz v0, :cond_1

    .line 47
    .line 48
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 49
    .line 50
    invoke-static {v0}, La/Z;->a(Landroid/widget/EditText;)Landroid/window/OnBackInvokedDispatcher;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    if-eqz v0, :cond_1

    .line 55
    .line 56
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 57
    .line 58
    invoke-static {v0, v2, v1}, La/Y;->a(Landroid/window/OnBackInvokedDispatcher;ILandroid/window/OnBackInvokedCallback;)V

    .line 59
    .line 60
    .line 61
    :cond_1
    return-void
.end method

.method public static synthetic k(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->g0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private k0()V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->b:Landroid/hardware/input/InputManager;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getInputDeviceIds()[I

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    array-length v1, v0

    .line 11
    const/4 v2, 0x0

    .line 12
    const/4 v3, 0x0

    .line 13
    :goto_0
    if-ge v3, v1, :cond_2

    .line 14
    .line 15
    aget v4, v0, v3

    .line 16
    .line 17
    iget-object v5, p0, Lcom/lituty/megacraftpe/MainActivity;->b:Landroid/hardware/input/InputManager;

    .line 18
    .line 19
    invoke-virtual {v5, v4}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    .line 20
    .line 21
    .line 22
    move-result-object v4

    .line 23
    if-eqz v4, :cond_1

    .line 24
    .line 25
    invoke-virtual {v4}, Landroid/view/InputDevice;->isVirtual()Z

    .line 26
    .line 27
    .line 28
    move-result v5

    .line 29
    if-nez v5, :cond_1

    .line 30
    .line 31
    invoke-virtual {v4}, Landroid/view/InputDevice;->getSources()I

    .line 32
    .line 33
    .line 34
    move-result v5

    .line 35
    const/16 v6, 0x101

    .line 36
    .line 37
    and-int/2addr v5, v6

    .line 38
    if-ne v5, v6, :cond_1

    .line 39
    .line 40
    invoke-virtual {v4}, Landroid/view/InputDevice;->getKeyboardType()I

    .line 41
    .line 42
    .line 43
    move-result v4

    .line 44
    const/4 v5, 0x2

    .line 45
    if-ne v4, v5, :cond_1

    .line 46
    .line 47
    const/4 v2, 0x1

    .line 48
    goto :goto_1

    .line 49
    :cond_1
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_2
    :goto_1
    invoke-static {v2}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnHardwareKeyboard(Z)V

    .line 53
    .line 54
    .line 55
    return-void
.end method

.method public static synthetic l(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->a0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private l0(Z)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/k;->c()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 9
    .line 10
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 11
    .line 12
    .line 13
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->n0()V

    .line 14
    .line 15
    .line 16
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->j0()V

    .line 17
    .line 18
    .line 19
    if-eqz p1, :cond_1

    .line 20
    .line 21
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 22
    .line 23
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/x;->s()V

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_1
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 28
    .line 29
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/x;->t()V

    .line 30
    .line 31
    .line 32
    :goto_0
    return-void
.end method

.method public static synthetic m(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->e0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private m0()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 6
    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 10
    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-eqz v0, :cond_0

    .line 30
    .line 31
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 32
    .line 33
    const/4 v1, 0x1

    .line 34
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/r;->e(Z)V

    .line 35
    .line 36
    .line 37
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 38
    .line 39
    const/4 v1, 0x0

    .line 40
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/r;->f(Landroid/view/WindowInsets;)V

    .line 41
    .line 42
    .line 43
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 44
    .line 45
    if-eqz v0, :cond_1

    .line 46
    .line 47
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 48
    .line 49
    .line 50
    :cond_1
    return-void
.end method

.method public static synthetic n(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->K()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private n0()V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 6
    .line 7
    if-eqz v1, :cond_1

    .line 8
    .line 9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 14
    .line 15
    .line 16
    move-result-object v1

    .line 17
    invoke-virtual {v1}, Landroid/view/View;->hasWindowFocus()Z

    .line 18
    .line 19
    .line 20
    move-result v1

    .line 21
    if-nez v1, :cond_0

    .line 22
    .line 23
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 24
    .line 25
    if-eqz v1, :cond_1

    .line 26
    .line 27
    invoke-virtual {v1}, Lcom/lituty/megacraftpe/k;->b()Z

    .line 28
    .line 29
    .line 30
    move-result v1

    .line 31
    if-eqz v1, :cond_1

    .line 32
    .line 33
    :cond_0
    const/4 v1, 0x1

    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const/4 v1, 0x0

    .line 36
    :goto_0
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/x;->v(Z)V

    .line 37
    .line 38
    .line 39
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 40
    .line 41
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 42
    .line 43
    .line 44
    :cond_2
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->i0()V

    .line 45
    .line 46
    .line 47
    return-void
.end method

.method public static native nativeOnBackPressed(I)V
.end method

.method public static native nativeOnButtonAudioFocus(ZZ)V
.end method

.method public static native nativeOnDisplayInfo(FFLjava/lang/String;)V
.end method

.method public static native nativeOnHardwareKeyboard(Z)V
.end method

.method public static native nativeOnImeGeometry(IIZ)V
.end method

.method public static native nativeOnInputDone(I)V
.end method

.method public static native nativeOnSkinPicked(Ljava/lang/String;)V
.end method

.method public static native nativeOnSkinPixels([III)V
.end method

.method public static native nativeOnTextChanged(Ljava/lang/String;I)V
.end method

.method public static synthetic o(Lcom/lituty/megacraftpe/MainActivity;Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Lcom/lituty/megacraftpe/MainActivity;->T(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private o0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    const/4 v1, -0x1

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "tr"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v2, "ru"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v2, "pl"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v2, "fr"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v2, "es"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p2

    :pswitch_0
    return-object p4

    :pswitch_1
    return-object p1

    :pswitch_2
    return-object p5

    :pswitch_3
    return-object p6

    :pswitch_4
    return-object p3

    nop

    :sswitch_data_0
    .sparse-switch
        0xcae -> :sswitch_4
        0xccc -> :sswitch_3
        0xdfc -> :sswitch_2
        0xe43 -> :sswitch_1
        0xe7e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static synthetic p(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->Y(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private p0()V
    .locals 3

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-lt v0, v1, :cond_3

    .line 6
    .line 7
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 8
    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    goto :goto_1

    .line 12
    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->a:Z

    .line 21
    .line 22
    if-eqz v1, :cond_1

    .line 23
    .line 24
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 25
    .line 26
    if-eqz v1, :cond_1

    .line 27
    .line 28
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 29
    .line 30
    if-nez v1, :cond_1

    .line 31
    .line 32
    invoke-virtual {v0}, Landroid/view/View;->hasWindowFocus()Z

    .line 33
    .line 34
    .line 35
    move-result v1

    .line 36
    if-eqz v1, :cond_1

    .line 37
    .line 38
    const/4 v1, 0x1

    .line 39
    goto :goto_0

    .line 40
    :cond_1
    const/4 v1, 0x0

    .line 41
    :goto_0
    if-eqz v1, :cond_2

    .line 42
    .line 43
    invoke-static {v0}, La/U;->a(Landroid/view/View;)Z

    .line 44
    .line 45
    .line 46
    move-result v2

    .line 47
    if-nez v2, :cond_2

    .line 48
    .line 49
    invoke-static {v0}, La/V;->a(Landroid/view/View;)V

    .line 50
    .line 51
    .line 52
    goto :goto_1

    .line 53
    :cond_2
    if-nez v1, :cond_3

    .line 54
    .line 55
    invoke-static {v0}, La/U;->a(Landroid/view/View;)Z

    .line 56
    .line 57
    .line 58
    move-result v1

    .line 59
    if-eqz v1, :cond_3

    .line 60
    .line 61
    invoke-static {v0}, La/W;->a(Landroid/view/View;)V

    .line 62
    .line 63
    .line 64
    :cond_3
    :goto_1
    return-void
.end method

.method public static synthetic q(Lcom/lituty/megacraftpe/MainActivity;FFLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/MainActivity;->V(FFLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic r(Lcom/lituty/megacraftpe/MainActivity;Z)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->d0(Z)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic s(IILjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
    .locals 0

    .line 1
    invoke-static/range {p0 .. p7}, Lcom/lituty/megacraftpe/MainActivity;->W(IILjava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic t(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->Z()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic u(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->M(Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic v(Lcom/lituty/megacraftpe/MainActivity;)I
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->Q()I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic w(Lcom/lituty/megacraftpe/MainActivity;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/MainActivity;->U(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method static synthetic x(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->k0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static synthetic y(Lcom/lituty/megacraftpe/MainActivity;)Lcom/lituty/megacraftpe/x;
    .locals 0

    .line 1
    iget-object p0, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 2
    .line 3
    return-object p0
.end method

.method static synthetic z(Lcom/lituty/megacraftpe/MainActivity;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->i0()V

    .line 2
    .line 3
    .line 4
    return-void
.end method


# virtual methods
.method public backgroundGame()V
    .locals 1

    .line 1
    new-instance v0, La/h0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/h0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public communityPoll()[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const-string v0, ""

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/i;->D()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    :goto_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 13
    .line 14
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    return-object v0
.end method

.method public communityRequest(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1
    invoke-static {p2, p3}, Lcom/lituty/megacraftpe/O0;->p(Ljava/lang/String;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    new-instance p1, La/n0;

    .line 8
    .line 9
    invoke-direct {p1, p0, p3, p4}, La/n0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;Ljava/lang/String;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 13
    .line 14
    .line 15
    return-void

    .line 16
    :cond_0
    invoke-static {p2, p3}, Lcom/lituty/megacraftpe/u0;->r(Ljava/lang/String;Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    new-instance p1, La/o0;

    .line 23
    .line 24
    invoke-direct {p1, p0, p4}, La/o0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    invoke-virtual {p0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 32
    .line 33
    if-eqz v0, :cond_2

    .line 34
    .line 35
    const-string v1, "POST"

    .line 36
    .line 37
    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v1

    .line 41
    if-eqz v1, :cond_2

    .line 42
    .line 43
    const-string v1, "/local/mods/import"

    .line 44
    .line 45
    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 46
    .line 47
    .line 48
    move-result v1

    .line 49
    if-eqz v1, :cond_2

    .line 50
    .line 51
    new-instance p2, Lcom/lituty/megacraftpe/e0;

    .line 52
    .line 53
    invoke-direct {p2, p0, v0, p1}, Lcom/lituty/megacraftpe/e0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Lcom/lituty/megacraftpe/i;I)V

    .line 54
    .line 55
    .line 56
    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 57
    .line 58
    .line 59
    return-void

    .line 60
    :cond_2
    if-eqz v0, :cond_3

    .line 61
    .line 62
    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/i;->J(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    :cond_3
    return-void
.end method

.method public declared-synchronized createModReport([B)Ljava/lang/String;
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    const-string p1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 7
    .line 8
    monitor-exit p0

    .line 9
    return-object p1

    .line 10
    :catchall_0
    move-exception p1

    .line 11
    goto :goto_0

    .line 12
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->i:Lcom/lituty/megacraftpe/q0;

    .line 13
    .line 14
    if-nez v0, :cond_1

    .line 15
    .line 16
    new-instance v0, Lcom/lituty/megacraftpe/q0;

    .line 17
    .line 18
    invoke-direct {v0}, Lcom/lituty/megacraftpe/q0;-><init>()V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->i:Lcom/lituty/megacraftpe/q0;

    .line 22
    .line 23
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->i:Lcom/lituty/megacraftpe/q0;

    .line 24
    .line 25
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/q0;->f([B)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    monitor-exit p0

    .line 30
    return-object p1

    .line 31
    :catch_0
    :try_start_2
    const-string p1, ""
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 32
    .line 33
    monitor-exit p0

    .line 34
    return-object p1

    .line 35
    :goto_0
    monitor-exit p0

    .line 36
    throw p1
.end method

.method public createProtocol015Login([B)[B
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->d:Ljava/lang/String;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 4
    .line 5
    .line 6
    const/4 v1, -0x1

    .line 7
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    .line 8
    .line 9
    .line 10
    move-result v2

    .line 11
    sparse-switch v2, :sswitch_data_0

    .line 12
    .line 13
    .line 14
    goto :goto_0

    .line 15
    :sswitch_0
    const-string v2, "tr"

    .line 16
    .line 17
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    if-nez v2, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v1, 0x4

    .line 25
    goto :goto_0

    .line 26
    :sswitch_1
    const-string v2, "ru"

    .line 27
    .line 28
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result v2

    .line 32
    if-nez v2, :cond_1

    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_1
    const/4 v1, 0x3

    .line 36
    goto :goto_0

    .line 37
    :sswitch_2
    const-string v2, "pl"

    .line 38
    .line 39
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 40
    .line 41
    .line 42
    move-result v2

    .line 43
    if-nez v2, :cond_2

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_2
    const/4 v1, 0x2

    .line 47
    goto :goto_0

    .line 48
    :sswitch_3
    const-string v2, "fr"

    .line 49
    .line 50
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 51
    .line 52
    .line 53
    move-result v2

    .line 54
    if-nez v2, :cond_3

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    const/4 v1, 0x1

    .line 58
    goto :goto_0

    .line 59
    :sswitch_4
    const-string v2, "es"

    .line 60
    .line 61
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 62
    .line 63
    .line 64
    move-result v2

    .line 65
    if-nez v2, :cond_4

    .line 66
    .line 67
    goto :goto_0

    .line 68
    :cond_4
    const/4 v1, 0x0

    .line 69
    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 70
    .line 71
    .line 72
    const-string v1, "US"

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :pswitch_0
    const-string v1, "TR"

    .line 76
    .line 77
    goto :goto_1

    .line 78
    :pswitch_1
    const-string v1, "RU"

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :pswitch_2
    const-string v1, "PL"

    .line 82
    .line 83
    goto :goto_1

    .line 84
    :pswitch_3
    const-string v1, "FR"

    .line 85
    .line 86
    goto :goto_1

    .line 87
    :pswitch_4
    const-string v1, "ES"

    .line 88
    .line 89
    :goto_1
    new-instance v2, Ljava/util/Locale;

    .line 90
    .line 91
    invoke-direct {v2, v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    invoke-static {p1, v2}, Lcom/lituty/megacraftpe/F0;->g([BLjava/util/Locale;)[B

    .line 95
    .line 96
    .line 97
    move-result-object p1

    .line 98
    return-object p1

    .line 99
    :sswitch_data_0
    .sparse-switch
        0xcae -> :sswitch_4
        0xccc -> :sswitch_3
        0xdfc -> :sswitch_2
        0xe43 -> :sswitch_1
        0xe7e -> :sswitch_0
    .end sparse-switch

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    .line 105
    .line 106
    .line 107
    .line 108
    .line 109
    .line 110
    .line 111
    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    .line 117
    .line 118
    .line 119
    .line 120
    .line 121
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 1
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x4

    .line 6
    if-ne v0, v1, :cond_0

    .line 7
    .line 8
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/MainActivity;->I(Landroid/view/KeyEvent;)Z

    .line 9
    .line 10
    .line 11
    move-result p1

    .line 12
    return p1

    .line 13
    :cond_0
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    .line 14
    .line 15
    .line 16
    move-result p1

    .line 17
    return p1
.end method

.method public getGameLanguage()Ljava/lang/String;
    .locals 3

    .line 1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 10
    .line 11
    const/16 v2, 0x18

    .line 12
    .line 13
    if-lt v1, v2, :cond_0

    .line 14
    .line 15
    invoke-static {v0}, La/F;->a(Landroid/content/res/Configuration;)Landroid/os/LocaleList;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-static {v0, v1}, La/Q;->a(Landroid/os/LocaleList;I)Ljava/util/Locale;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 26
    .line 27
    :goto_0
    if-nez v0, :cond_1

    .line 28
    .line 29
    const-string v0, ""

    .line 30
    .line 31
    return-object v0

    .line 32
    :cond_1
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v0

    .line 36
    return-object v0
.end method

.method public getGameLocale()Ljava/lang/String;
    .locals 4

    .line 1
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 10
    .line 11
    const/16 v2, 0x18

    .line 12
    .line 13
    if-lt v1, v2, :cond_0

    .line 14
    .line 15
    invoke-static {v0}, La/F;->a(Landroid/content/res/Configuration;)Landroid/os/LocaleList;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-static {v0, v1}, La/Q;->a(Landroid/os/LocaleList;I)Ljava/util/Locale;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;

    .line 26
    .line 27
    :goto_0
    if-nez v0, :cond_1

    .line 28
    .line 29
    const-string v0, "en"

    .line 30
    .line 31
    return-object v0

    .line 32
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    .line 33
    .line 34
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 35
    .line 36
    .line 37
    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v2

    .line 41
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 49
    .line 50
    .line 51
    move-result v2

    .line 52
    if-eqz v2, :cond_2

    .line 53
    .line 54
    const-string v0, ""

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 60
    .line 61
    .line 62
    const-string v3, "-"

    .line 63
    .line 64
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v0

    .line 71
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 72
    .line 73
    .line 74
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v0

    .line 78
    :goto_1
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    .line 80
    .line 81
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 82
    .line 83
    .line 84
    move-result-object v0

    .line 85
    return-object v0
.end method

.method public hideGameKeyboard()V
    .locals 1

    .line 1
    new-instance v0, La/d0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/d0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public javaPackPoll()[B
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->j:Lcom/lituty/megacraftpe/N;

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    new-array v0, v1, [B

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/N;->o()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    array-length v2, v0

    .line 14
    if-lez v2, :cond_1

    .line 15
    .line 16
    return-object v0

    .line 17
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->k:Lcom/lituty/megacraftpe/Y;

    .line 18
    .line 19
    if-nez v0, :cond_2

    .line 20
    .line 21
    new-array v0, v1, [B

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_2
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/Y;->q()[B

    .line 25
    .line 26
    .line 27
    move-result-object v0

    .line 28
    :goto_1
    return-object v0
.end method

.method public javaPackRequest(JJLjava/lang/String;Ljava/lang/String;)Z
    .locals 10

    .line 1
    move-object v0, p0

    .line 2
    iget-object v1, v0, Lcom/lituty/megacraftpe/MainActivity;->k:Lcom/lituty/megacraftpe/Y;

    .line 3
    .line 4
    const/4 v8, 0x0

    .line 5
    const/4 v9, 0x1

    .line 6
    const-wide/16 v2, 0x0

    .line 7
    .line 8
    cmp-long v4, p3, v2

    .line 9
    .line 10
    if-gez v4, :cond_1

    .line 11
    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    move-wide v2, p1

    .line 15
    move-wide v4, p3

    .line 16
    move-object v6, p5

    .line 17
    move-object/from16 v7, p6

    .line 18
    .line 19
    invoke-virtual/range {v1 .. v7}, Lcom/lituty/megacraftpe/Y;->s(JJLjava/lang/String;Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v1

    .line 23
    if-eqz v1, :cond_0

    .line 24
    .line 25
    const/4 v8, 0x1

    .line 26
    :cond_0
    return v8

    .line 27
    :cond_1
    cmp-long v4, p3, v2

    .line 28
    .line 29
    if-nez v4, :cond_2

    .line 30
    .line 31
    if-eqz v1, :cond_2

    .line 32
    .line 33
    const-string v6, ""

    .line 34
    .line 35
    const-string v7, ""

    .line 36
    .line 37
    const-wide/16 v4, 0x0

    .line 38
    .line 39
    move-wide v2, p1

    .line 40
    invoke-virtual/range {v1 .. v7}, Lcom/lituty/megacraftpe/Y;->s(JJLjava/lang/String;Ljava/lang/String;)Z

    .line 41
    .line 42
    .line 43
    :cond_2
    iget-object v1, v0, Lcom/lituty/megacraftpe/MainActivity;->j:Lcom/lituty/megacraftpe/N;

    .line 44
    .line 45
    if-eqz v1, :cond_3

    .line 46
    .line 47
    move-wide v2, p1

    .line 48
    move-wide v4, p3

    .line 49
    move-object v6, p5

    .line 50
    move-object/from16 v7, p6

    .line 51
    .line 52
    invoke-virtual/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->q(JJLjava/lang/String;Ljava/lang/String;)Z

    .line 53
    .line 54
    .line 55
    move-result v1

    .line 56
    if-eqz v1, :cond_3

    .line 57
    .line 58
    const/4 v8, 0x1

    .line 59
    :cond_3
    return v8
.end method

.method public legacyJavaCrypto(I[B)[B
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/b0;->a(I[B)[B

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public musicAssetPoll()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->l:Lcom/lituty/megacraftpe/C0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/C0;->u()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    return-object v0
.end method

.method public musicAssetRequest(JJLjava/lang/String;ILjava/lang/String;)Z
    .locals 8

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->l:Lcom/lituty/megacraftpe/C0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    move-wide v1, p1

    .line 6
    move-wide v3, p3

    .line 7
    move-object v5, p5

    .line 8
    move v6, p6

    .line 9
    move-object v7, p7

    .line 10
    invoke-virtual/range {v0 .. v7}, Lcom/lituty/megacraftpe/C0;->v(JJLjava/lang/String;ILjava/lang/String;)Z

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    const/4 p1, 0x1

    .line 17
    goto :goto_0

    .line 18
    :cond_0
    const/4 p1, 0x0

    .line 19
    :goto_0
    return p1
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 20

    .line 1
    move-object/from16 v8, p0

    .line 2
    .line 3
    move/from16 v0, p1

    .line 4
    .line 5
    move/from16 v1, p2

    .line 6
    .line 7
    move-object/from16 v2, p3

    .line 8
    .line 9
    const-string v9, "MegaCraft"

    .line 10
    .line 11
    invoke-super/range {p0 .. p3}, Landroid/app/NativeActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 12
    .line 13
    .line 14
    iget-object v3, v8, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 15
    .line 16
    if-eqz v3, :cond_0

    .line 17
    .line 18
    invoke-virtual {v3, v0, v1, v2}, Lcom/lituty/megacraftpe/O0;->d(IILandroid/content/Intent;)Z

    .line 19
    .line 20
    .line 21
    move-result v3

    .line 22
    if-eqz v3, :cond_0

    .line 23
    .line 24
    return-void

    .line 25
    :cond_0
    iget-object v3, v8, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 26
    .line 27
    if-eqz v3, :cond_1

    .line 28
    .line 29
    invoke-virtual {v3, v0, v1, v2}, Lcom/lituty/megacraftpe/u0;->d(IILandroid/content/Intent;)Z

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    if-eqz v3, :cond_1

    .line 34
    .line 35
    return-void

    .line 36
    :cond_1
    const/16 v3, 0x3ea

    .line 37
    .line 38
    const/4 v4, -0x1

    .line 39
    const/4 v5, 0x0

    .line 40
    const/4 v10, 0x0

    .line 41
    if-ne v0, v3, :cond_9

    .line 42
    .line 43
    iget v3, v8, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 44
    .line 45
    iput v5, v8, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 46
    .line 47
    iget-object v6, v8, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 48
    .line 49
    if-eqz v3, :cond_8

    .line 50
    .line 51
    if-nez v6, :cond_2

    .line 52
    .line 53
    goto :goto_4

    .line 54
    :cond_2
    if-nez v2, :cond_3

    .line 55
    .line 56
    goto :goto_0

    .line 57
    :cond_3
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 58
    .line 59
    .line 60
    move-result-object v10

    .line 61
    :goto_0
    if-ne v1, v4, :cond_7

    .line 62
    .line 63
    if-nez v10, :cond_4

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_4
    const-string v1, "mod.zip"

    .line 67
    .line 68
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 69
    .line 70
    .line 71
    move-result-object v11

    .line 72
    const-string v0, "_display_name"

    .line 73
    .line 74
    filled-new-array {v0}, [Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object v13

    .line 78
    const/4 v15, 0x0

    .line 79
    const/16 v16, 0x0

    .line 80
    .line 81
    const/4 v14, 0x0

    .line 82
    move-object v12, v10

    .line 83
    invoke-virtual/range {v11 .. v16}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 84
    .line 85
    .line 86
    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 87
    if-eqz v2, :cond_5

    .line 88
    .line 89
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    .line 90
    .line 91
    .line 92
    move-result v0

    .line 93
    if-eqz v0, :cond_5

    .line 94
    .line 95
    invoke-interface {v2, v5}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 96
    .line 97
    .line 98
    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 99
    goto :goto_2

    .line 100
    :catchall_0
    move-exception v0

    .line 101
    move-object v4, v0

    .line 102
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 103
    .line 104
    .line 105
    goto :goto_1

    .line 106
    :catchall_1
    move-exception v0

    .line 107
    move-object v2, v0

    .line 108
    :try_start_3
    invoke-virtual {v4, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 109
    .line 110
    .line 111
    :goto_1
    throw v4

    .line 112
    :cond_5
    :goto_2
    if-eqz v2, :cond_6

    .line 113
    .line 114
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 115
    .line 116
    .line 117
    :catch_0
    :cond_6
    new-instance v0, Lcom/lituty/megacraftpe/j0;

    .line 118
    .line 119
    invoke-direct {v0, v8, v10}, Lcom/lituty/megacraftpe/j0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Landroid/net/Uri;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {v6, v3, v0, v1}, Lcom/lituty/megacraftpe/i;->q(ILcom/lituty/megacraftpe/h;Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    return-void

    .line 126
    :cond_7
    :goto_3
    invoke-virtual {v6, v3}, Lcom/lituty/megacraftpe/i;->h(I)V

    .line 127
    .line 128
    .line 129
    :cond_8
    :goto_4
    return-void

    .line 130
    :cond_9
    const/16 v3, 0x3e9

    .line 131
    .line 132
    if-eq v0, v3, :cond_a

    .line 133
    .line 134
    return-void

    .line 135
    :cond_a
    if-eq v1, v4, :cond_b

    .line 136
    .line 137
    return-void

    .line 138
    :cond_b
    if-nez v2, :cond_c

    .line 139
    .line 140
    invoke-virtual/range {p0 .. p0}, Lcom/lituty/megacraftpe/MainActivity;->showSkinLoadError()V

    .line 141
    .line 142
    .line 143
    return-void

    .line 144
    :cond_c
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    if-nez v0, :cond_d

    .line 149
    .line 150
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    .line 151
    .line 152
    .line 153
    move-result-object v1

    .line 154
    if-eqz v1, :cond_d

    .line 155
    .line 156
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    .line 157
    .line 158
    .line 159
    move-result-object v1

    .line 160
    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    .line 161
    .line 162
    .line 163
    move-result v1

    .line 164
    if-lez v1, :cond_d

    .line 165
    .line 166
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    .line 167
    .line 168
    .line 169
    move-result-object v0

    .line 170
    invoke-virtual {v0, v5}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    .line 171
    .line 172
    .line 173
    move-result-object v0

    .line 174
    invoke-virtual {v0}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    .line 175
    .line 176
    .line 177
    move-result-object v0

    .line 178
    :cond_d
    if-nez v0, :cond_e

    .line 179
    .line 180
    invoke-virtual/range {p0 .. p0}, Lcom/lituty/megacraftpe/MainActivity;->showSkinLoadError()V

    .line 181
    .line 182
    .line 183
    return-void

    .line 184
    :cond_e
    invoke-virtual/range {p3 .. p3}, Landroid/content/Intent;->getFlags()I

    .line 185
    .line 186
    .line 187
    move-result v1

    .line 188
    and-int/lit8 v1, v1, 0x3

    .line 189
    .line 190
    :try_start_4
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 191
    .line 192
    .line 193
    move-result-object v2

    .line 194
    invoke-virtual {v2, v0, v1}, Landroid/content/ContentResolver;->takePersistableUriPermission(Landroid/net/Uri;I)V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 195
    .line 196
    .line 197
    :catch_1
    new-instance v11, Landroid/util/AtomicFile;

    .line 198
    .line 199
    new-instance v1, Ljava/io/File;

    .line 200
    .line 201
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 202
    .line 203
    .line 204
    move-result-object v2

    .line 205
    const-string v3, "player_skin.png"

    .line 206
    .line 207
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 208
    .line 209
    .line 210
    invoke-direct {v11, v1}, Landroid/util/AtomicFile;-><init>(Ljava/io/File;)V

    .line 211
    .line 212
    .line 213
    :try_start_5
    new-instance v12, Landroid/graphics/BitmapFactory$Options;

    .line 214
    .line 215
    invoke-direct {v12}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 216
    .line 217
    .line 218
    const/4 v13, 0x1

    .line 219
    iput-boolean v13, v12, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 220
    .line 221
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 222
    .line 223
    .line 224
    move-result-object v1

    .line 225
    invoke-virtual {v1, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 226
    .line 227
    .line 228
    move-result-object v1
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_2
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 229
    :try_start_6
    invoke-static {v1, v10, v12}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 230
    .line 231
    .line 232
    if-eqz v1, :cond_f

    .line 233
    .line 234
    :try_start_7
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 235
    .line 236
    .line 237
    goto :goto_5

    .line 238
    :catchall_2
    move-exception v0

    .line 239
    goto/16 :goto_d

    .line 240
    .line 241
    :catch_2
    move-exception v0

    .line 242
    move-object v1, v10

    .line 243
    goto/16 :goto_b

    .line 244
    .line 245
    :cond_f
    :goto_5
    iget v1, v12, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 246
    .line 247
    const/16 v2, 0x40

    .line 248
    .line 249
    if-ne v1, v2, :cond_15

    .line 250
    .line 251
    iget v1, v12, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 252
    .line 253
    const/16 v3, 0x20

    .line 254
    .line 255
    if-eq v1, v3, :cond_10

    .line 256
    .line 257
    if-eq v1, v2, :cond_10

    .line 258
    .line 259
    goto/16 :goto_9

    .line 260
    .line 261
    :cond_10
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    .line 262
    .line 263
    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 264
    .line 265
    .line 266
    iput-boolean v5, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 267
    .line 268
    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 269
    .line 270
    .line 271
    move-result-object v2

    .line 272
    invoke-virtual {v2, v0}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 273
    .line 274
    .line 275
    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 276
    :try_start_8
    invoke-static {v2, v10, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 277
    .line 278
    .line 279
    move-result-object v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 280
    if-eqz v2, :cond_11

    .line 281
    .line 282
    :try_start_9
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 283
    .line 284
    .line 285
    goto :goto_6

    .line 286
    :catchall_3
    move-exception v0

    .line 287
    move-object v10, v1

    .line 288
    goto/16 :goto_d

    .line 289
    .line 290
    :catch_3
    move-exception v0

    .line 291
    goto/16 :goto_b

    .line 292
    .line 293
    :cond_11
    :goto_6
    if-eqz v1, :cond_13

    .line 294
    .line 295
    invoke-virtual {v11}, Landroid/util/AtomicFile;->startWrite()Ljava/io/FileOutputStream;

    .line 296
    .line 297
    .line 298
    move-result-object v2
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 299
    :try_start_a
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    .line 300
    .line 301
    const/16 v3, 0x64

    .line 302
    .line 303
    invoke-virtual {v1, v0, v3, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 304
    .line 305
    .line 306
    move-result v0

    .line 307
    if-eqz v0, :cond_12

    .line 308
    .line 309
    invoke-virtual {v11, v2}, Landroid/util/AtomicFile;->finishWrite(Ljava/io/FileOutputStream;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_4
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    .line 310
    .line 311
    .line 312
    :try_start_b
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    .line 313
    .line 314
    .line 315
    move-result v0

    .line 316
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    .line 317
    .line 318
    .line 319
    move-result v2

    .line 320
    mul-int v3, v0, v2

    .line 321
    .line 322
    new-array v3, v3, [I

    .line 323
    .line 324
    const/16 v16, 0x0

    .line 325
    .line 326
    const/16 v17, 0x0

    .line 327
    .line 328
    const/4 v14, 0x0

    .line 329
    move-object v12, v1

    .line 330
    move-object v13, v3

    .line 331
    move v15, v0

    .line 332
    move/from16 v18, v0

    .line 333
    .line 334
    move/from16 v19, v2

    .line 335
    .line 336
    invoke-virtual/range {v12 .. v19}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 337
    .line 338
    .line 339
    invoke-static {v3, v0, v2}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnSkinPixels([III)V

    .line 340
    .line 341
    .line 342
    new-instance v3, Ljava/lang/StringBuilder;

    .line 343
    .line 344
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 345
    .line 346
    .line 347
    const-string v4, "Skin decoded and queued: "

    .line 348
    .line 349
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 350
    .line 351
    .line 352
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 353
    .line 354
    .line 355
    const-string v0, "x"

    .line 356
    .line 357
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 358
    .line 359
    .line 360
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 361
    .line 362
    .line 363
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 364
    .line 365
    .line 366
    move-result-object v0

    .line 367
    invoke-static {v9, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_3
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 368
    .line 369
    .line 370
    :goto_7
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->recycle()V

    .line 371
    .line 372
    .line 373
    goto/16 :goto_c

    .line 374
    .line 375
    :catch_4
    move-exception v0

    .line 376
    move-object v10, v2

    .line 377
    goto :goto_b

    .line 378
    :cond_12
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    .line 379
    .line 380
    const-string v3, "Cannot encode PNG skin"

    .line 381
    .line 382
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 383
    .line 384
    .line 385
    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_4
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    .line 386
    :cond_13
    :try_start_d
    new-instance v0, Ljava/io/IOException;

    .line 387
    .line 388
    const-string v2, "Cannot decode skin"

    .line 389
    .line 390
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 391
    .line 392
    .line 393
    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_3
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .line 394
    :catchall_4
    move-exception v0

    .line 395
    move-object v1, v0

    .line 396
    if-eqz v2, :cond_14

    .line 397
    .line 398
    :try_start_e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 399
    .line 400
    .line 401
    goto :goto_8

    .line 402
    :catchall_5
    move-exception v0

    .line 403
    move-object v2, v0

    .line 404
    :try_start_f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 405
    .line 406
    .line 407
    :cond_14
    :goto_8
    throw v1

    .line 408
    :cond_15
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    .line 409
    .line 410
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 411
    .line 412
    .line 413
    const-string v2, "\u041d\u0443\u0436\u0435\u043d \u0441\u043a\u0438\u043d 64\u00d732 \u0438\u043b\u0438 64\u00d764. \u0412\u044b\u0431\u0440\u0430\u043d\u043e: "

    .line 414
    .line 415
    const-string v3, "Use a 64\u00d732 or 64\u00d764 skin. Selected: "

    .line 416
    .line 417
    const-string v4, "Usa un aspecto de 64\u00d732 o 64\u00d764. Seleccionado: "

    .line 418
    .line 419
    const-string v5, "64\u00d732 veya 64\u00d764 g\u00f6r\u00fcn\u00fcm kullan\u0131n. Se\u00e7ilen: "

    .line 420
    .line 421
    const-string v6, "U\u017cyj sk\u00f3rki 64\u00d732 lub 64\u00d764. Wybrano: "

    .line 422
    .line 423
    const-string v7, "Utilisez une apparence de 64\u00d732 ou 64\u00d764. S\u00e9lection : "

    .line 424
    .line 425
    move-object/from16 v1, p0

    .line 426
    .line 427
    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/MainActivity;->o0(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 428
    .line 429
    .line 430
    move-result-object v1

    .line 431
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 432
    .line 433
    .line 434
    iget v1, v12, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 435
    .line 436
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 437
    .line 438
    .line 439
    const-string v1, "\u00d7"

    .line 440
    .line 441
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 442
    .line 443
    .line 444
    iget v1, v12, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 445
    .line 446
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 447
    .line 448
    .line 449
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 450
    .line 451
    .line 452
    move-result-object v0

    .line 453
    invoke-static {v8, v0, v13}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    .line 454
    .line 455
    .line 456
    move-result-object v0

    .line 457
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_2
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 458
    .line 459
    .line 460
    return-void

    .line 461
    :catchall_6
    move-exception v0

    .line 462
    move-object v2, v0

    .line 463
    if-eqz v1, :cond_16

    .line 464
    .line 465
    :try_start_10
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 466
    .line 467
    .line 468
    goto :goto_a

    .line 469
    :catchall_7
    move-exception v0

    .line 470
    move-object v1, v0

    .line 471
    :try_start_11
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 472
    .line 473
    .line 474
    :cond_16
    :goto_a
    throw v2
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_2
    .catchall {:try_start_11 .. :try_end_11} :catchall_2

    .line 475
    :goto_b
    if-eqz v10, :cond_17

    .line 476
    .line 477
    :try_start_12
    invoke-virtual {v11, v10}, Landroid/util/AtomicFile;->failWrite(Ljava/io/FileOutputStream;)V

    .line 478
    .line 479
    .line 480
    :cond_17
    const-string v2, "Skin import failed"

    .line 481
    .line 482
    invoke-static {v9, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 483
    .line 484
    .line 485
    invoke-virtual/range {p0 .. p0}, Lcom/lituty/megacraftpe/MainActivity;->showSkinLoadError()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_3

    .line 486
    .line 487
    .line 488
    if-eqz v1, :cond_18

    .line 489
    .line 490
    goto :goto_7

    .line 491
    :cond_18
    :goto_c
    return-void

    .line 492
    :goto_d
    if-eqz v10, :cond_19

    .line 493
    .line 494
    invoke-virtual {v10}, Landroid/graphics/Bitmap;->recycle()V

    .line 495
    .line 496
    .line 497
    :cond_19
    goto :goto_f

    .line 498
    :goto_e
    throw v0

    .line 499
    :goto_f
    goto :goto_e
.end method

.method public onBackPressed()V
    .locals 1

    .line 1
    const/4 v0, 0x2

    .line 2
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/MainActivity;->H(I)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 0

    .line 1
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 2
    .line 3
    .line 4
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 5
    .line 6
    if-nez p1, :cond_1

    .line 7
    .line 8
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 9
    .line 10
    if-eqz p1, :cond_1

    .line 11
    .line 12
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 13
    .line 14
    if-eqz p1, :cond_0

    .line 15
    .line 16
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/H;->j()V

    .line 17
    .line 18
    .line 19
    :cond_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->m0()V

    .line 20
    .line 21
    .line 22
    :cond_1
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 8

    .line 1
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onCreate(Landroid/os/Bundle;)V

    .line 2
    .line 3
    .line 4
    if-eqz p1, :cond_0

    .line 5
    .line 6
    const-string v0, "megacraft.worldFileId"

    .line 7
    .line 8
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    new-instance v0, Lcom/lituty/megacraftpe/O0;

    .line 15
    .line 16
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/O0;-><init>(Landroid/app/Activity;)V

    .line 17
    .line 18
    .line 19
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 20
    .line 21
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/O0;->n(Landroid/os/Bundle;)V

    .line 22
    .line 23
    .line 24
    :cond_0
    if-eqz p1, :cond_1

    .line 25
    .line 26
    const-string v0, "megacraft.fileTransfer"

    .line 27
    .line 28
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    .line 29
    .line 30
    .line 31
    move-result v0

    .line 32
    if-eqz v0, :cond_1

    .line 33
    .line 34
    new-instance v0, Lcom/lituty/megacraftpe/u0;

    .line 35
    .line 36
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/u0;-><init>(Landroid/app/Activity;)V

    .line 37
    .line 38
    .line 39
    iput-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 40
    .line 41
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/u0;->p(Landroid/os/Bundle;)V

    .line 42
    .line 43
    .line 44
    :cond_1
    const/4 v0, 0x0

    .line 45
    if-eqz p1, :cond_2

    .line 46
    .line 47
    const-string v1, "megacraft.pendingModImport"

    .line 48
    .line 49
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    iput p1, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 54
    .line 55
    :cond_2
    new-instance p1, Lcom/lituty/megacraftpe/i;

    .line 56
    .line 57
    invoke-direct {p1, p0}, Lcom/lituty/megacraftpe/i;-><init>(Landroid/content/Context;)V

    .line 58
    .line 59
    .line 60
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 61
    .line 62
    new-instance p1, Lcom/lituty/megacraftpe/K0;

    .line 63
    .line 64
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 65
    .line 66
    .line 67
    move-result-object v1

    .line 68
    invoke-direct {p1, v1}, Lcom/lituty/megacraftpe/K0;-><init>(Ljava/io/File;)V

    .line 69
    .line 70
    .line 71
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->h:Lcom/lituty/megacraftpe/K0;

    .line 72
    .line 73
    new-instance p1, Lcom/lituty/megacraftpe/N;

    .line 74
    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 76
    .line 77
    .line 78
    move-result-object v1

    .line 79
    invoke-direct {p1, v1}, Lcom/lituty/megacraftpe/N;-><init>(Ljava/io/File;)V

    .line 80
    .line 81
    .line 82
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->j:Lcom/lituty/megacraftpe/N;

    .line 83
    .line 84
    new-instance p1, Lcom/lituty/megacraftpe/Y;

    .line 85
    .line 86
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 87
    .line 88
    .line 89
    move-result-object v1

    .line 90
    new-instance v2, Lcom/lituty/megacraftpe/f0;

    .line 91
    .line 92
    invoke-direct {v2}, Lcom/lituty/megacraftpe/f0;-><init>()V

    .line 93
    .line 94
    .line 95
    invoke-direct {p1, v1, v2}, Lcom/lituty/megacraftpe/Y;-><init>(Ljava/io/File;Lcom/lituty/megacraftpe/V;)V

    .line 96
    .line 97
    .line 98
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->k:Lcom/lituty/megacraftpe/Y;

    .line 99
    .line 100
    new-instance p1, Lcom/lituty/megacraftpe/C0;

    .line 101
    .line 102
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 103
    .line 104
    .line 105
    move-result-object v1

    .line 106
    invoke-direct {p1, v1}, Lcom/lituty/megacraftpe/C0;-><init>(Ljava/io/File;)V

    .line 107
    .line 108
    .line 109
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->l:Lcom/lituty/megacraftpe/C0;

    .line 110
    .line 111
    sget-object p1, Lcom/lituty/megacraftpe/G;->e:Lcom/lituty/megacraftpe/G;

    .line 112
    .line 113
    new-instance v1, Lcom/lituty/megacraftpe/H;

    .line 114
    .line 115
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 116
    .line 117
    .line 118
    move-result-object v2

    .line 119
    invoke-direct {v1, v2, p1}, Lcom/lituty/megacraftpe/H;-><init>(Landroid/view/Window;Lcom/lituty/megacraftpe/G;)V

    .line 120
    .line 121
    .line 122
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 123
    .line 124
    new-instance p1, Lcom/lituty/megacraftpe/m;

    .line 125
    .line 126
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 127
    .line 128
    .line 129
    move-result-object v1

    .line 130
    const-string v2, "display"

    .line 131
    .line 132
    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 133
    .line 134
    .line 135
    move-result-object v2

    .line 136
    check-cast v2, Landroid/hardware/display/DisplayManager;

    .line 137
    .line 138
    new-instance v3, Lcom/lituty/megacraftpe/g0;

    .line 139
    .line 140
    invoke-direct {v3, p0}, Lcom/lituty/megacraftpe/g0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 141
    .line 142
    .line 143
    invoke-direct {p1, v1, v2, v3}, Lcom/lituty/megacraftpe/m;-><init>(Landroid/view/Window;Landroid/hardware/display/DisplayManager;Lcom/lituty/megacraftpe/l;)V

    .line 144
    .line 145
    .line 146
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 147
    .line 148
    new-instance p1, Lcom/lituty/megacraftpe/l0;

    .line 149
    .line 150
    invoke-direct {p1, p0, p0}, Lcom/lituty/megacraftpe/l0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Landroid/content/Context;)V

    .line 151
    .line 152
    .line 153
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 154
    .line 155
    const/4 v1, 0x1

    .line 156
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 157
    .line 158
    .line 159
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 160
    .line 161
    invoke-virtual {p1, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    .line 162
    .line 163
    .line 164
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 165
    .line 166
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCursorVisible(Z)V

    .line 167
    .line 168
    .line 169
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 170
    .line 171
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 172
    .line 173
    .line 174
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 175
    .line 176
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setHighlightColor(I)V

    .line 177
    .line 178
    .line 179
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 180
    .line 181
    const/16 v2, 0x1a

    .line 182
    .line 183
    if-lt p1, v2, :cond_3

    .line 184
    .line 185
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 186
    .line 187
    const/4 v3, 0x2

    .line 188
    invoke-static {v2, v3}, La/G;->a(Landroid/widget/EditText;I)V

    .line 189
    .line 190
    .line 191
    :cond_3
    const/16 v2, 0x21

    .line 192
    .line 193
    if-lt p1, v2, :cond_4

    .line 194
    .line 195
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 196
    .line 197
    invoke-static {v2, v0}, La/H;->a(Landroid/widget/EditText;Z)V

    .line 198
    .line 199
    .line 200
    :cond_4
    const/16 v2, 0x15

    .line 201
    .line 202
    if-lt p1, v2, :cond_5

    .line 203
    .line 204
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 205
    .line 206
    invoke-static {v2, v1}, La/I;->a(Landroid/widget/EditText;Z)V

    .line 207
    .line 208
    .line 209
    :cond_5
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 210
    .line 211
    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 212
    .line 213
    .line 214
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 215
    .line 216
    invoke-virtual {v2, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    .line 217
    .line 218
    .line 219
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 220
    .line 221
    const/16 v3, 0x8

    .line 222
    .line 223
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 224
    .line 225
    .line 226
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 227
    .line 228
    const v3, 0x10000006

    .line 229
    .line 230
    .line 231
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setImeOptions(I)V

    .line 232
    .line 233
    .line 234
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    .line 235
    .line 236
    .line 237
    move-result-object v2

    .line 238
    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 239
    .line 240
    .line 241
    move-result-object v2

    .line 242
    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    .line 243
    .line 244
    const/high16 v3, 0x42400000    # 48.0f

    .line 245
    .line 246
    mul-float v3, v3, v2

    .line 247
    .line 248
    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    .line 249
    .line 250
    .line 251
    move-result v3

    .line 252
    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    .line 253
    .line 254
    .line 255
    move-result v3

    .line 256
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 257
    .line 258
    const/16 v5, 0x31

    .line 259
    .line 260
    invoke-direct {v4, v3, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 261
    .line 262
    .line 263
    const/high16 v3, 0x42000000    # 32.0f

    .line 264
    .line 265
    mul-float v2, v2, v3

    .line 266
    .line 267
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 268
    .line 269
    .line 270
    move-result v2

    .line 271
    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 272
    .line 273
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 274
    .line 275
    invoke-virtual {p0, v2, v4}, Landroid/app/Activity;->addContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    .line 277
    .line 278
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 279
    .line 280
    .line 281
    move-result-object v2

    .line 282
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 283
    .line 284
    .line 285
    move-result-object v2

    .line 286
    new-instance v3, Lcom/lituty/megacraftpe/k;

    .line 287
    .line 288
    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    .line 289
    .line 290
    .line 291
    move-result-object v5

    .line 292
    iget-object v6, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 293
    .line 294
    invoke-direct {v3, v5, v2, v6, v4}, Lcom/lituty/megacraftpe/k;-><init>(Landroid/view/WindowManager;Landroid/view/View;Landroid/widget/EditText;Landroid/widget/FrameLayout$LayoutParams;)V

    .line 295
    .line 296
    .line 297
    iput-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 298
    .line 299
    new-instance v3, Lcom/lituty/megacraftpe/r;

    .line 300
    .line 301
    new-instance v4, Lcom/lituty/megacraftpe/h0;

    .line 302
    .line 303
    invoke-direct {v4, p0}, Lcom/lituty/megacraftpe/h0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 304
    .line 305
    .line 306
    new-instance v5, Lcom/lituty/megacraftpe/i0;

    .line 307
    .line 308
    invoke-direct {v5, p0}, Lcom/lituty/megacraftpe/i0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 309
    .line 310
    .line 311
    invoke-direct {v3, v2, v4, v5}, Lcom/lituty/megacraftpe/r;-><init>(Landroid/view/View;Lcom/lituty/megacraftpe/q;Lcom/lituty/megacraftpe/p;)V

    .line 312
    .line 313
    .line 314
    iput-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 315
    .line 316
    new-instance v3, Lcom/lituty/megacraftpe/x;

    .line 317
    .line 318
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 319
    .line 320
    .line 321
    move-result-object v4

    .line 322
    iget-object v5, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 323
    .line 324
    const-string v6, "input_method"

    .line 325
    .line 326
    invoke-virtual {p0, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 327
    .line 328
    .line 329
    move-result-object v6

    .line 330
    check-cast v6, Landroid/view/inputmethod/InputMethodManager;

    .line 331
    .line 332
    new-instance v7, La/q0;

    .line 333
    .line 334
    invoke-direct {v7, p0}, La/q0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 335
    .line 336
    .line 337
    invoke-direct {v3, v4, v5, v6, v7}, Lcom/lituty/megacraftpe/x;-><init>(Landroid/view/Window;Landroid/widget/EditText;Landroid/view/inputmethod/InputMethodManager;Ljava/lang/Runnable;)V

    .line 338
    .line 339
    .line 340
    iput-object v3, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 341
    .line 342
    iget-boolean v4, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 343
    .line 344
    if-eqz v4, :cond_6

    .line 345
    .line 346
    invoke-virtual {v2}, Landroid/view/View;->hasWindowFocus()Z

    .line 347
    .line 348
    .line 349
    move-result v4

    .line 350
    if-eqz v4, :cond_6

    .line 351
    .line 352
    const/4 v0, 0x1

    .line 353
    :cond_6
    invoke-virtual {v3, v0}, Lcom/lituty/megacraftpe/x;->v(Z)V

    .line 354
    .line 355
    .line 356
    const/16 v0, 0x14

    .line 357
    .line 358
    if-lt p1, v0, :cond_7

    .line 359
    .line 360
    new-instance p1, La/r0;

    .line 361
    .line 362
    invoke-direct {p1, p0}, La/r0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 363
    .line 364
    .line 365
    invoke-static {v2, p1}, La/a0;->a(Landroid/view/View;Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 366
    .line 367
    .line 368
    :cond_7
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 369
    .line 370
    new-instance v0, Lcom/lituty/megacraftpe/m0;

    .line 371
    .line 372
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/m0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 373
    .line 374
    .line 375
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 376
    .line 377
    .line 378
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->o:Landroid/widget/EditText;

    .line 379
    .line 380
    new-instance v0, La/p0;

    .line 381
    .line 382
    invoke-direct {v0, p0}, La/p0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 383
    .line 384
    .line 385
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 386
    .line 387
    .line 388
    return-void
.end method

.method protected onDestroy()V
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 4
    .line 5
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->i:Lcom/lituty/megacraftpe/q0;

    .line 6
    .line 7
    if-eqz v1, :cond_0

    .line 8
    .line 9
    invoke-virtual {v1}, Lcom/lituty/megacraftpe/q0;->close()V

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    goto/16 :goto_1

    .line 15
    .line 16
    :cond_0
    :goto_0
    const/4 v1, 0x0

    .line 17
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->i:Lcom/lituty/megacraftpe/q0;

    .line 18
    .line 19
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->i0()V

    .line 21
    .line 22
    .line 23
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 24
    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/a0;->a()V

    .line 28
    .line 29
    .line 30
    :cond_1
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 31
    .line 32
    if-eqz v2, :cond_2

    .line 33
    .line 34
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/O0;->close()V

    .line 35
    .line 36
    .line 37
    :cond_2
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 38
    .line 39
    if-eqz v2, :cond_3

    .line 40
    .line 41
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/u0;->f()V

    .line 42
    .line 43
    .line 44
    :cond_3
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->h:Lcom/lituty/megacraftpe/K0;

    .line 45
    .line 46
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->h:Lcom/lituty/megacraftpe/K0;

    .line 47
    .line 48
    if-eqz v2, :cond_4

    .line 49
    .line 50
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/K0;->close()V

    .line 51
    .line 52
    .line 53
    :cond_4
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->j:Lcom/lituty/megacraftpe/N;

    .line 54
    .line 55
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->j:Lcom/lituty/megacraftpe/N;

    .line 56
    .line 57
    if-eqz v2, :cond_5

    .line 58
    .line 59
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/N;->close()V

    .line 60
    .line 61
    .line 62
    :cond_5
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->k:Lcom/lituty/megacraftpe/Y;

    .line 63
    .line 64
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->k:Lcom/lituty/megacraftpe/Y;

    .line 65
    .line 66
    if-eqz v2, :cond_6

    .line 67
    .line 68
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/Y;->close()V

    .line 69
    .line 70
    .line 71
    :cond_6
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->l:Lcom/lituty/megacraftpe/C0;

    .line 72
    .line 73
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->l:Lcom/lituty/megacraftpe/C0;

    .line 74
    .line 75
    if-eqz v2, :cond_7

    .line 76
    .line 77
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/C0;->close()V

    .line 78
    .line 79
    .line 80
    :cond_7
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 81
    .line 82
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->e:Lcom/lituty/megacraftpe/i;

    .line 83
    .line 84
    if-eqz v2, :cond_8

    .line 85
    .line 86
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/i;->close()V

    .line 87
    .line 88
    .line 89
    :cond_8
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->G()V

    .line 90
    .line 91
    .line 92
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 93
    .line 94
    const/4 v3, 0x0

    .line 95
    if-eqz v2, :cond_9

    .line 96
    .line 97
    invoke-virtual {v2, v3}, Lcom/lituty/megacraftpe/k;->a(Z)V

    .line 98
    .line 99
    .line 100
    :cond_9
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 101
    .line 102
    if-eqz v2, :cond_a

    .line 103
    .line 104
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/x;->o()V

    .line 105
    .line 106
    .line 107
    :cond_a
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 108
    .line 109
    if-eqz v2, :cond_b

    .line 110
    .line 111
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/r;->b()V

    .line 112
    .line 113
    .line 114
    :cond_b
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 115
    .line 116
    const/16 v4, 0x14

    .line 117
    .line 118
    if-lt v2, v4, :cond_c

    .line 119
    .line 120
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 121
    .line 122
    .line 123
    move-result-object v4

    .line 124
    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    invoke-static {v4, v1}, La/a0;->a(Landroid/view/View;Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 129
    .line 130
    .line 131
    :cond_c
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->t:Z

    .line 132
    .line 133
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 134
    .line 135
    if-eqz v0, :cond_d

    .line 136
    .line 137
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/H;->h()V

    .line 138
    .line 139
    .line 140
    :cond_d
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 141
    .line 142
    if-eqz v0, :cond_e

    .line 143
    .line 144
    invoke-virtual {v0, v3}, Lcom/lituty/megacraftpe/m;->f(Z)V

    .line 145
    .line 146
    .line 147
    :cond_e
    iput-boolean v3, p0, Lcom/lituty/megacraftpe/MainActivity;->s:Z

    .line 148
    .line 149
    const/16 v0, 0x21

    .line 150
    .line 151
    if-lt v2, v0, :cond_f

    .line 152
    .line 153
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 154
    .line 155
    if-eqz v0, :cond_f

    .line 156
    .line 157
    invoke-static {p0}, La/X;->a(Lcom/lituty/megacraftpe/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    .line 158
    .line 159
    .line 160
    move-result-object v0

    .line 161
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 162
    .line 163
    invoke-static {v0, v1}, La/b0;->a(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    .line 164
    .line 165
    .line 166
    :cond_f
    invoke-super {p0}, Landroid/app/NativeActivity;->onDestroy()V

    .line 167
    .line 168
    .line 169
    return-void

    .line 170
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 171
    throw v0
.end method

.method protected onPause()V
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 3
    .line 4
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->b:Landroid/hardware/input/InputManager;

    .line 5
    .line 6
    if-eqz v1, :cond_0

    .line 7
    .line 8
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->c:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Landroid/hardware/input/InputManager;->unregisterInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;)V

    .line 11
    .line 12
    .line 13
    :cond_0
    const/4 v1, 0x0

    .line 14
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->b:Landroid/hardware/input/InputManager;

    .line 15
    .line 16
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 17
    .line 18
    .line 19
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->i0()V

    .line 20
    .line 21
    .line 22
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 23
    .line 24
    if-eqz v1, :cond_1

    .line 25
    .line 26
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/a0;->b(Z)V

    .line 27
    .line 28
    .line 29
    :cond_1
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 30
    .line 31
    if-eqz v1, :cond_2

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/H;->v(Z)V

    .line 34
    .line 35
    .line 36
    :cond_2
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->z:Lcom/lituty/megacraftpe/x;

    .line 37
    .line 38
    if-eqz v1, :cond_3

    .line 39
    .line 40
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/x;->v(Z)V

    .line 41
    .line 42
    .line 43
    :cond_3
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->A:Lcom/lituty/megacraftpe/k;

    .line 44
    .line 45
    if-eqz v1, :cond_4

    .line 46
    .line 47
    const/4 v2, 0x1

    .line 48
    invoke-virtual {v1, v2}, Lcom/lituty/megacraftpe/k;->a(Z)V

    .line 49
    .line 50
    .line 51
    :cond_4
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->y:Lcom/lituty/megacraftpe/r;

    .line 52
    .line 53
    if-eqz v1, :cond_5

    .line 54
    .line 55
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/r;->e(Z)V

    .line 56
    .line 57
    .line 58
    :cond_5
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 59
    .line 60
    if-eqz v1, :cond_6

    .line 61
    .line 62
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/m;->f(Z)V

    .line 63
    .line 64
    .line 65
    :cond_6
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->v:Z

    .line 66
    .line 67
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 68
    .line 69
    const/16 v1, 0x21

    .line 70
    .line 71
    if-lt v0, v1, :cond_7

    .line 72
    .line 73
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 74
    .line 75
    if-eqz v0, :cond_7

    .line 76
    .line 77
    invoke-static {p0}, La/X;->a(Lcom/lituty/megacraftpe/MainActivity;)Landroid/window/OnBackInvokedDispatcher;

    .line 78
    .line 79
    .line 80
    move-result-object v0

    .line 81
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->r:Landroid/window/OnBackInvokedCallback;

    .line 82
    .line 83
    invoke-static {v0, v1}, La/b0;->a(Landroid/window/OnBackInvokedDispatcher;Landroid/window/OnBackInvokedCallback;)V

    .line 84
    .line 85
    .line 86
    :cond_7
    invoke-super {p0}, Landroid/app/NativeActivity;->onPause()V

    .line 87
    .line 88
    .line 89
    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 1
    invoke-super {p0}, Landroid/app/NativeActivity;->onResume()V

    .line 2
    .line 3
    .line 4
    const/4 v0, 0x1

    .line 5
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 6
    .line 7
    const-string v1, "input"

    .line 8
    .line 9
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    check-cast v1, Landroid/hardware/input/InputManager;

    .line 14
    .line 15
    iput-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->b:Landroid/hardware/input/InputManager;

    .line 16
    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    iget-object v2, p0, Lcom/lituty/megacraftpe/MainActivity;->c:Landroid/hardware/input/InputManager$InputDeviceListener;

    .line 20
    .line 21
    const/4 v3, 0x0

    .line 22
    invoke-virtual {v1, v2, v3}, Landroid/hardware/input/InputManager;->registerInputDeviceListener(Landroid/hardware/input/InputManager$InputDeviceListener;Landroid/os/Handler;)V

    .line 23
    .line 24
    .line 25
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->k0()V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 v1, 0x0

    .line 30
    invoke-static {v1}, Lcom/lituty/megacraftpe/MainActivity;->nativeOnHardwareKeyboard(Z)V

    .line 31
    .line 32
    .line 33
    :goto_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 34
    .line 35
    .line 36
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->m:Lcom/lituty/megacraftpe/a0;

    .line 37
    .line 38
    if-eqz v1, :cond_1

    .line 39
    .line 40
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/a0;->b(Z)V

    .line 41
    .line 42
    .line 43
    :cond_1
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 44
    .line 45
    if-eqz v1, :cond_2

    .line 46
    .line 47
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    .line 48
    .line 49
    .line 50
    move-result-object v2

    .line 51
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 52
    .line 53
    .line 54
    move-result-object v2

    .line 55
    invoke-virtual {v2}, Landroid/view/View;->hasWindowFocus()Z

    .line 56
    .line 57
    .line 58
    move-result v2

    .line 59
    invoke-virtual {v1, v2}, Lcom/lituty/megacraftpe/H;->v(Z)V

    .line 60
    .line 61
    .line 62
    :cond_2
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->n0()V

    .line 63
    .line 64
    .line 65
    iget-object v1, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 66
    .line 67
    if-eqz v1, :cond_3

    .line 68
    .line 69
    invoke-virtual {v1, v0}, Lcom/lituty/megacraftpe/m;->f(Z)V

    .line 70
    .line 71
    .line 72
    :cond_3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->j0()V

    .line 73
    .line 74
    .line 75
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->m0()V

    .line 76
    .line 77
    .line 78
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    const-string v0, "megacraft.pendingModImport"

    .line 2
    .line 3
    iget v1, p0, Lcom/lituty/megacraftpe/MainActivity;->n:I

    .line 4
    .line 5
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->f:Lcom/lituty/megacraftpe/O0;

    .line 9
    .line 10
    if-eqz v0, :cond_0

    .line 11
    .line 12
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/O0;->r(Landroid/os/Bundle;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->g:Lcom/lituty/megacraftpe/u0;

    .line 16
    .line 17
    if-eqz v0, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/u0;->s(Landroid/os/Bundle;)V

    .line 20
    .line 21
    .line 22
    :cond_1
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->onWindowFocusChanged(Z)V

    .line 2
    .line 3
    .line 4
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->p0()V

    .line 5
    .line 6
    .line 7
    if-eqz p1, :cond_2

    .line 8
    .line 9
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 10
    .line 11
    if-eqz p1, :cond_0

    .line 12
    .line 13
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/MainActivity;->u:Z

    .line 14
    .line 15
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/H;->v(Z)V

    .line 16
    .line 17
    .line 18
    :cond_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->n0()V

    .line 19
    .line 20
    .line 21
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 22
    .line 23
    if-eqz p1, :cond_1

    .line 24
    .line 25
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/m;->a()V

    .line 26
    .line 27
    .line 28
    :cond_1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->j0()V

    .line 29
    .line 30
    .line 31
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->m0()V

    .line 32
    .line 33
    .line 34
    goto :goto_0

    .line 35
    :cond_2
    iget-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->x:Lcom/lituty/megacraftpe/H;

    .line 36
    .line 37
    if-eqz p1, :cond_3

    .line 38
    .line 39
    const/4 v0, 0x0

    .line 40
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/H;->v(Z)V

    .line 41
    .line 42
    .line 43
    :cond_3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/MainActivity;->n0()V

    .line 44
    .line 45
    .line 46
    :goto_0
    return-void
.end method

.method public openModReport(Ljava/lang/String;)V
    .locals 1

    .line 1
    new-instance v0, La/c0;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, La/c0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public pickGameKeyboard(Ljava/lang/String;III)V
    .locals 6

    .line 1
    const/4 v5, 0x1

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move v2, p2

    .line 5
    move v3, p3

    .line 6
    move v4, p4

    .line 7
    invoke-direct/range {v0 .. v5}, Lcom/lituty/megacraftpe/MainActivity;->h0(Ljava/lang/String;IIIZ)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public pickSkinImage()V
    .locals 1

    .line 1
    new-instance v0, La/m0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/m0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public protocol113Crypto(I[B)[B
    .locals 0

    .line 1
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/H0;->b(I[B)[B

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    return-object p1
.end method

.method public serverModPoll()[B
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->h:Lcom/lituty/megacraftpe/K0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    const/4 v0, 0x0

    .line 6
    new-array v0, v0, [B

    .line 7
    .line 8
    goto :goto_0

    .line 9
    :cond_0
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/K0;->j()[B

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    :goto_0
    return-object v0
.end method

.method public serverModRequest(JLjava/lang/String;)Z
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->h:Lcom/lituty/megacraftpe/K0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0, p1, p2, p3}, Lcom/lituty/megacraftpe/K0;->m(JLjava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result p1

    .line 9
    if-eqz p1, :cond_0

    .line 10
    .line 11
    const/4 p1, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 p1, 0x0

    .line 14
    :goto_0
    return p1
.end method

.method public setGameFrameRate(I)V
    .locals 1

    .line 1
    new-instance v0, La/j0;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, La/j0;-><init>(Lcom/lituty/megacraftpe/MainActivity;I)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public setGamePointerCapture(Z)V
    .locals 2

    .line 1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 2
    .line 3
    const/16 v1, 0x1a

    .line 4
    .line 5
    if-ge v0, v1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance v0, La/e0;

    .line 9
    .line 10
    invoke-direct {v0, p0, p1}, La/e0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Z)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method

.method public setGameUiLanguage(Ljava/lang/String;)V
    .locals 0

    .line 1
    if-nez p1, :cond_0

    .line 2
    .line 3
    const-string p1, "en"

    .line 4
    .line 5
    :cond_0
    iput-object p1, p0, Lcom/lituty/megacraftpe/MainActivity;->d:Ljava/lang/String;

    .line 6
    .line 7
    return-void
.end method

.method public setLanDiscovery(Z)V
    .locals 1

    .line 1
    new-instance v0, La/i0;

    .line 2
    .line 3
    invoke-direct {v0, p0, p1}, La/i0;-><init>(Lcom/lituty/megacraftpe/MainActivity;Z)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public showGameKeyboard(Ljava/lang/String;III)V
    .locals 6

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move-object v1, p1

    .line 4
    move v2, p2

    .line 5
    move v3, p3

    .line 6
    move v4, p4

    .line 7
    invoke-direct/range {v0 .. v5}, Lcom/lituty/megacraftpe/MainActivity;->h0(Ljava/lang/String;IIIZ)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method public showSkinApplied()V
    .locals 1

    .line 1
    new-instance v0, La/s0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/s0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public showSkinLoadError()V
    .locals 1

    .line 1
    new-instance v0, La/g0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/g0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method

.method public surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .locals 0

    .line 1
    invoke-super {p0, p1, p2, p3, p4}, Landroid/app/NativeActivity;->surfaceChanged(Landroid/view/SurfaceHolder;III)V

    .line 2
    .line 3
    .line 4
    iget-object p2, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 5
    .line 6
    if-eqz p2, :cond_0

    .line 7
    .line 8
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {p2, p1}, Lcom/lituty/megacraftpe/m;->g(Landroid/view/Surface;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .locals 1

    .line 1
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->surfaceCreated(Landroid/view/SurfaceHolder;)V

    .line 2
    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/m;->g(Landroid/view/Surface;)V

    .line 13
    .line 14
    .line 15
    :cond_0
    return-void
.end method

.method public surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/MainActivity;->w:Lcom/lituty/megacraftpe/m;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-virtual {v0, v1}, Lcom/lituty/megacraftpe/m;->c(Landroid/view/Surface;)V

    .line 10
    .line 11
    .line 12
    :cond_0
    invoke-super {p0, p1}, Landroid/app/NativeActivity;->surfaceDestroyed(Landroid/view/SurfaceHolder;)V

    .line 13
    .line 14
    .line 15
    return-void
.end method

.method public vibrateBlockBreak()V
    .locals 1

    .line 1
    new-instance v0, La/f0;

    .line 2
    .line 3
    invoke-direct {v0, p0}, La/f0;-><init>(Lcom/lituty/megacraftpe/MainActivity;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 7
    .line 8
    .line 9
    return-void
.end method
