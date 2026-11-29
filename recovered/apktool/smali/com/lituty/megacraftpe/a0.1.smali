.class final Lcom/lituty/megacraftpe/a0;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/content/Context;

.field private b:Landroid/net/wifi/WifiManager$MulticastLock;

.field private c:Z

.field private d:Z


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 5
    .line 6
    .line 7
    move-result-object p1

    .line 8
    iput-object p1, p0, Lcom/lituty/megacraftpe/a0;->a:Landroid/content/Context;

    .line 9
    .line 10
    return-void
.end method

.method private d()V
    .locals 2

    .line 1
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/a0;->c:Z

    .line 2
    .line 3
    if-eqz v0, :cond_2

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/a0;->d:Z

    .line 6
    .line 7
    if-eqz v0, :cond_2

    .line 8
    .line 9
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 10
    .line 11
    if-nez v0, :cond_1

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->a:Landroid/content/Context;

    .line 14
    .line 15
    const-string v1, "wifi"

    .line 16
    .line 17
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    check-cast v0, Landroid/net/wifi/WifiManager;

    .line 22
    .line 23
    if-nez v0, :cond_0

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    const-string v1, "MegaCraft LAN"

    .line 27
    .line 28
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager;->createMulticastLock(Ljava/lang/String;)Landroid/net/wifi/WifiManager$MulticastLock;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    iput-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 33
    .line 34
    const/4 v1, 0x0

    .line 35
    invoke-virtual {v0, v1}, Landroid/net/wifi/WifiManager$MulticastLock;->setReferenceCounted(Z)V

    .line 36
    .line 37
    .line 38
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 39
    .line 40
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    .line 41
    .line 42
    .line 43
    move-result v0

    .line 44
    if-nez v0, :cond_3

    .line 45
    .line 46
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 47
    .line 48
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->acquire()V

    .line 49
    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_2
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 53
    .line 54
    if-eqz v0, :cond_3

    .line 55
    .line 56
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->isHeld()Z

    .line 57
    .line 58
    .line 59
    move-result v0

    .line 60
    if-eqz v0, :cond_3

    .line 61
    .line 62
    iget-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 63
    .line 64
    invoke-virtual {v0}, Landroid/net/wifi/WifiManager$MulticastLock;->release()V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    .line 65
    .line 66
    .line 67
    :catch_0
    :cond_3
    :goto_0
    return-void
.end method


# virtual methods
.method a()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/a0;->c:Z

    .line 3
    .line 4
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/a0;->d:Z

    .line 5
    .line 6
    invoke-direct {p0}, Lcom/lituty/megacraftpe/a0;->d()V

    .line 7
    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Lcom/lituty/megacraftpe/a0;->b:Landroid/net/wifi/WifiManager$MulticastLock;

    .line 11
    .line 12
    return-void
.end method

.method b(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/a0;->d:Z

    .line 2
    .line 3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/a0;->d()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method c(Z)V
    .locals 0

    .line 1
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/a0;->c:Z

    .line 2
    .line 3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/a0;->d()V

    .line 4
    .line 5
    .line 6
    return-void
.end method
