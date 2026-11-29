.class final Lcom/lituty/megacraftpe/Y;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Ljava/io/File;

.field private final b:Lcom/lituty/megacraftpe/V;

.field private final c:Lcom/lituty/megacraftpe/W;

.field private final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final e:Ljava/util/concurrent/ArrayBlockingQueue;

.field private final f:Ljava/util/Map;

.field private g:J

.field private h:Z


# direct methods
.method constructor <init>(Ljava/io/File;Lcom/lituty/megacraftpe/V;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/lituty/megacraftpe/O;

    invoke-direct {v0}, Lcom/lituty/megacraftpe/O;-><init>()V

    invoke-direct {p0, p1, p2, v0}, Lcom/lituty/megacraftpe/Y;-><init>(Ljava/io/File;Lcom/lituty/megacraftpe/V;Lcom/lituty/megacraftpe/W;)V

    return-void
.end method

.method constructor <init>(Ljava/io/File;Lcom/lituty/megacraftpe/V;Lcom/lituty/megacraftpe/W;)V
    .locals 9

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v0, 0x20

    invoke-direct {v6, v0}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    new-instance v7, Lcom/lituty/megacraftpe/T;

    invoke-direct {v7}, Lcom/lituty/megacraftpe/T;-><init>()V

    const/4 v1, 0x2

    const/4 v2, 0x2

    const-wide/16 v3, 0x0

    move-object v0, v8

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    iput-object v8, p0, Lcom/lituty/megacraftpe/Y;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 4
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/lituty/megacraftpe/Y;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 5
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lcom/lituty/megacraftpe/Y;->g:J

    .line 7
    new-instance v0, Ljava/io/File;

    const-string v1, "java-player-skins"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    iput-object p2, p0, Lcom/lituty/megacraftpe/Y;->b:Lcom/lituty/megacraftpe/V;

    iput-object p3, p0, Lcom/lituty/megacraftpe/Y;->c:Lcom/lituty/megacraftpe/W;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/Y;->l(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic b(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/Y;->o(Ljava/io/File;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic c(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/Y;->m(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Lcom/lituty/megacraftpe/Y;Lcom/lituty/megacraftpe/X;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->n(Lcom/lituty/megacraftpe/X;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic e(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/Y;->p(Ljava/io/File;Ljava/io/File;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private static f(Ljava/lang/String;)[B
    .locals 9

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/high16 v1, 0x10000

    .line 6
    .line 7
    const-string v2, "skin_profile"

    .line 8
    .line 9
    if-gt v0, v1, :cond_5

    .line 10
    .line 11
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 14
    .line 15
    .line 16
    const/4 v1, 0x0

    .line 17
    const/4 v3, 0x0

    .line 18
    const/4 v4, 0x0

    .line 19
    const/4 v5, 0x0

    .line 20
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    const/4 v7, 0x1

    .line 25
    if-ge v1, v6, :cond_3

    .line 26
    .line 27
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 28
    .line 29
    .line 30
    move-result v6

    .line 31
    const/16 v8, 0x3d

    .line 32
    .line 33
    if-ne v6, v8, :cond_0

    .line 34
    .line 35
    const/4 v5, 0x1

    .line 36
    goto :goto_1

    .line 37
    :cond_0
    const-string v7, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    .line 38
    .line 39
    invoke-virtual {v7, v6}, Ljava/lang/String;->indexOf(I)I

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    if-ltz v6, :cond_2

    .line 44
    .line 45
    if-nez v5, :cond_2

    .line 46
    .line 47
    shl-int/lit8 v4, v4, 0x6

    .line 48
    .line 49
    or-int/2addr v4, v6

    .line 50
    add-int/lit8 v6, v3, 0x6

    .line 51
    .line 52
    const/16 v7, 0x8

    .line 53
    .line 54
    if-lt v6, v7, :cond_1

    .line 55
    .line 56
    add-int/lit8 v3, v3, -0x2

    .line 57
    .line 58
    shr-int v6, v4, v3

    .line 59
    .line 60
    and-int/lit16 v6, v6, 0xff

    .line 61
    .line 62
    invoke-virtual {v0, v6}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 63
    .line 64
    .line 65
    goto :goto_1

    .line 66
    :cond_1
    move v3, v6

    .line 67
    :goto_1
    add-int/lit8 v1, v1, 0x1

    .line 68
    .line 69
    goto :goto_0

    .line 70
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 71
    .line 72
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 73
    .line 74
    .line 75
    throw p0

    .line 76
    :cond_3
    const/4 p0, 0x6

    .line 77
    if-eq v3, p0, :cond_4

    .line 78
    .line 79
    shl-int p0, v7, v3

    .line 80
    .line 81
    sub-int/2addr p0, v7

    .line 82
    and-int/2addr p0, v4

    .line 83
    if-nez p0, :cond_4

    .line 84
    .line 85
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 86
    .line 87
    .line 88
    move-result-object p0

    .line 89
    return-object p0

    .line 90
    :cond_4
    new-instance p0, Ljava/io/IOException;

    .line 91
    .line 92
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 93
    .line 94
    .line 95
    throw p0

    .line 96
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 97
    .line 98
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    goto :goto_3

    .line 102
    :goto_2
    throw p0

    .line 103
    :goto_3
    goto :goto_2
.end method

.method private g()V
    .locals 4

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 2
    .line 3
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    if-eqz v1, :cond_2

    .line 16
    .line 17
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    check-cast v1, Lcom/lituty/megacraftpe/X;

    .line 22
    .line 23
    const/4 v2, 0x1

    .line 24
    iput-boolean v2, v1, Lcom/lituty/megacraftpe/X;->e:Z

    .line 25
    .line 26
    iget-object v3, v1, Lcom/lituty/megacraftpe/X;->g:Ljava/util/concurrent/Future;

    .line 27
    .line 28
    if-eqz v3, :cond_1

    .line 29
    .line 30
    invoke-interface {v3, v2}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 31
    .line 32
    .line 33
    :cond_1
    iget-object v2, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 34
    .line 35
    if-eqz v2, :cond_0

    .line 36
    .line 37
    iget-object v1, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 40
    .line 41
    .line 42
    goto :goto_0

    .line 43
    :cond_2
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 44
    .line 45
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 46
    .line 47
    .line 48
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 49
    .line 50
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 55
    .line 56
    .line 57
    return-void
.end method

.method private declared-synchronized h(Lcom/lituty/megacraftpe/X;)Z
    .locals 5

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/Y;->h:Z

    .line 3
    .line 4
    if-nez v0, :cond_0

    .line 5
    .line 6
    iget-boolean v0, p1, Lcom/lituty/megacraftpe/X;->e:Z

    .line 7
    .line 8
    if-nez v0, :cond_0

    .line 9
    .line 10
    iget-wide v0, p0, Lcom/lituty/megacraftpe/Y;->g:J

    .line 11
    .line 12
    iget-wide v2, p1, Lcom/lituty/megacraftpe/X;->a:J

    .line 13
    .line 14
    cmp-long v4, v0, v2

    .line 15
    .line 16
    if-nez v4, :cond_0

    .line 17
    .line 18
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 19
    .line 20
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 21
    .line 22
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 23
    .line 24
    .line 25
    move-result-object v1

    .line 26
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    if-ne v0, p1, :cond_0

    .line 31
    .line 32
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 33
    .line 34
    .line 35
    move-result-object p1

    .line 36
    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    .line 37
    .line 38
    .line 39
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 40
    if-nez p1, :cond_0

    .line 41
    .line 42
    const/4 p1, 0x1

    .line 43
    goto :goto_0

    .line 44
    :catchall_0
    move-exception p1

    .line 45
    goto :goto_1

    .line 46
    :cond_0
    const/4 p1, 0x0

    .line 47
    :goto_0
    monitor-exit p0

    .line 48
    return p1

    .line 49
    :goto_1
    monitor-exit p0

    .line 50
    throw p1
.end method

.method private i(Lcom/lituty/megacraftpe/X;)V
    .locals 9

    .line 1
    const/16 v0, 0x8

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    :try_start_0
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->r(Lcom/lituty/megacraftpe/X;)Ljava/net/URL;

    .line 5
    .line 6
    .line 7
    move-result-object v2

    .line 8
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 9
    .line 10
    .line 11
    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    if-nez v3, :cond_1

    .line 13
    .line 14
    monitor-enter p0

    .line 15
    :try_start_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 16
    .line 17
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 18
    .line 19
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 20
    .line 21
    .line 22
    move-result-object v1

    .line 23
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    if-ne v0, p1, :cond_0

    .line 28
    .line 29
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 30
    .line 31
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 32
    .line 33
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :catchall_0
    move-exception p1

    .line 42
    goto :goto_1

    .line 43
    :cond_0
    :goto_0
    monitor-exit p0

    .line 44
    return-void

    .line 45
    :goto_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 46
    throw p1

    .line 47
    :cond_1
    :try_start_2
    iget-object v3, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    .line 48
    .line 49
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    .line 50
    .line 51
    .line 52
    move-result v3

    .line 53
    if-nez v3, :cond_3

    .line 54
    .line 55
    iget-object v3, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    .line 56
    .line 57
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-eqz v3, :cond_2

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_2
    new-instance v0, Ljava/io/IOException;

    .line 65
    .line 66
    const-string v2, "skin_storage"

    .line 67
    .line 68
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 69
    .line 70
    .line 71
    throw v0

    .line 72
    :catchall_1
    move-exception v0

    .line 73
    goto/16 :goto_e

    .line 74
    .line 75
    :catch_0
    move-exception v0

    .line 76
    goto/16 :goto_c

    .line 77
    .line 78
    :cond_3
    :goto_2
    invoke-virtual {v2}, Ljava/net/URL;->getPath()Ljava/lang/String;

    .line 79
    .line 80
    .line 81
    move-result-object v3

    .line 82
    const/16 v4, 0x9

    .line 83
    .line 84
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    new-instance v4, Ljava/io/File;

    .line 89
    .line 90
    iget-object v5, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    .line 91
    .line 92
    new-instance v6, Ljava/lang/StringBuilder;

    .line 93
    .line 94
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 98
    .line 99
    .line 100
    const-string v3, ".rgba"

    .line 101
    .line 102
    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 103
    .line 104
    .line 105
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v3

    .line 109
    invoke-direct {v4, v5, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    .line 113
    .line 114
    .line 115
    move-result v3

    .line 116
    if-eqz v3, :cond_4

    .line 117
    .line 118
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 119
    .line 120
    .line 121
    move-result-wide v5

    .line 122
    const-wide/16 v7, 0x2000

    .line 123
    .line 124
    cmp-long v3, v5, v7

    .line 125
    .line 126
    if-eqz v3, :cond_b

    .line 127
    .line 128
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 129
    .line 130
    .line 131
    move-result-wide v5

    .line 132
    const-wide/16 v7, 0x4000

    .line 133
    .line 134
    cmp-long v3, v5, v7

    .line 135
    .line 136
    if-eqz v3, :cond_b

    .line 137
    .line 138
    :cond_4
    const/high16 v3, 0x40000

    .line 139
    .line 140
    invoke-direct {p0, p1, v2, v3}, Lcom/lituty/megacraftpe/Y;->k(Lcom/lituty/megacraftpe/X;Ljava/net/URL;I)[B

    .line 141
    .line 142
    .line 143
    move-result-object v2

    .line 144
    new-array v3, v0, [B

    .line 145
    .line 146
    fill-array-data v3, :array_0

    .line 147
    .line 148
    .line 149
    array-length v5, v2

    .line 150
    const/16 v6, 0x21

    .line 151
    .line 152
    if-lt v5, v6, :cond_10

    .line 153
    .line 154
    const/4 v5, 0x0

    .line 155
    :goto_3
    if-ge v5, v0, :cond_6

    .line 156
    .line 157
    aget-byte v6, v2, v5

    .line 158
    .line 159
    aget-byte v7, v3, v5

    .line 160
    .line 161
    if-ne v6, v7, :cond_5

    .line 162
    .line 163
    add-int/lit8 v5, v5, 0x1

    .line 164
    .line 165
    goto :goto_3

    .line 166
    :cond_5
    new-instance v0, Ljava/io/IOException;

    .line 167
    .line 168
    const-string v2, "skin_png"

    .line 169
    .line 170
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 171
    .line 172
    .line 173
    throw v0

    .line 174
    :cond_6
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->b:Lcom/lituty/megacraftpe/V;

    .line 175
    .line 176
    invoke-interface {v0, v2}, Lcom/lituty/megacraftpe/V;->a([B)[B

    .line 177
    .line 178
    .line 179
    move-result-object v0

    .line 180
    array-length v2, v0

    .line 181
    const/16 v3, 0x2000

    .line 182
    .line 183
    if-eq v2, v3, :cond_8

    .line 184
    .line 185
    array-length v2, v0

    .line 186
    const/16 v3, 0x4000

    .line 187
    .line 188
    if-ne v2, v3, :cond_7

    .line 189
    .line 190
    goto :goto_4

    .line 191
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 192
    .line 193
    const-string v2, "skin_dimensions"

    .line 194
    .line 195
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 196
    .line 197
    .line 198
    throw v0

    .line 199
    :cond_8
    :goto_4
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 200
    .line 201
    .line 202
    move-result v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 203
    if-nez v2, :cond_a

    .line 204
    .line 205
    monitor-enter p0

    .line 206
    :try_start_3
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 207
    .line 208
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 209
    .line 210
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 211
    .line 212
    .line 213
    move-result-object v1

    .line 214
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 215
    .line 216
    .line 217
    move-result-object v0

    .line 218
    if-ne v0, p1, :cond_9

    .line 219
    .line 220
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 221
    .line 222
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 223
    .line 224
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 225
    .line 226
    .line 227
    move-result-object p1

    .line 228
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 229
    .line 230
    .line 231
    goto :goto_5

    .line 232
    :catchall_2
    move-exception p1

    .line 233
    goto :goto_6

    .line 234
    :cond_9
    :goto_5
    monitor-exit p0

    .line 235
    return-void

    .line 236
    :goto_6
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 237
    throw p1

    .line 238
    :cond_a
    :try_start_4
    const-string v2, "skin-"

    .line 239
    .line 240
    const-string v3, ".part"

    .line 241
    .line 242
    iget-object v5, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    .line 243
    .line 244
    invoke-static {v2, v3, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    .line 245
    .line 246
    .line 247
    move-result-object v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 248
    :try_start_5
    new-instance v3, Ljava/io/FileOutputStream;

    .line 249
    .line 250
    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 251
    .line 252
    .line 253
    :try_start_6
    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    .line 254
    .line 255
    .line 256
    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    .line 257
    .line 258
    .line 259
    invoke-virtual {v2, v4}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 260
    .line 261
    .line 262
    move-result v0
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_5

    .line 263
    if-eqz v0, :cond_f

    .line 264
    .line 265
    :cond_b
    :try_start_8
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 266
    .line 267
    .line 268
    move-result v0
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 269
    if-nez v0, :cond_d

    .line 270
    .line 271
    monitor-enter p0

    .line 272
    :try_start_9
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 273
    .line 274
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 275
    .line 276
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 277
    .line 278
    .line 279
    move-result-object v1

    .line 280
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 281
    .line 282
    .line 283
    move-result-object v0

    .line 284
    if-ne v0, p1, :cond_c

    .line 285
    .line 286
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 287
    .line 288
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 289
    .line 290
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 291
    .line 292
    .line 293
    move-result-object p1

    .line 294
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 295
    .line 296
    .line 297
    goto :goto_7

    .line 298
    :catchall_3
    move-exception p1

    .line 299
    goto :goto_8

    .line 300
    :cond_c
    :goto_7
    monitor-exit p0

    .line 301
    return-void

    .line 302
    :goto_8
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 303
    throw p1

    .line 304
    :cond_d
    :try_start_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 305
    .line 306
    .line 307
    move-result-wide v2

    .line 308
    invoke-virtual {v4, v2, v3}, Ljava/io/File;->setLastModified(J)Z

    .line 309
    .line 310
    .line 311
    invoke-direct {p0, v4}, Lcom/lituty/megacraftpe/Y;->u(Ljava/io/File;)V

    .line 312
    .line 313
    .line 314
    new-instance v0, Lorg/json/JSONObject;

    .line 315
    .line 316
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 317
    .line 318
    .line 319
    const-string v2, "kind"

    .line 320
    .line 321
    const-string v3, "skin"

    .line 322
    .line 323
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 324
    .line 325
    .line 326
    move-result-object v0

    .line 327
    const-string v2, "path"

    .line 328
    .line 329
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 330
    .line 331
    .line 332
    move-result-object v3

    .line 333
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 334
    .line 335
    .line 336
    move-result-object v0

    .line 337
    const-string v2, "size"

    .line 338
    .line 339
    invoke-virtual {v4}, Ljava/io/File;->length()J

    .line 340
    .line 341
    .line 342
    move-result-wide v3

    .line 343
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 344
    .line 345
    .line 346
    move-result-object v0

    .line 347
    const-string v2, "slim"

    .line 348
    .line 349
    iget-boolean v3, p1, Lcom/lituty/megacraftpe/X;->d:Z

    .line 350
    .line 351
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/Y;->j(Lcom/lituty/megacraftpe/X;Lorg/json/JSONObject;)V
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_0
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 356
    .line 357
    .line 358
    monitor-enter p0

    .line 359
    :try_start_b
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 360
    .line 361
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 362
    .line 363
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 364
    .line 365
    .line 366
    move-result-object v1

    .line 367
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 368
    .line 369
    .line 370
    move-result-object v0

    .line 371
    if-ne v0, p1, :cond_e

    .line 372
    .line 373
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 374
    .line 375
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 376
    .line 377
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 378
    .line 379
    .line 380
    move-result-object p1

    .line 381
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    .line 383
    .line 384
    goto :goto_9

    .line 385
    :catchall_4
    move-exception p1

    .line 386
    goto :goto_a

    .line 387
    :cond_e
    :goto_9
    monitor-exit p0

    .line 388
    goto/16 :goto_13

    .line 389
    .line 390
    :goto_a
    monitor-exit p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    .line 391
    throw p1

    .line 392
    :cond_f
    :try_start_c
    new-instance v0, Ljava/io/IOException;

    .line 393
    .line 394
    const-string v1, "skin_storage"

    .line 395
    .line 396
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 397
    .line 398
    .line 399
    throw v0
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_1
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    .line 400
    :catchall_5
    move-exception v0

    .line 401
    move-object v1, v2

    .line 402
    goto :goto_e

    .line 403
    :catch_1
    move-exception v0

    .line 404
    move-object v1, v2

    .line 405
    goto :goto_c

    .line 406
    :catchall_6
    move-exception v0

    .line 407
    :try_start_d
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 408
    .line 409
    .line 410
    goto :goto_b

    .line 411
    :catchall_7
    move-exception v1

    .line 412
    :try_start_e
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 413
    .line 414
    .line 415
    :goto_b
    throw v0
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    .line 416
    :cond_10
    :try_start_f
    new-instance v0, Ljava/io/IOException;

    .line 417
    .line 418
    const-string v2, "skin_png"

    .line 419
    .line 420
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 421
    .line 422
    .line 423
    throw v0
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_0
    .catchall {:try_start_f .. :try_end_f} :catchall_1

    .line 424
    :goto_c
    :try_start_10
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 425
    .line 426
    .line 427
    move-result-object v0

    .line 428
    new-instance v2, Lorg/json/JSONObject;

    .line 429
    .line 430
    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 431
    .line 432
    .line 433
    const-string v3, "kind"

    .line 434
    .line 435
    const-string v4, "skin_error"

    .line 436
    .line 437
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 438
    .line 439
    .line 440
    move-result-object v2

    .line 441
    const-string v3, "reason"

    .line 442
    .line 443
    if-eqz v0, :cond_11

    .line 444
    .line 445
    const-string v4, "skin_"

    .line 446
    .line 447
    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 448
    .line 449
    .line 450
    move-result v4

    .line 451
    if-eqz v4, :cond_11

    .line 452
    .line 453
    goto :goto_d

    .line 454
    :catch_2
    nop

    .line 455
    goto :goto_11

    .line 456
    :cond_11
    const-string v0, "skin_download"

    .line 457
    .line 458
    :goto_d
    invoke-virtual {v2, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 459
    .line 460
    .line 461
    move-result-object v0

    .line 462
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/Y;->j(Lcom/lituty/megacraftpe/X;Lorg/json/JSONObject;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_2
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 463
    .line 464
    .line 465
    goto :goto_11

    .line 466
    :goto_e
    if-eqz v1, :cond_12

    .line 467
    .line 468
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 469
    .line 470
    .line 471
    :cond_12
    monitor-enter p0

    .line 472
    :try_start_11
    iget-object v1, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 473
    .line 474
    iget-wide v2, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 475
    .line 476
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 477
    .line 478
    .line 479
    move-result-object v2

    .line 480
    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 481
    .line 482
    .line 483
    move-result-object v1

    .line 484
    if-ne v1, p1, :cond_13

    .line 485
    .line 486
    iget-object v1, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 487
    .line 488
    iget-wide v2, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 489
    .line 490
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 491
    .line 492
    .line 493
    move-result-object p1

    .line 494
    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 495
    .line 496
    .line 497
    goto :goto_f

    .line 498
    :catchall_8
    move-exception p1

    .line 499
    goto :goto_10

    .line 500
    :cond_13
    :goto_f
    monitor-exit p0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 501
    throw v0

    .line 502
    :goto_10
    :try_start_12
    monitor-exit p0
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 503
    throw p1

    .line 504
    :goto_11
    if-eqz v1, :cond_14

    .line 505
    .line 506
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 507
    .line 508
    .line 509
    :cond_14
    monitor-enter p0

    .line 510
    :try_start_13
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 511
    .line 512
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 513
    .line 514
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 515
    .line 516
    .line 517
    move-result-object v1

    .line 518
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v0

    .line 522
    if-ne v0, p1, :cond_15

    .line 523
    .line 524
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 525
    .line 526
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 527
    .line 528
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 529
    .line 530
    .line 531
    move-result-object p1

    .line 532
    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 533
    .line 534
    .line 535
    goto :goto_12

    .line 536
    :catchall_9
    move-exception p1

    .line 537
    goto :goto_14

    .line 538
    :cond_15
    :goto_12
    monitor-exit p0

    .line 539
    :goto_13
    return-void

    .line 540
    :goto_14
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 541
    goto :goto_16

    .line 542
    :goto_15
    throw p1

    .line 543
    :goto_16
    goto :goto_15

    .line 544
    nop

    .line 545
    :array_0
    .array-data 1
        -0x77t
        0x50t
        0x4et
        0x47t
        0xdt
        0xat
        0x1at
        0xat
    .end array-data
.end method

.method private declared-synchronized j(Lcom/lituty/megacraftpe/X;Lorg/json/JSONObject;)V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 3
    .line 4
    .line 5
    move-result v0

    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    const-string v0, "epoch"

    .line 9
    .line 10
    iget-wide v1, p1, Lcom/lituty/megacraftpe/X;->a:J

    .line 11
    .line 12
    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 13
    .line 14
    .line 15
    move-result-object v0

    .line 16
    const-string v1, "skin"

    .line 17
    .line 18
    iget-wide v2, p1, Lcom/lituty/megacraftpe/X;->b:J

    .line 19
    .line 20
    neg-long v2, v2

    .line 21
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    iget-object p1, p0, Lcom/lituty/megacraftpe/Y;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 25
    .line 26
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p2

    .line 30
    invoke-virtual {p1, p2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    .line 32
    .line 33
    goto :goto_0

    .line 34
    :catchall_0
    move-exception p1

    .line 35
    goto :goto_1

    .line 36
    :cond_0
    :goto_0
    monitor-exit p0

    .line 37
    return-void

    .line 38
    :goto_1
    monitor-exit p0

    .line 39
    throw p1
.end method

.method private k(Lcom/lituty/megacraftpe/X;Ljava/net/URL;I)[B
    .locals 19

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    move/from16 v0, p3

    .line 4
    .line 5
    invoke-direct/range {p0 .. p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 6
    .line 7
    .line 8
    move-result v2

    .line 9
    const-string v3, "skin_cancelled"

    .line 10
    .line 11
    if-eqz v2, :cond_c

    .line 12
    .line 13
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 14
    .line 15
    .line 16
    move-result-wide v4

    .line 17
    const/4 v2, 0x0

    .line 18
    move-object/from16 v6, p2

    .line 19
    .line 20
    const/4 v7, 0x0

    .line 21
    :goto_0
    const/4 v8, 0x3

    .line 22
    if-ge v7, v8, :cond_b

    .line 23
    .line 24
    move-object/from16 v8, p0

    .line 25
    .line 26
    iget-object v9, v8, Lcom/lituty/megacraftpe/Y;->c:Lcom/lituty/megacraftpe/W;

    .line 27
    .line 28
    invoke-interface {v9, v6}, Lcom/lituty/megacraftpe/W;->a(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 29
    .line 30
    .line 31
    move-result-object v9

    .line 32
    iput-object v9, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 33
    .line 34
    const/16 v10, 0x1770

    .line 35
    .line 36
    const/4 v11, 0x0

    .line 37
    :try_start_0
    invoke-virtual {v9, v10}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v9, v10}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v9, v2}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 44
    .line 45
    .line 46
    const-string v10, "User-Agent"

    .line 47
    .line 48
    const-string v12, "MegaCraft JavaSkins/1"

    .line 49
    .line 50
    invoke-virtual {v9, v10, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    const-string v10, "Accept-Encoding"

    .line 54
    .line 55
    const-string v12, "identity"

    .line 56
    .line 57
    invoke-virtual {v9, v10, v12}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 61
    .line 62
    .line 63
    move-result v10

    .line 64
    const/16 v12, 0x12d

    .line 65
    .line 66
    if-eq v10, v12, :cond_8

    .line 67
    .line 68
    const/16 v12, 0x12e

    .line 69
    .line 70
    if-eq v10, v12, :cond_8

    .line 71
    .line 72
    const/16 v12, 0x12f

    .line 73
    .line 74
    if-eq v10, v12, :cond_8

    .line 75
    .line 76
    const/16 v12, 0x133

    .line 77
    .line 78
    if-eq v10, v12, :cond_8

    .line 79
    .line 80
    const/16 v12, 0x134

    .line 81
    .line 82
    if-ne v10, v12, :cond_0

    .line 83
    .line 84
    goto/16 :goto_6

    .line 85
    .line 86
    :cond_0
    const/16 v6, 0xc8

    .line 87
    .line 88
    if-ne v10, v6, :cond_7

    .line 89
    .line 90
    invoke-virtual {v9}, Ljava/net/URLConnection;->getContentLength()I

    .line 91
    .line 92
    .line 93
    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 94
    const-string v7, "skin_size"

    .line 95
    .line 96
    if-gt v6, v0, :cond_6

    .line 97
    .line 98
    :try_start_1
    invoke-virtual {v9}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 99
    .line 100
    .line 101
    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 102
    :try_start_2
    new-instance v10, Ljava/io/ByteArrayOutputStream;

    .line 103
    .line 104
    invoke-direct {v10}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 105
    .line 106
    .line 107
    const/16 v12, 0x1000

    .line 108
    .line 109
    :try_start_3
    new-array v12, v12, [B

    .line 110
    .line 111
    :goto_1
    invoke-virtual {v6, v12}, Ljava/io/InputStream;->read([B)I

    .line 112
    .line 113
    .line 114
    move-result v13

    .line 115
    const/4 v14, -0x1

    .line 116
    if-eq v13, v14, :cond_3

    .line 117
    .line 118
    invoke-direct/range {p0 .. p1}, Lcom/lituty/megacraftpe/Y;->h(Lcom/lituty/megacraftpe/X;)Z

    .line 119
    .line 120
    .line 121
    move-result v14

    .line 122
    if-eqz v14, :cond_2

    .line 123
    .line 124
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 125
    .line 126
    .line 127
    move-result-wide v14

    .line 128
    sub-long/2addr v14, v4

    .line 129
    const-wide v16, 0x2cb417800L

    .line 130
    .line 131
    .line 132
    .line 133
    .line 134
    cmp-long v18, v14, v16

    .line 135
    .line 136
    if-gtz v18, :cond_2

    .line 137
    .line 138
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 139
    .line 140
    .line 141
    move-result v14

    .line 142
    sub-int v15, v0, v13

    .line 143
    .line 144
    if-gt v14, v15, :cond_1

    .line 145
    .line 146
    invoke-virtual {v10, v12, v2, v13}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 147
    .line 148
    .line 149
    goto :goto_1

    .line 150
    :catchall_0
    move-exception v0

    .line 151
    move-object v2, v0

    .line 152
    goto :goto_2

    .line 153
    :cond_1
    new-instance v0, Ljava/io/IOException;

    .line 154
    .line 155
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 156
    .line 157
    .line 158
    throw v0

    .line 159
    :cond_2
    new-instance v0, Ljava/io/IOException;

    .line 160
    .line 161
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 162
    .line 163
    .line 164
    throw v0

    .line 165
    :cond_3
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 166
    .line 167
    .line 168
    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 169
    :try_start_4
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 170
    .line 171
    .line 172
    :try_start_5
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 173
    .line 174
    .line 175
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 176
    .line 177
    .line 178
    iget-object v2, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 179
    .line 180
    if-ne v2, v9, :cond_4

    .line 181
    .line 182
    iput-object v11, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 183
    .line 184
    :cond_4
    return-object v0

    .line 185
    :catchall_1
    move-exception v0

    .line 186
    goto :goto_7

    .line 187
    :catchall_2
    move-exception v0

    .line 188
    move-object v2, v0

    .line 189
    goto :goto_4

    .line 190
    :goto_2
    :try_start_6
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 191
    .line 192
    .line 193
    goto :goto_3

    .line 194
    :catchall_3
    move-exception v0

    .line 195
    move-object v3, v0

    .line 196
    :try_start_7
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 197
    .line 198
    .line 199
    :goto_3
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 200
    :goto_4
    if-eqz v6, :cond_5

    .line 201
    .line 202
    :try_start_8
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 203
    .line 204
    .line 205
    goto :goto_5

    .line 206
    :catchall_4
    move-exception v0

    .line 207
    move-object v3, v0

    .line 208
    :try_start_9
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 209
    .line 210
    .line 211
    :cond_5
    :goto_5
    throw v2

    .line 212
    :cond_6
    new-instance v0, Ljava/io/IOException;

    .line 213
    .line 214
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 215
    .line 216
    .line 217
    throw v0

    .line 218
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 219
    .line 220
    const-string v2, "skin_http"

    .line 221
    .line 222
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    throw v0

    .line 226
    :cond_8
    :goto_6
    new-instance v10, Ljava/net/URL;

    .line 227
    .line 228
    const-string v12, "Location"

    .line 229
    .line 230
    invoke-virtual {v9, v12}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    .line 231
    .line 232
    .line 233
    move-result-object v12

    .line 234
    invoke-direct {v10, v6, v12}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 235
    .line 236
    .line 237
    invoke-virtual {v10}, Ljava/net/URL;->toString()Ljava/lang/String;

    .line 238
    .line 239
    .line 240
    move-result-object v6

    .line 241
    invoke-static {v6}, Lcom/lituty/megacraftpe/Y;->t(Ljava/lang/String;)Ljava/net/URL;

    .line 242
    .line 243
    .line 244
    move-result-object v6
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 245
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 246
    .line 247
    .line 248
    iget-object v10, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 249
    .line 250
    if-ne v10, v9, :cond_9

    .line 251
    .line 252
    iput-object v11, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 253
    .line 254
    :cond_9
    add-int/lit8 v7, v7, 0x1

    .line 255
    .line 256
    goto/16 :goto_0

    .line 257
    .line 258
    :goto_7
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 259
    .line 260
    .line 261
    iget-object v2, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 262
    .line 263
    if-ne v2, v9, :cond_a

    .line 264
    .line 265
    iput-object v11, v1, Lcom/lituty/megacraftpe/X;->f:Ljavax/net/ssl/HttpsURLConnection;

    .line 266
    .line 267
    :cond_a
    throw v0

    .line 268
    :cond_b
    move-object/from16 v8, p0

    .line 269
    .line 270
    new-instance v0, Ljava/io/IOException;

    .line 271
    .line 272
    const-string v1, "skin_redirect"

    .line 273
    .line 274
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 275
    .line 276
    .line 277
    throw v0

    .line 278
    :cond_c
    move-object/from16 v8, p0

    .line 279
    .line 280
    new-instance v0, Ljava/io/IOException;

    .line 281
    .line 282
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 283
    .line 284
    .line 285
    goto :goto_9

    .line 286
    :goto_8
    throw v0

    .line 287
    :goto_9
    goto :goto_8
.end method

.method private static synthetic l(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-Java-skin"

    .line 4
    .line 5
    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const/4 p0, 0x1

    .line 9
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 10
    .line 11
    .line 12
    return-object v0
.end method

.method private static synthetic m(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    .line 6
    .line 7
    new-instance v0, Lcom/lituty/megacraftpe/M;

    .line 8
    .line 9
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    invoke-direct {v0, v1}, Lcom/lituty/megacraftpe/M;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    .line 17
    .line 18
    .line 19
    return-object p0
.end method

.method private synthetic n(Lcom/lituty/megacraftpe/X;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/Y;->i(Lcom/lituty/megacraftpe/X;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic o(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    const-string p0, ".rgba"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method private static synthetic p(Ljava/io/File;Ljava/io/File;)I
    .locals 5

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    .line 6
    .line 7
    .line 8
    move-result-wide v2

    .line 9
    cmp-long v4, v0, v2

    .line 10
    .line 11
    if-gez v4, :cond_0

    .line 12
    .line 13
    const/4 p0, -0x1

    .line 14
    goto :goto_0

    .line 15
    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    .line 16
    .line 17
    .line 18
    move-result-wide v0

    .line 19
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    .line 20
    .line 21
    .line 22
    move-result-wide p0

    .line 23
    cmp-long v2, v0, p0

    .line 24
    .line 25
    if-lez v2, :cond_1

    .line 26
    .line 27
    const/4 p0, 0x1

    .line 28
    goto :goto_0

    .line 29
    :cond_1
    const/4 p0, 0x0

    .line 30
    :goto_0
    return p0
.end method

.method private r(Lcom/lituty/megacraftpe/X;)Ljava/net/URL;
    .locals 8

    .line 1
    iget-object v0, p1, Lcom/lituty/megacraftpe/X;->c:Ljava/lang/String;

    .line 2
    .line 3
    const-string v1, "name:"

    .line 4
    .line 5
    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "uuid:"

    .line 10
    .line 11
    const/4 v3, 0x5

    .line 12
    if-eqz v1, :cond_0

    .line 13
    .line 14
    new-instance v1, Lorg/json/JSONObject;

    .line 15
    .line 16
    new-instance v4, Ljava/lang/String;

    .line 17
    .line 18
    new-instance v5, Ljava/net/URL;

    .line 19
    .line 20
    new-instance v6, Ljava/lang/StringBuilder;

    .line 21
    .line 22
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 23
    .line 24
    .line 25
    const-string v7, "https://api.mojang.com/users/profiles/minecraft/"

    .line 26
    .line 27
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object v0

    .line 41
    invoke-direct {v5, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    const/16 v0, 0x4000

    .line 45
    .line 46
    invoke-direct {p0, p1, v5, v0}, Lcom/lituty/megacraftpe/Y;->k(Lcom/lituty/megacraftpe/X;Ljava/net/URL;I)[B

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 51
    .line 52
    invoke-direct {v4, v0, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 53
    .line 54
    .line 55
    invoke-direct {v1, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 56
    .line 57
    .line 58
    new-instance v0, Ljava/lang/StringBuilder;

    .line 59
    .line 60
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    const-string v4, "id"

    .line 67
    .line 68
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 80
    .line 81
    .line 82
    move-result v1

    .line 83
    if-nez v1, :cond_1

    .line 84
    .line 85
    invoke-static {v0}, Lcom/lituty/megacraftpe/Y;->t(Ljava/lang/String;)Ljava/net/URL;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    return-object p1

    .line 90
    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 91
    .line 92
    .line 93
    move-result-object v0

    .line 94
    const-string v1, "[a-fA-F0-9]{32}"

    .line 95
    .line 96
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 97
    .line 98
    .line 99
    move-result v1

    .line 100
    if-eqz v1, :cond_5

    .line 101
    .line 102
    new-instance v1, Lorg/json/JSONObject;

    .line 103
    .line 104
    new-instance v2, Ljava/lang/String;

    .line 105
    .line 106
    new-instance v3, Ljava/net/URL;

    .line 107
    .line 108
    new-instance v4, Ljava/lang/StringBuilder;

    .line 109
    .line 110
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 111
    .line 112
    .line 113
    const-string v5, "https://sessionserver.mojang.com/session/minecraft/profile/"

    .line 114
    .line 115
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 116
    .line 117
    .line 118
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 119
    .line 120
    .line 121
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 122
    .line 123
    .line 124
    move-result-object v0

    .line 125
    invoke-direct {v3, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    const/high16 v0, 0x10000

    .line 129
    .line 130
    invoke-direct {p0, p1, v3, v0}, Lcom/lituty/megacraftpe/Y;->k(Lcom/lituty/megacraftpe/X;Ljava/net/URL;I)[B

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 135
    .line 136
    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 137
    .line 138
    .line 139
    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    const-string v0, "properties"

    .line 143
    .line 144
    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    const/4 v1, 0x0

    .line 149
    const/4 v2, 0x0

    .line 150
    :goto_0
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 151
    .line 152
    .line 153
    move-result v3

    .line 154
    if-ge v2, v3, :cond_4

    .line 155
    .line 156
    const/16 v3, 0x40

    .line 157
    .line 158
    if-ge v2, v3, :cond_4

    .line 159
    .line 160
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    const-string v4, "name"

    .line 165
    .line 166
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v4

    .line 170
    const-string v5, "textures"

    .line 171
    .line 172
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 173
    .line 174
    .line 175
    move-result v4

    .line 176
    if-nez v4, :cond_2

    .line 177
    .line 178
    add-int/lit8 v2, v2, 0x1

    .line 179
    .line 180
    goto :goto_0

    .line 181
    :cond_2
    new-instance v0, Lorg/json/JSONObject;

    .line 182
    .line 183
    new-instance v2, Ljava/lang/String;

    .line 184
    .line 185
    const-string v4, "value"

    .line 186
    .line 187
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 188
    .line 189
    .line 190
    move-result-object v3

    .line 191
    invoke-static {v3}, Lcom/lituty/megacraftpe/Y;->f(Ljava/lang/String;)[B

    .line 192
    .line 193
    .line 194
    move-result-object v3

    .line 195
    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 196
    .line 197
    invoke-direct {v2, v3, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 198
    .line 199
    .line 200
    invoke-direct {v0, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 201
    .line 202
    .line 203
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 204
    .line 205
    .line 206
    move-result-object v0

    .line 207
    const-string v2, "SKIN"

    .line 208
    .line 209
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    const-string v2, "metadata"

    .line 214
    .line 215
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 216
    .line 217
    .line 218
    move-result-object v2

    .line 219
    if-eqz v2, :cond_3

    .line 220
    .line 221
    const-string v3, "model"

    .line 222
    .line 223
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 224
    .line 225
    .line 226
    move-result-object v2

    .line 227
    const-string v3, "slim"

    .line 228
    .line 229
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 230
    .line 231
    .line 232
    move-result v2

    .line 233
    if-eqz v2, :cond_3

    .line 234
    .line 235
    const/4 v1, 0x1

    .line 236
    :cond_3
    iput-boolean v1, p1, Lcom/lituty/megacraftpe/X;->d:Z

    .line 237
    .line 238
    const-string p1, "url"

    .line 239
    .line 240
    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 241
    .line 242
    .line 243
    move-result-object p1

    .line 244
    invoke-static {p1}, Lcom/lituty/megacraftpe/Y;->t(Ljava/lang/String;)Ljava/net/URL;

    .line 245
    .line 246
    .line 247
    move-result-object p1

    .line 248
    return-object p1

    .line 249
    :cond_4
    new-instance p1, Ljava/io/IOException;

    .line 250
    .line 251
    const-string v0, "skin_missing"

    .line 252
    .line 253
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 254
    .line 255
    .line 256
    throw p1

    .line 257
    :cond_5
    new-instance p1, Ljava/io/IOException;

    .line 258
    .line 259
    const-string v0, "skin_uuid"

    .line 260
    .line 261
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    goto :goto_2

    .line 265
    :goto_1
    throw p1

    .line 266
    :goto_2
    goto :goto_1
.end method

.method static t(Ljava/lang/String;)Ljava/net/URL;
    .locals 4

    .line 1
    new-instance v0, Ljava/net/URI;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    invoke-virtual {v0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v1

    .line 14
    invoke-virtual {v0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v2

    .line 18
    const-string v3, "http"

    .line 19
    .line 20
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 21
    .line 22
    .line 23
    move-result v3

    .line 24
    if-nez v3, :cond_0

    .line 25
    .line 26
    const-string v3, "https"

    .line 27
    .line 28
    invoke-virtual {v3, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 29
    .line 30
    .line 31
    move-result p0

    .line 32
    if-eqz p0, :cond_1

    .line 33
    .line 34
    :cond_0
    const-string p0, "textures.minecraft.net"

    .line 35
    .line 36
    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-eqz p0, :cond_1

    .line 41
    .line 42
    invoke-virtual {v0}, Ljava/net/URI;->getPort()I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    const/4 v1, -0x1

    .line 47
    if-ne p0, v1, :cond_1

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/net/URI;->getUserInfo()Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object p0

    .line 53
    if-nez p0, :cond_1

    .line 54
    .line 55
    invoke-virtual {v0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object p0

    .line 59
    if-nez p0, :cond_1

    .line 60
    .line 61
    invoke-virtual {v0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    .line 62
    .line 63
    .line 64
    move-result-object p0

    .line 65
    if-nez p0, :cond_1

    .line 66
    .line 67
    if-eqz v2, :cond_1

    .line 68
    .line 69
    const-string p0, "/texture/[a-fA-F0-9]{32,64}"

    .line 70
    .line 71
    invoke-virtual {v2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result p0

    .line 75
    if-eqz p0, :cond_1

    .line 76
    .line 77
    new-instance p0, Ljava/net/URL;

    .line 78
    .line 79
    new-instance v0, Ljava/lang/StringBuilder;

    .line 80
    .line 81
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 82
    .line 83
    .line 84
    const-string v1, "https://textures.minecraft.net"

    .line 85
    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 87
    .line 88
    .line 89
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 90
    .line 91
    invoke-virtual {v2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 92
    .line 93
    .line 94
    move-result-object v1

    .line 95
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 96
    .line 97
    .line 98
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-direct {p0, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    return-object p0

    .line 106
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 107
    .line 108
    const-string v0, "skin_url"

    .line 109
    .line 110
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 111
    .line 112
    .line 113
    throw p0
.end method

.method private u(Ljava/io/File;)V
    .locals 7

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->a:Ljava/io/File;

    .line 2
    .line 3
    new-instance v1, Lcom/lituty/megacraftpe/Q;

    .line 4
    .line 5
    invoke-direct {v1}, Lcom/lituty/megacraftpe/Q;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_2

    .line 13
    .line 14
    array-length v1, v0

    .line 15
    const/16 v2, 0x40

    .line 16
    .line 17
    if-gt v1, v2, :cond_0

    .line 18
    .line 19
    goto :goto_1

    .line 20
    :cond_0
    new-instance v1, Lcom/lituty/megacraftpe/S;

    .line 21
    .line 22
    invoke-direct {v1}, Lcom/lituty/megacraftpe/S;-><init>()V

    .line 23
    .line 24
    .line 25
    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 26
    .line 27
    .line 28
    array-length v1, v0

    .line 29
    array-length v3, v0

    .line 30
    const/4 v4, 0x0

    .line 31
    :goto_0
    if-ge v4, v3, :cond_2

    .line 32
    .line 33
    aget-object v5, v0, v4

    .line 34
    .line 35
    if-le v1, v2, :cond_1

    .line 36
    .line 37
    invoke-virtual {v5, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 38
    .line 39
    .line 40
    move-result v6

    .line 41
    if-nez v6, :cond_1

    .line 42
    .line 43
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 44
    .line 45
    .line 46
    move-result v5

    .line 47
    if-eqz v5, :cond_1

    .line 48
    .line 49
    add-int/lit8 v1, v1, -0x1

    .line 50
    .line 51
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 52
    .line 53
    goto :goto_0

    .line 54
    :cond_2
    :goto_1
    return-void
.end method

.method private static v(Ljava/lang/String;)V
    .locals 2

    .line 1
    const-string v0, "uuid:"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const/4 v1, 0x5

    .line 8
    if-eqz v0, :cond_1

    .line 9
    .line 10
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    const-string v0, "[a-fA-F0-9]{32}"

    .line 15
    .line 16
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result p0

    .line 20
    if-eqz p0, :cond_0

    .line 21
    .line 22
    goto :goto_0

    .line 23
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 24
    .line 25
    const-string v0, "skin_uuid"

    .line 26
    .line 27
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    throw p0

    .line 31
    :cond_1
    const-string v0, "name:"

    .line 32
    .line 33
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_3

    .line 38
    .line 39
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    const-string v0, "[A-Za-z0-9_]{1,16}"

    .line 44
    .line 45
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result p0

    .line 49
    if-eqz p0, :cond_2

    .line 50
    .line 51
    goto :goto_0

    .line 52
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 53
    .line 54
    const-string v0, "skin_name"

    .line 55
    .line 56
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p0

    .line 60
    :cond_3
    invoke-static {p0}, Lcom/lituty/megacraftpe/Y;->t(Ljava/lang/String;)Ljava/net/URL;

    .line 61
    .line 62
    .line 63
    :goto_0
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/Y;->h:Z

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/Y;->g()V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 16
    .line 17
    .line 18
    monitor-exit p0

    .line 19
    return-void

    .line 20
    :catchall_0
    move-exception v0

    .line 21
    monitor-exit p0

    .line 22
    throw v0
.end method

.method declared-synchronized q()[B
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 3
    .line 4
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    .line 5
    .line 6
    .line 7
    move-result-object v0

    .line 8
    check-cast v0, Ljava/lang/String;

    .line 9
    .line 10
    if-nez v0, :cond_0

    .line 11
    .line 12
    const-string v0, ""

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :catchall_0
    move-exception v0

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :goto_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 20
    .line 21
    .line 22
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    monitor-exit p0

    .line 24
    return-object v0

    .line 25
    :goto_1
    monitor-exit p0

    .line 26
    throw v0
.end method

.method declared-synchronized s(JJLjava/lang/String;Ljava/lang/String;)Z
    .locals 6

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/Y;->h:Z

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_7

    .line 6
    .line 7
    iget-wide v2, p0, Lcom/lituty/megacraftpe/Y;->g:J

    .line 8
    .line 9
    cmp-long v0, p1, v2

    .line 10
    .line 11
    if-gez v0, :cond_0

    .line 12
    .line 13
    goto/16 :goto_1

    .line 14
    .line 15
    :cond_0
    const-wide/16 v4, 0x0

    .line 16
    .line 17
    cmp-long v0, p1, v2

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    cmp-long v0, p3, v4

    .line 22
    .line 23
    if-nez v0, :cond_2

    .line 24
    .line 25
    :cond_1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/Y;->g()V

    .line 26
    .line 27
    .line 28
    iget-object v0, p0, Lcom/lituty/megacraftpe/Y;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 29
    .line 30
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 31
    .line 32
    .line 33
    iput-wide p1, p0, Lcom/lituty/megacraftpe/Y;->g:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    :cond_2
    const/4 p1, 0x1

    .line 36
    cmp-long p2, p3, v4

    .line 37
    .line 38
    if-nez p2, :cond_3

    .line 39
    .line 40
    monitor-exit p0

    .line 41
    return p1

    .line 42
    :cond_3
    cmp-long p2, p3, v4

    .line 43
    .line 44
    if-gez p2, :cond_6

    .line 45
    .line 46
    const-wide/high16 v2, -0x8000000000000000L

    .line 47
    .line 48
    cmp-long p2, p3, v2

    .line 49
    .line 50
    if-eqz p2, :cond_6

    .line 51
    .line 52
    if-eqz p5, :cond_6

    .line 53
    .line 54
    :try_start_1
    invoke-virtual {p5}, Ljava/lang/String;->length()I

    .line 55
    .line 56
    .line 57
    move-result p2

    .line 58
    const/16 v0, 0x200

    .line 59
    .line 60
    if-gt p2, v0, :cond_6

    .line 61
    .line 62
    iget-object p2, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 63
    .line 64
    invoke-interface {p2}, Ljava/util/Map;->size()I

    .line 65
    .line 66
    .line 67
    move-result p2

    .line 68
    const/16 v0, 0x20

    .line 69
    .line 70
    if-lt p2, v0, :cond_4

    .line 71
    .line 72
    goto :goto_0

    .line 73
    :cond_4
    iget-object p2, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 74
    .line 75
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 76
    .line 77
    .line 78
    move-result-object v0

    .line 79
    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 83
    if-eqz p2, :cond_5

    .line 84
    .line 85
    monitor-exit p0

    .line 86
    return p1

    .line 87
    :cond_5
    :try_start_2
    invoke-static {p5}, Lcom/lituty/megacraftpe/Y;->v(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    new-instance p2, Lcom/lituty/megacraftpe/X;

    .line 91
    .line 92
    const/4 v0, 0x0

    .line 93
    invoke-direct {p2, v0}, Lcom/lituty/megacraftpe/X;-><init>(Lcom/lituty/megacraftpe/U;)V

    .line 94
    .line 95
    .line 96
    iget-wide v2, p0, Lcom/lituty/megacraftpe/Y;->g:J

    .line 97
    .line 98
    iput-wide v2, p2, Lcom/lituty/megacraftpe/X;->a:J

    .line 99
    .line 100
    iput-wide p3, p2, Lcom/lituty/megacraftpe/X;->b:J

    .line 101
    .line 102
    iput-object p5, p2, Lcom/lituty/megacraftpe/X;->c:Ljava/lang/String;

    .line 103
    .line 104
    const-string p5, "skin:slim"

    .line 105
    .line 106
    invoke-virtual {p5, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 107
    .line 108
    .line 109
    move-result p5

    .line 110
    iput-boolean p5, p2, Lcom/lituty/megacraftpe/X;->d:Z

    .line 111
    .line 112
    iget-object p5, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 113
    .line 114
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 115
    .line 116
    .line 117
    move-result-object p6

    .line 118
    invoke-interface {p5, p6, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 119
    .line 120
    .line 121
    iget-object p5, p0, Lcom/lituty/megacraftpe/Y;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 122
    .line 123
    new-instance p6, Lcom/lituty/megacraftpe/P;

    .line 124
    .line 125
    invoke-direct {p6, p0, p2}, Lcom/lituty/megacraftpe/P;-><init>(Lcom/lituty/megacraftpe/Y;Lcom/lituty/megacraftpe/X;)V

    .line 126
    .line 127
    .line 128
    invoke-virtual {p5, p6}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 129
    .line 130
    .line 131
    move-result-object p5

    .line 132
    iput-object p5, p2, Lcom/lituty/megacraftpe/X;->g:Ljava/util/concurrent/Future;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 133
    .line 134
    monitor-exit p0

    .line 135
    return p1

    .line 136
    :catchall_0
    move-exception p1

    .line 137
    goto :goto_2

    .line 138
    :catch_0
    :try_start_3
    iget-object p1, p0, Lcom/lituty/megacraftpe/Y;->f:Ljava/util/Map;

    .line 139
    .line 140
    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 141
    .line 142
    .line 143
    move-result-object p2

    .line 144
    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 145
    .line 146
    .line 147
    monitor-exit p0

    .line 148
    return v1

    .line 149
    :cond_6
    :goto_0
    monitor-exit p0

    .line 150
    return v1

    .line 151
    :cond_7
    :goto_1
    monitor-exit p0

    .line 152
    return v1

    .line 153
    :goto_2
    monitor-exit p0

    .line 154
    throw p1
.end method
