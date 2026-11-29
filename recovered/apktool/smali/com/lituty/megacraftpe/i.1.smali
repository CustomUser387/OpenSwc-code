.class final Lcom/lituty/megacraftpe/i;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Landroid/content/Context;

.field private final b:Landroid/content/SharedPreferences;

.field private final c:Landroid/content/SharedPreferences;

.field private final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final e:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final f:Ljava/util/concurrent/ArrayBlockingQueue;

.field private volatile g:Z

.field private h:J

.field private volatile i:Ljava/net/HttpURLConnection;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 11

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 5
    .line 6
    const/16 v1, 0x20

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/lituty/megacraftpe/i;->f:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 12
    .line 13
    const-wide/16 v0, 0x0

    .line 14
    .line 15
    iput-wide v0, p0, Lcom/lituty/megacraftpe/i;->h:J

    .line 16
    .line 17
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    iput-object p1, p0, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 22
    .line 23
    const-string v0, "community_auth"

    .line 24
    .line 25
    const/4 v1, 0x0

    .line 26
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iput-object v0, p0, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    .line 31
    .line 32
    const-string v0, "community_local"

    .line 33
    .line 34
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    iput-object p1, p0, Lcom/lituty/megacraftpe/i;->c:Landroid/content/SharedPreferences;

    .line 39
    .line 40
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 41
    .line 42
    sget-object v8, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 43
    .line 44
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 45
    .line 46
    const/16 v9, 0x8

    .line 47
    .line 48
    invoke-direct {v6, v9}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 49
    .line 50
    .line 51
    new-instance v7, Lcom/lituty/megacraftpe/c;

    .line 52
    .line 53
    invoke-direct {v7}, Lcom/lituty/megacraftpe/c;-><init>()V

    .line 54
    .line 55
    .line 56
    const/4 v1, 0x1

    .line 57
    const/4 v2, 0x1

    .line 58
    const-wide/16 v3, 0x1e

    .line 59
    .line 60
    move-object v0, p1

    .line 61
    move-object v5, v8

    .line 62
    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 63
    .line 64
    .line 65
    iput-object p1, p0, Lcom/lituty/megacraftpe/i;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 66
    .line 67
    const/4 v10, 0x1

    .line 68
    invoke-virtual {p1, v10}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 69
    .line 70
    .line 71
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 72
    .line 73
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 74
    .line 75
    invoke-direct {v6, v9}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 76
    .line 77
    .line 78
    new-instance v7, Lcom/lituty/megacraftpe/d;

    .line 79
    .line 80
    invoke-direct {v7}, Lcom/lituty/megacraftpe/d;-><init>()V

    .line 81
    .line 82
    .line 83
    move-object v0, p1

    .line 84
    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 85
    .line 86
    .line 87
    iput-object p1, p0, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 88
    .line 89
    invoke-virtual {p1, v10}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    .line 90
    .line 91
    .line 92
    return-void
.end method

.method private synthetic A(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 1
    new-instance v0, Lcom/lituty/megacraftpe/d0;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    .line 10
    .line 11
    .line 12
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/d0;->d(Ljava/lang/String;)Ljava/io/File;

    .line 13
    .line 14
    .line 15
    move-result-object p1

    .line 16
    return-object p1
.end method

.method private synthetic B(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/i;->m(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static C([B)Ljava/lang/String;
    .locals 10

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    const/4 v2, 0x0

    .line 8
    :goto_0
    array-length v3, p0

    .line 9
    if-ge v2, v3, :cond_4

    .line 10
    .line 11
    aget-byte v3, p0, v2

    .line 12
    .line 13
    and-int/lit16 v4, v3, 0xff

    .line 14
    .line 15
    add-int/lit8 v5, v2, 0x1

    .line 16
    .line 17
    array-length v6, p0

    .line 18
    if-ge v5, v6, :cond_0

    .line 19
    .line 20
    aget-byte v6, p0, v5

    .line 21
    .line 22
    and-int/lit16 v6, v6, 0xff

    .line 23
    .line 24
    goto :goto_1

    .line 25
    :cond_0
    const/4 v6, 0x0

    .line 26
    :goto_1
    add-int/lit8 v7, v2, 0x2

    .line 27
    .line 28
    array-length v8, p0

    .line 29
    if-ge v7, v8, :cond_1

    .line 30
    .line 31
    aget-byte v8, p0, v7

    .line 32
    .line 33
    and-int/lit16 v8, v8, 0xff

    .line 34
    .line 35
    goto :goto_2

    .line 36
    :cond_1
    const/4 v8, 0x0

    .line 37
    :goto_2
    shr-int/lit8 v4, v4, 0x2

    .line 38
    .line 39
    const-string v9, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    .line 40
    .line 41
    invoke-virtual {v9, v4}, Ljava/lang/String;->charAt(I)C

    .line 42
    .line 43
    .line 44
    move-result v4

    .line 45
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 46
    .line 47
    .line 48
    and-int/lit8 v3, v3, 0x3

    .line 49
    .line 50
    shl-int/lit8 v3, v3, 0x4

    .line 51
    .line 52
    shr-int/lit8 v4, v6, 0x4

    .line 53
    .line 54
    or-int/2addr v3, v4

    .line 55
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    .line 56
    .line 57
    .line 58
    move-result v3

    .line 59
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    array-length v3, p0

    .line 63
    const/16 v4, 0x3d

    .line 64
    .line 65
    if-ge v5, v3, :cond_2

    .line 66
    .line 67
    and-int/lit8 v3, v6, 0xf

    .line 68
    .line 69
    shl-int/lit8 v3, v3, 0x2

    .line 70
    .line 71
    shr-int/lit8 v5, v8, 0x6

    .line 72
    .line 73
    or-int/2addr v3, v5

    .line 74
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    .line 75
    .line 76
    .line 77
    move-result v3

    .line 78
    goto :goto_3

    .line 79
    :cond_2
    const/16 v3, 0x3d

    .line 80
    .line 81
    :goto_3
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    array-length v3, p0

    .line 85
    if-ge v7, v3, :cond_3

    .line 86
    .line 87
    and-int/lit8 v3, v8, 0x3f

    .line 88
    .line 89
    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    :cond_3
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 94
    .line 95
    .line 96
    add-int/lit8 v2, v2, 0x3

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 100
    .line 101
    .line 102
    move-result-object p0

    .line 103
    return-object p0
.end method

.method private static E(Ljava/lang/String;)Z
    .locals 1

    .line 1
    const-string v0, "/forum/"

    .line 2
    .line 3
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_1

    .line 8
    .line 9
    const-string v0, "/mods"

    .line 10
    .line 11
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result v0

    .line 15
    if-nez v0, :cond_1

    .line 16
    .line 17
    const-string v0, "/comments?"

    .line 18
    .line 19
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-eqz p0, :cond_0

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    const/4 p0, 0x0

    .line 27
    goto :goto_1

    .line 28
    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 29
    :goto_1
    return p0
.end method

.method private F(ILjava/lang/String;Lorg/json/JSONObject;Z)V
    .locals 16

    move-object/from16 v1, p0

    move/from16 v0, p1

    move-object/from16 v2, p2

    .line 1
    const-string v3, "server_time"

    const-string v4, "error"

    iget-object v5, v1, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    const-string v6, "token"

    const-string v7, ""

    invoke-interface {v5, v6, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/16 v6, 0x191

    const/4 v7, 0x0

    if-eqz v5, :cond_0

    const-string v2, "session_expired"

    invoke-static {v2}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {v1, v0, v6, v2, v7}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void

    .line 2
    :cond_0
    iget-object v5, v1, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v8, Lcom/lituty/megacraftpe/e;

    invoke-direct {v8, v1, v2}, Lcom/lituty/megacraftpe/e;-><init>(Lcom/lituty/megacraftpe/i;Ljava/lang/String;)V

    invoke-virtual {v5, v8}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 3
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x16

    cmp-long v13, v8, v10

    if-ltz v13, :cond_e

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/32 v10, 0x4000000

    cmp-long v13, v8, v10

    if-gtz v13, :cond_e

    .line 4
    invoke-virtual/range {p3 .. p3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v8, v9}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    array-length v9, v8

    const/16 v10, 0x1000

    if-gt v9, v10, :cond_d

    invoke-static {v8}, Lcom/lituty/megacraftpe/i;->C([B)Ljava/lang/String;

    move-result-object v8

    .line 5
    new-instance v9, Ljava/net/URL;

    const-string v10, "https://latecraft.ru/megacraft/api/v1/mods/upload"

    invoke-direct {v9, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v9}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v15

    iput-object v15, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 6
    :try_start_0
    const-string v9, "POST"

    invoke-virtual {v15, v9}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const v9, 0x1d4c0

    invoke-virtual {v15, v9}, Ljava/net/URLConnection;->setReadTimeout(I)V

    const/4 v14, 0x1

    invoke-virtual {v15, v14}, Ljava/net/URLConnection;->setDoOutput(Z)V

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v9

    invoke-virtual {v15, v9, v10}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(J)V

    const-string v9, "Content-Type"

    const-string v10, "application/zip"

    invoke-virtual {v15, v9, v10}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "Authorization"

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "Bearer "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v15, v9, v10}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 7
    const-string v9, "X-MegaCraft-Archive-Sha256"

    invoke-virtual {v15, v9, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v9, "X-MegaCraft-Mod"

    invoke-virtual {v15, v9, v8}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    const-string v9, "POST"

    const-string v10, "/mods/upload"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "\n"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/lituty/megacraftpe/j;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iget-wide v6, v1, Lcom/lituty/megacraftpe/i;->h:J

    move-object v8, v15

    move-wide v13, v6

    invoke-static/range {v8 .. v14}, Lcom/lituty/megacraftpe/j;->d(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 9
    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v15}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_9

    const v7, 0x8000

    :try_start_2
    new-array v7, v7, [B

    :goto_0
    invoke-virtual {v6, v7}, Ljava/io/InputStream;->read([B)I

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    const/4 v9, -0x1

    if-eq v8, v9, :cond_2

    :try_start_3
    iget-boolean v9, v1, Lcom/lituty/megacraftpe/i;->g:Z

    if-nez v9, :cond_1

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v9

    if-nez v9, :cond_1

    const/4 v9, 0x0

    invoke-virtual {v5, v7, v9, v8}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v3, v0

    const/4 v2, 0x0

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2
    if-eqz v5, :cond_3

    :try_start_4
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object v3, v0

    const/4 v2, 0x0

    goto/16 :goto_8

    :cond_3
    :goto_1
    :try_start_5
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    .line 10
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5

    const/16 v6, 0x190

    if-lt v5, v6, :cond_4

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_2

    :catchall_2
    move-exception v0

    const/4 v2, 0x0

    goto/16 :goto_a

    :cond_4
    invoke-virtual {v15}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_2
    const/high16 v7, 0x80000

    :try_start_6
    invoke-static {v6, v7}, Lcom/lituty/megacraftpe/i;->G(Ljava/io/InputStream;I)[B

    move-result-object v7

    invoke-static {v7}, Lcom/lituty/megacraftpe/i;->u([B)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    if-eqz v6, :cond_5

    :try_start_7
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    :cond_5
    if-nez p4, :cond_7

    const/16 v6, 0x193

    if-ne v5, v6, :cond_7

    .line 11
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_7

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v6, "code"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "client_clock"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-wide/16 v10, 0x0

    cmp-long v4, v8, v10

    if-lez v4, :cond_7

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    const-wide/16 v5, 0x3e8

    mul-long v3, v3, v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v3, v5

    iput-wide v3, v1, Lcom/lituty/megacraftpe/i;->h:J

    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    move-object/from16 v3, p3

    const/4 v4, 0x1

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/lituty/megacraftpe/i;->F(ILjava/lang/String;Lorg/json/JSONObject;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 12
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v0, v15, :cond_6

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_6
    return-void

    :cond_7
    const/4 v2, 0x0

    const/16 v3, 0x191

    if-ne v5, v3, :cond_8

    .line 13
    :try_start_8
    iget-object v3, v1, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_8
    const/4 v3, 0x0

    goto :goto_3

    :catchall_3
    move-exception v0

    goto :goto_a

    :goto_3
    invoke-direct {v1, v0, v5, v7, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 14
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v0, v15, :cond_9

    iput-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_9
    return-void

    :catchall_4
    move-exception v0

    const/4 v2, 0x0

    move-object v3, v0

    if-eqz v6, :cond_a

    .line 15
    :try_start_9
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object v4, v0

    :try_start_a
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_4
    throw v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    :catchall_6
    move-exception v0

    const/4 v2, 0x0

    move-object v3, v0

    :goto_5
    if-eqz v5, :cond_b

    .line 16
    :try_start_b
    invoke-virtual {v5}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    goto :goto_7

    :catchall_7
    move-exception v0

    move-object v4, v0

    :try_start_c
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_7

    :catchall_8
    move-exception v0

    :goto_6
    move-object v3, v0

    goto :goto_8

    :cond_b
    :goto_7
    throw v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :catchall_9
    move-exception v0

    const/4 v2, 0x0

    goto :goto_6

    :goto_8
    :try_start_d
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_a

    goto :goto_9

    :catchall_a
    move-exception v0

    move-object v4, v0

    :try_start_e
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw v3
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 17
    :goto_a
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v3, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v3, v15, :cond_c

    iput-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_c
    throw v0

    .line 18
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v2, "metadata"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 19
    :cond_e
    new-instance v0, Ljava/io/IOException;

    const-string v2, "limit"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_c

    :goto_b
    throw v0

    :goto_c
    goto :goto_b
.end method

.method private static G(Ljava/io/InputStream;I)[B
    .locals 4

    .line 1
    if-eqz p0, :cond_2

    .line 2
    .line 3
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 6
    .line 7
    .line 8
    const/16 v1, 0x2000

    .line 9
    .line 10
    new-array v1, v1, [B

    .line 11
    .line 12
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    .line 13
    .line 14
    .line 15
    move-result v2

    .line 16
    const/4 v3, -0x1

    .line 17
    if-eq v2, v3, :cond_1

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 20
    .line 21
    .line 22
    move-result v3

    .line 23
    add-int/2addr v3, v2

    .line 24
    if-gt v3, p1, :cond_0

    .line 25
    .line 26
    const/4 v3, 0x0

    .line 27
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 28
    .line 29
    .line 30
    goto :goto_0

    .line 31
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 32
    .line 33
    const-string p1, "limit"

    .line 34
    .line 35
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 36
    .line 37
    .line 38
    throw p0

    .line 39
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0

    .line 44
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 45
    .line 46
    const-string p1, "empty"

    .line 47
    .line 48
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    goto :goto_2

    .line 52
    :goto_1
    throw p0

    .line 53
    :goto_2
    goto :goto_1
.end method

.method private static H(Ljava/io/File;I)[B
    .locals 1

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-static {v0, p1}, Lcom/lituty/megacraftpe/i;->G(Ljava/io/InputStream;I)[B

    .line 7
    .line 8
    .line 9
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 11
    .line 12
    .line 13
    return-object p0

    .line 14
    :catchall_0
    move-exception p0

    .line 15
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :catchall_1
    move-exception p1

    .line 20
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 21
    .line 22
    .line 23
    :goto_0
    throw p0
.end method

.method private I(Ljava/lang/String;Z)Lorg/json/JSONObject;
    .locals 11

    .line 1
    const-string v0, "server_time"

    .line 2
    .line 3
    const-string v1, "error"

    .line 4
    .line 5
    new-instance v2, Ljava/lang/StringBuilder;

    .line 6
    .line 7
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 8
    .line 9
    .line 10
    const-string v3, "/mods/"

    .line 11
    .line 12
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 16
    .line 17
    .line 18
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v6

    .line 22
    iget-object v2, p0, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    .line 23
    .line 24
    const-string v3, "token"

    .line 25
    .line 26
    const-string v4, ""

    .line 27
    .line 28
    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v8

    .line 32
    new-instance v2, Ljava/net/URL;

    .line 33
    .line 34
    new-instance v3, Ljava/lang/StringBuilder;

    .line 35
    .line 36
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 37
    .line 38
    .line 39
    const-string v4, "https://latecraft.ru/megacraft/api/v1"

    .line 40
    .line 41
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 45
    .line 46
    .line 47
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v3

    .line 51
    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 52
    .line 53
    .line 54
    invoke-direct {p0, v2}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 55
    .line 56
    .line 57
    move-result-object v2

    .line 58
    iput-object v2, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 59
    .line 60
    const/4 v3, 0x0

    .line 61
    :try_start_0
    const-string v4, "GET"

    .line 62
    .line 63
    invoke-virtual {v2, v4}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    .line 67
    .line 68
    .line 69
    move-result v4

    .line 70
    if-nez v4, :cond_0

    .line 71
    .line 72
    const-string v4, "Authorization"

    .line 73
    .line 74
    new-instance v5, Ljava/lang/StringBuilder;

    .line 75
    .line 76
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 77
    .line 78
    .line 79
    const-string v7, "Bearer "

    .line 80
    .line 81
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 85
    .line 86
    .line 87
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 88
    .line 89
    .line 90
    move-result-object v5

    .line 91
    invoke-virtual {v2, v4, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    goto :goto_0

    .line 95
    :catchall_0
    move-exception p1

    .line 96
    goto/16 :goto_3

    .line 97
    .line 98
    :cond_0
    :goto_0
    const-string v5, "GET"

    .line 99
    .line 100
    const-string v7, ""

    .line 101
    .line 102
    iget-wide v9, p0, Lcom/lituty/megacraftpe/i;->h:J

    .line 103
    .line 104
    move-object v4, v2

    .line 105
    invoke-static/range {v4 .. v10}, Lcom/lituty/megacraftpe/j;->c(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 106
    .line 107
    .line 108
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    const/16 v5, 0x190

    .line 113
    .line 114
    if-lt v4, v5, :cond_1

    .line 115
    .line 116
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    .line 117
    .line 118
    .line 119
    move-result-object v5

    .line 120
    goto :goto_1

    .line 121
    :cond_1
    invoke-virtual {v2}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 122
    .line 123
    .line 124
    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 125
    :goto_1
    const/high16 v6, 0x80000

    .line 126
    .line 127
    :try_start_1
    invoke-static {v5, v6}, Lcom/lituty/megacraftpe/i;->G(Ljava/io/InputStream;I)[B

    .line 128
    .line 129
    .line 130
    move-result-object v6

    .line 131
    invoke-static {v6}, Lcom/lituty/megacraftpe/i;->u([B)Lorg/json/JSONObject;

    .line 132
    .line 133
    .line 134
    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 135
    if-eqz v5, :cond_2

    .line 136
    .line 137
    :try_start_2
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 138
    .line 139
    .line 140
    :cond_2
    if-nez p2, :cond_4

    .line 141
    .line 142
    const/16 p2, 0x193

    .line 143
    .line 144
    if-ne v4, p2, :cond_4

    .line 145
    .line 146
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 147
    .line 148
    .line 149
    move-result-object p2

    .line 150
    if-eqz p2, :cond_4

    .line 151
    .line 152
    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 153
    .line 154
    .line 155
    move-result-object p2

    .line 156
    const-string v1, "code"

    .line 157
    .line 158
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object p2

    .line 162
    const-string v1, "client_clock"

    .line 163
    .line 164
    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 165
    .line 166
    .line 167
    move-result p2

    .line 168
    if-eqz p2, :cond_4

    .line 169
    .line 170
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 171
    .line 172
    .line 173
    move-result-wide v7

    .line 174
    const-wide/16 v9, 0x0

    .line 175
    .line 176
    cmp-long p2, v7, v9

    .line 177
    .line 178
    if-lez p2, :cond_4

    .line 179
    .line 180
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    .line 181
    .line 182
    .line 183
    move-result-wide v0

    .line 184
    const-wide/16 v4, 0x3e8

    .line 185
    .line 186
    mul-long v0, v0, v4

    .line 187
    .line 188
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 189
    .line 190
    .line 191
    move-result-wide v4

    .line 192
    sub-long/2addr v0, v4

    .line 193
    iput-wide v0, p0, Lcom/lituty/megacraftpe/i;->h:J

    .line 194
    .line 195
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 196
    .line 197
    .line 198
    const/4 p2, 0x1

    .line 199
    invoke-direct {p0, p1, p2}, Lcom/lituty/megacraftpe/i;->I(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 200
    .line 201
    .line 202
    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 203
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 204
    .line 205
    .line 206
    iget-object p2, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 207
    .line 208
    if-ne p2, v2, :cond_3

    .line 209
    .line 210
    iput-object v3, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 211
    .line 212
    :cond_3
    return-object p1

    .line 213
    :cond_4
    const/16 p2, 0xc8

    .line 214
    .line 215
    const-string v0, "mod"

    .line 216
    .line 217
    if-ne v4, p2, :cond_7

    .line 218
    .line 219
    :try_start_3
    const-string p2, "ok"

    .line 220
    .line 221
    invoke-virtual {v6, p2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 222
    .line 223
    .line 224
    move-result p2

    .line 225
    if-eqz p2, :cond_7

    .line 226
    .line 227
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 228
    .line 229
    .line 230
    move-result-object p2

    .line 231
    const-string v1, "id"

    .line 232
    .line 233
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 234
    .line 235
    .line 236
    move-result-object v1

    .line 237
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 238
    .line 239
    .line 240
    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 241
    if-eqz p1, :cond_6

    .line 242
    .line 243
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 244
    .line 245
    .line 246
    iget-object p1, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 247
    .line 248
    if-ne p1, v2, :cond_5

    .line 249
    .line 250
    iput-object v3, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 251
    .line 252
    :cond_5
    return-object p2

    .line 253
    :cond_6
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    .line 254
    .line 255
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 256
    .line 257
    .line 258
    throw p1

    .line 259
    :cond_7
    new-instance p1, Ljava/io/IOException;

    .line 260
    .line 261
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 262
    .line 263
    .line 264
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 265
    :catchall_1
    move-exception p1

    .line 266
    if-eqz v5, :cond_8

    .line 267
    .line 268
    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 269
    .line 270
    .line 271
    goto :goto_2

    .line 272
    :catchall_2
    move-exception p2

    .line 273
    :try_start_6
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 274
    .line 275
    .line 276
    :cond_8
    :goto_2
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 277
    :goto_3
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 278
    .line 279
    .line 280
    iget-object p2, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 281
    .line 282
    if-ne p2, v2, :cond_9

    .line 283
    .line 284
    iput-object v3, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 285
    .line 286
    :cond_9
    throw p1
.end method

.method private static K([B)Ljava/lang/String;
    .locals 8

    .line 1
    const/4 v0, 0x1

    .line 2
    new-instance v1, Ljava/lang/StringBuilder;

    .line 3
    .line 4
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 5
    .line 6
    .line 7
    const-string v2, "SHA-256"

    .line 8
    .line 9
    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 10
    .line 11
    .line 12
    move-result-object v2

    .line 13
    invoke-virtual {v2, p0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    array-length v2, p0

    .line 18
    const/4 v3, 0x0

    .line 19
    const/4 v4, 0x0

    .line 20
    :goto_0
    if-ge v4, v2, :cond_0

    .line 21
    .line 22
    aget-byte v5, p0, v4

    .line 23
    .line 24
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 25
    .line 26
    and-int/lit16 v5, v5, 0xff

    .line 27
    .line 28
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    new-array v7, v0, [Ljava/lang/Object;

    .line 33
    .line 34
    aput-object v5, v7, v3

    .line 35
    .line 36
    const-string v5, "%02x"

    .line 37
    .line 38
    invoke-static {v6, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    .line 44
    .line 45
    add-int/2addr v4, v0

    .line 46
    goto :goto_0

    .line 47
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object p0

    .line 51
    return-object p0
.end method

.method private static L(Ljava/io/File;[B)V
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 4
    .line 5
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v2

    .line 12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 13
    .line 14
    .line 15
    const-string v2, ".tmp"

    .line 16
    .line 17
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 18
    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v1

    .line 24
    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    .line 28
    .line 29
    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 30
    .line 31
    .line 32
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 36
    .line 37
    .line 38
    move-result-object p1

    .line 39
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 40
    .line 41
    .line 42
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 46
    .line 47
    .line 48
    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 49
    if-eqz p0, :cond_0

    .line 50
    .line 51
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 52
    .line 53
    .line 54
    return-void

    .line 55
    :cond_0
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    .line 56
    .line 57
    const-string p1, "storage"

    .line 58
    .line 59
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 63
    :catchall_0
    move-exception p0

    .line 64
    goto :goto_1

    .line 65
    :catchall_1
    move-exception p0

    .line 66
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 67
    .line 68
    .line 69
    goto :goto_0

    .line 70
    :catchall_2
    move-exception p1

    .line 71
    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 72
    .line 73
    .line 74
    :goto_0
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 75
    :goto_1
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 76
    .line 77
    .line 78
    throw p0
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/i;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/i;->B(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/i;->y(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/i;->z(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic d(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/i;->v(Ljava/io/File;Ljava/io/File;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic e(Lcom/lituty/megacraftpe/i;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/i;->x(Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic f(Lcom/lituty/megacraftpe/i;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/i;->A(Ljava/lang/String;)Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic g(Lcom/lituty/megacraftpe/i;Lcom/lituty/megacraftpe/h;Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/i;->w(Lcom/lituty/megacraftpe/h;Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 2

    .line 1
    invoke-virtual {p1}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "https"

    .line 6
    .line 7
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    invoke-virtual {p1}, Ljava/net/URL;->getHost()Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v1, "latecraft.ru"

    .line 18
    .line 19
    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    invoke-virtual {p1}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    if-nez v0, :cond_1

    .line 30
    .line 31
    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    const/4 v1, -0x1

    .line 36
    if-eq v0, v1, :cond_0

    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/net/URL;->getPort()I

    .line 39
    .line 40
    .line 41
    move-result v0

    .line 42
    const/16 v1, 0x1bb

    .line 43
    .line 44
    if-ne v0, v1, :cond_1

    .line 45
    .line 46
    :cond_0
    invoke-virtual {p1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    .line 47
    .line 48
    .line 49
    move-result-object p1

    .line 50
    check-cast p1, Ljavax/net/ssl/HttpsURLConnection;

    .line 51
    .line 52
    const/16 v0, 0x2ee0

    .line 53
    .line 54
    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    .line 55
    .line 56
    .line 57
    const/16 v0, 0x4e20

    .line 58
    .line 59
    invoke-virtual {p1, v0}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 60
    .line 61
    .line 62
    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 64
    .line 65
    .line 66
    const-string v0, "User-Agent"

    .line 67
    .line 68
    const-string v1, "MegaCraft/0.2.1 Community/1"

    .line 69
    .line 70
    invoke-virtual {p1, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 71
    .line 72
    .line 73
    return-object p1

    .line 74
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 75
    .line 76
    const-string v0, "origin"

    .line 77
    .line 78
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 79
    .line 80
    .line 81
    throw p1
.end method

.method private j(Lorg/json/JSONObject;)V
    .locals 8

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/i;->o()Ljava/util/TreeSet;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    const-string v1, "threads"

    .line 6
    .line 7
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    const-string v2, "id"

    .line 12
    .line 13
    const-string v3, "favorite"

    .line 14
    .line 15
    if-eqz v1, :cond_0

    .line 16
    .line 17
    const/4 v4, 0x0

    .line 18
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    .line 19
    .line 20
    .line 21
    move-result v5

    .line 22
    if-ge v4, v5, :cond_0

    .line 23
    .line 24
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    .line 25
    .line 26
    .line 27
    move-result-object v5

    .line 28
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 29
    .line 30
    .line 31
    move-result-wide v6

    .line 32
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 33
    .line 34
    .line 35
    move-result-object v6

    .line 36
    invoke-interface {v0, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 41
    .line 42
    .line 43
    add-int/lit8 v4, v4, 0x1

    .line 44
    .line 45
    goto :goto_0

    .line 46
    :cond_0
    const-string v1, "thread"

    .line 47
    .line 48
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 49
    .line 50
    .line 51
    move-result-object p1

    .line 52
    if-eqz p1, :cond_1

    .line 53
    .line 54
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 55
    .line 56
    .line 57
    move-result-wide v1

    .line 58
    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 59
    .line 60
    .line 61
    move-result-object v1

    .line 62
    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    .line 63
    .line 64
    .line 65
    move-result v0

    .line 66
    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 67
    .line 68
    .line 69
    :cond_1
    return-void
.end method

.method private k(IILorg/json/JSONObject;Z)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/i;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->f:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 7
    .line 8
    new-instance v1, Lorg/json/JSONObject;

    .line 9
    .line 10
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 11
    .line 12
    .line 13
    const-string v2, "id"

    .line 14
    .line 15
    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    const-string v1, "status"

    .line 20
    .line 21
    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-string p2, "body"

    .line 26
    .line 27
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const-string p2, "cached"

    .line 32
    .line 33
    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 34
    .line 35
    .line 36
    move-result-object p1

    .line 37
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 42
    .line 43
    .line 44
    :catch_0
    return-void
.end method

.method private static l(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    :try_start_0
    const-string v1, "schema"

    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object v1

    .line 13
    const-string v2, "ok"

    .line 14
    .line 15
    const/4 v3, 0x0

    .line 16
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    const-string v2, "error"

    .line 21
    .line 22
    new-instance v3, Lorg/json/JSONObject;

    .line 23
    .line 24
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 25
    .line 26
    .line 27
    const-string v4, "code"

    .line 28
    .line 29
    invoke-virtual {v3, v4, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    invoke-virtual {v1, v2, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 34
    .line 35
    .line 36
    :catch_0
    return-object v0
.end method

.method private m(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 1
    const/4 v5, 0x0

    .line 2
    move-object v0, p0

    .line 3
    move v1, p1

    .line 4
    move-object v2, p2

    .line 5
    move-object v3, p3

    .line 6
    move-object v4, p4

    .line 7
    invoke-direct/range {v0 .. v5}, Lcom/lituty/megacraftpe/i;->n(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 8
    .line 9
    .line 10
    return-void
.end method

.method private n(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 35

    move-object/from16 v7, p0

    move/from16 v8, p1

    move-object/from16 v3, p2

    move-object/from16 v1, p3

    move-object/from16 v5, p4

    move/from16 v2, p5

    .line 1
    const-string v4, "server_time"

    const-string v6, "error"

    const-string v14, "application/json"

    const-string v15, "/me"

    const-string v9, "favorites=1"

    const-string v10, "favorite"

    const-string v11, "/feed?"

    invoke-virtual {v1, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v16

    .line 2
    new-instance v13, Ljava/io/File;

    iget-object v11, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v11}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v17, v4

    const-string v4, "community-feed-"

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v16, :cond_0

    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x2

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    const-string v4, "none"

    :goto_0
    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".json"

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v13, v11, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3
    new-instance v4, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ".etag"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v4, v11}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4
    iget-object v11, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    const-string v12, ""

    move-object/from16 v18, v6

    const-string v6, "token"

    invoke-interface {v11, v6, v12}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 5
    const-string v11, "/auth/logout"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_1

    iget-object v11, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v11}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v11

    invoke-interface {v11}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    move-object/from16 v19, v6

    .line 6
    :try_start_0
    const-string v11, "/publish"

    invoke-virtual {v1, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_12
    .catchall {:try_start_0 .. :try_end_0} :catchall_b

    const/16 v22, 0x3

    const-string v6, "/"

    if-eqz v11, :cond_2

    :try_start_1
    const-string v11, "/local/mods/"

    invoke-virtual {v1, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v22

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8, v1, v3, v2}, Lcom/lituty/megacraftpe/i;->F(ILjava/lang/String;Lorg/json/JSONObject;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object v1, v0

    const/4 v4, 0x0

    const/4 v6, 0x0

    goto/16 :goto_28

    :catch_0
    move-exception v0

    move-object v1, v0

    :goto_1
    const/4 v4, 0x0

    const/4 v6, 0x0

    goto/16 :goto_25

    .line 7
    :cond_2
    :try_start_2
    const-string v11, "/local/mods/install"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_12
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    if-eqz v11, :cond_3

    :try_start_3
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8, v1}, Lcom/lituty/megacraftpe/i;->s(ILorg/json/JSONObject;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    return-void

    .line 8
    :cond_3
    :try_start_4
    const-string v11, "/local/mods/prune"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_12
    .catchall {:try_start_4 .. :try_end_4} :catchall_b

    move-object/from16 v23, v13

    const-string v13, "schema"

    const-string v2, "ok"

    if-eqz v11, :cond_4

    :try_start_5
    new-instance v1, Lcom/lituty/megacraftpe/d0;

    iget-object v3, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-direct {v1, v3}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    invoke-virtual {v1}, Lcom/lituty/megacraftpe/d0;->s()V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xc8

    const/4 v3, 0x0

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    return-void

    :catch_1
    move-exception v0

    move-object v1, v0

    move-object/from16 v13, v23

    goto :goto_1

    .line 9
    :cond_4
    :try_start_6
    const-string v11, "/local/mods"

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_11
    .catchall {:try_start_6 .. :try_end_6} :catchall_b

    if-eqz v11, :cond_5

    :try_start_7
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "mods"

    new-instance v3, Lcom/lituty/megacraftpe/d0;

    iget-object v4, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    invoke-virtual {v3}, Lcom/lituty/megacraftpe/d0;->p()Lorg/json/JSONArray;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xc8

    const/4 v3, 0x0

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    return-void

    .line 10
    :cond_5
    :try_start_8
    const-string v11, "/local/mods/[a-f0-9]{64}(/remove)?"

    invoke-virtual {v1, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_11
    .catchall {:try_start_8 .. :try_end_8} :catchall_b

    if-eqz v11, :cond_7

    :try_start_9
    new-instance v3, Lcom/lituty/megacraftpe/d0;

    iget-object v4, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    aget-object v4, v4, v22

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const/4 v6, 0x1

    invoke-virtual {v5, v13, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "/remove"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v3, v4}, Lcom/lituty/megacraftpe/d0;->v(Ljava/lang/String;)V

    :goto_2
    const/16 v1, 0xc8

    const/4 v3, 0x0

    goto :goto_3

    :cond_6
    const-string v1, "mod"

    invoke-virtual {v3, v4}, Lcom/lituty/megacraftpe/d0;->j(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_2

    :goto_3
    invoke-direct {v7, v8, v1, v2, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_1
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    return-void

    .line 11
    :cond_7
    :try_start_a
    const-string v11, "/forum/threads/[1-9][0-9]{0,9}/favorite"

    invoke-virtual {v1, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v11
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_11
    .catchall {:try_start_a .. :try_end_a} :catchall_b

    move-object/from16 v24, v4

    const-string v4, "storage"

    if-eqz v11, :cond_c

    .line 12
    :try_start_b
    invoke-virtual {v1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, v22

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v11

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 13
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/Boolean;

    if-eqz v3, :cond_b

    .line 14
    invoke-direct/range {p0 .. p0}, Lcom/lituty/megacraftpe/i;->o()Ljava/util/TreeSet;

    move-result-object v3

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 15
    invoke-virtual {v3}, Ljava/util/TreeSet;->size()I

    move-result v5

    const/16 v6, 0x200

    if-lt v5, v6, :cond_8

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/TreeSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_8

    const-string v1, "favorites_limit"

    invoke-static {v1}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0x1a6

    const/4 v3, 0x0

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void

    :cond_8
    if-eqz v1, :cond_9

    .line 16
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/TreeSet;->remove(Ljava/lang/Object;)Z

    .line 17
    :goto_4
    iget-object v5, v7, Lcom/lituty/megacraftpe/i;->c:Landroid/content/SharedPreferences;

    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    const-string v6, "favorites"

    invoke-static {v3}, Lcom/lituty/megacraftpe/i;->t(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v5, v6, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 18
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v3, v13, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "thread_id"

    invoke-virtual {v2, v3, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v10, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xc8

    const/4 v3, 0x0

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void

    .line 19
    :cond_a
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 20
    :cond_b
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    .line 21
    :cond_c
    :try_start_c
    const-string v6, "/forum/threads?"

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_11
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    if-eqz v6, :cond_e

    :try_start_d
    invoke-virtual {v1, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_e

    .line 22
    invoke-direct/range {p0 .. p0}, Lcom/lituty/megacraftpe/i;->o()Ljava/util/TreeSet;

    move-result-object v6

    invoke-static {v6}, Lcom/lituty/megacraftpe/i;->t(Ljava/util/Set;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_d

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const/4 v4, 0x1

    invoke-virtual {v3, v13, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "threads"

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "page"

    const/16 v4, 0x3d

    invoke-virtual {v1, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v4

    const/4 v5, 0x1

    add-int/2addr v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "has_more"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xc8

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void

    .line 23
    :cond_d
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "favorites=0"

    invoke-virtual {v1, v9, v11}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&ids="

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_0

    :cond_e
    move-object v6, v1

    .line 24
    :try_start_e
    const-string v1, "/local/image"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_11
    .catchall {:try_start_e .. :try_end_e} :catchall_b

    if-eqz v1, :cond_f

    :try_start_f
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8, v1}, Lcom/lituty/megacraftpe/i;->p(ILorg/json/JSONObject;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1
    .catchall {:try_start_f .. :try_end_f} :catchall_0

    return-void

    .line 25
    :cond_f
    :try_start_10
    const-string v1, "/local/install"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_11
    .catchall {:try_start_10 .. :try_end_10} :catchall_b

    if-eqz v1, :cond_10

    :try_start_11
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, v5}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v8, v1}, Lcom/lituty/megacraftpe/i;->r(ILorg/json/JSONObject;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_1
    .catchall {:try_start_11 .. :try_end_11} :catchall_0

    return-void

    .line 26
    :cond_10
    :try_start_12
    const-string v1, "/local/remove"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_12} :catch_11
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    if-eqz v1, :cond_15

    .line 27
    :try_start_13
    new-instance v1, Ljava/io/File;

    iget-object v3, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v5, "community-pack.json"

    invoke-direct {v1, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 28
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_11

    goto :goto_5

    :cond_11
    new-instance v1, Ljava/io/IOException;

    invoke-direct {v1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 29
    :cond_12
    :goto_5
    new-instance v1, Ljava/io/File;

    iget-object v3, v7, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    const-string v4, "community-packs"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 30
    array-length v3, v1

    const/4 v4, 0x0

    :goto_6
    if-ge v4, v3, :cond_14

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v9, "[a-f0-9]{64}\\.zip"

    invoke-virtual {v6, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_13

    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    :cond_13
    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    .line 31
    :cond_14
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const/4 v3, 0x1

    invoke-virtual {v1, v13, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    const/16 v2, 0xc8

    const/4 v3, 0x0

    invoke-direct {v7, v8, v2, v1, v3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    return-void

    .line 32
    :cond_15
    :try_start_14
    invoke-virtual {v6, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_14} :catch_11
    .catchall {:try_start_14 .. :try_end_14} :catchall_b

    const/16 v13, 0x191

    const-wide/16 v10, 0x0

    const-wide/16 v25, 0x3e8

    const-string v9, "expires_at"

    if-eqz v1, :cond_17

    :try_start_15
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1, v9, v10, v11}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v27

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v29

    div-long v29, v29, v25

    cmp-long v1, v27, v29

    if-gtz v1, :cond_17

    .line 33
    :cond_16
    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const-string v1, "session_expired"

    invoke-static {v1}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v7, v8, v13, v1, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_15
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_15} :catch_1
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    return-void

    .line 34
    :cond_17
    :try_start_16
    new-instance v1, Ljava/net/URL;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "https://latecraft.ru/megacraft/api/v1"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v1, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v7, v1}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_16} :catch_11
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    :try_start_17
    iput-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 35
    invoke-virtual {v1, v3}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 36
    const-string v10, "Accept"

    invoke-virtual {v1, v10, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_10
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    if-nez v16, :cond_18

    .line 37
    :try_start_18
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_18

    const-string v10, "Authorization"

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "Bearer "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_2
    .catchall {:try_start_18 .. :try_end_18} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v6, v1

    const/4 v4, 0x0

    :goto_7
    move-object v1, v0

    goto/16 :goto_28

    :catch_2
    move-exception v0

    move-object v6, v1

    move-object/from16 v13, v23

    :goto_8
    const/4 v4, 0x0

    :goto_9
    move-object v1, v0

    goto/16 :goto_25

    .line 38
    :cond_18
    :goto_a
    :try_start_19
    invoke-static {v6}, Lcom/lituty/megacraftpe/i;->E(Ljava/lang/String;)Z

    move-result v10
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_10
    .catchall {:try_start_19 .. :try_end_19} :catchall_7

    if-eqz v10, :cond_19

    :try_start_1a
    iget-wide v10, v7, Lcom/lituty/megacraftpe/i;->h:J
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_4
    .catchall {:try_start_1a .. :try_end_1a} :catchall_1

    move-object v13, v9

    move-object v9, v1

    move-wide/from16 v29, v10

    const-wide/16 v27, 0x0

    move-object/from16 v10, p2

    move-object/from16 v22, v4

    const/high16 v4, 0x80000

    move-object v11, v6

    move-object/from16 v21, v12

    move-object/from16 v12, p4

    move-object/from16 v32, v13

    move-object/from16 v31, v23

    move-object/from16 v13, v21

    move-object/from16 v33, v14

    move-object/from16 v34, v15

    move-wide/from16 v14, v29

    :try_start_1b
    invoke-static/range {v9 .. v15}, Lcom/lituty/megacraftpe/j;->c(Ljava/net/HttpURLConnection;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_c

    :catch_3
    move-exception v0

    :goto_b
    move-object v6, v1

    move-object/from16 v13, v31

    goto :goto_8

    :catch_4
    move-exception v0

    move-object/from16 v31, v23

    const/high16 v4, 0x80000

    goto :goto_b

    :cond_19
    move-object/from16 v22, v4

    move-object/from16 v32, v9

    move-object/from16 v33, v14

    move-object/from16 v34, v15

    move-object/from16 v31, v23

    const/high16 v4, 0x80000

    const-wide/16 v27, 0x0

    :goto_c
    const/16 v9, 0x80

    if-eqz v16, :cond_1a

    .line 39
    invoke-virtual/range {v24 .. v24}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_1a

    invoke-virtual/range {v31 .. v31}, Ljava/io/File;->isFile()Z

    move-result v10

    if-eqz v10, :cond_1a

    const-string v10, "If-None-Match"

    new-instance v11, Ljava/lang/String;

    move-object/from16 v12, v24

    invoke-static {v12, v9}, Lcom/lituty/megacraftpe/i;->H(Ljava/io/File;I)[B

    move-result-object v13

    sget-object v14, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v11, v13, v14}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v1, v10, v11}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_3
    .catchall {:try_start_1b .. :try_end_1b} :catchall_1

    goto :goto_d

    :cond_1a
    move-object/from16 v12, v24

    .line 40
    :goto_d
    :try_start_1c
    const-string v10, "POST"

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_f
    .catchall {:try_start_1c .. :try_end_1c} :catchall_7

    if-eqz v10, :cond_1c

    .line 41
    :try_start_1d
    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v10}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1d .. :try_end_1d} :catch_5
    .catchall {:try_start_1d .. :try_end_1d} :catchall_1

    const/4 v11, 0x1

    .line 42
    :try_start_1e
    invoke-virtual {v1, v11}, Ljava/net/URLConnection;->setDoOutput(Z)V

    const-string v13, "Content-Type"

    const-string v14, "application/json; charset=utf-8"

    invoke-virtual {v1, v13, v14}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 43
    array-length v13, v10

    invoke-virtual {v1, v13}, Ljava/net/HttpURLConnection;->setFixedLengthStreamingMode(I)V

    .line 44
    invoke-virtual {v1}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v13
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_1e} :catch_3
    .catchall {:try_start_1e .. :try_end_1e} :catchall_1

    :try_start_1f
    invoke-virtual {v13, v10}, Ljava/io/OutputStream;->write([B)V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_2

    :try_start_20
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_3
    .catchall {:try_start_20 .. :try_end_20} :catchall_1

    goto :goto_f

    :catchall_2
    move-exception v0

    move-object v2, v0

    if-eqz v13, :cond_1b

    :try_start_21
    invoke-virtual {v13}, Ljava/io/OutputStream;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_3

    goto :goto_e

    :catchall_3
    move-exception v0

    move-object v3, v0

    :try_start_22
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1b
    :goto_e
    throw v2
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_22} :catch_3
    .catchall {:try_start_22 .. :try_end_22} :catchall_1

    :catch_5
    move-exception v0

    const/4 v11, 0x1

    goto :goto_b

    :cond_1c
    const/4 v11, 0x1

    .line 45
    :goto_f
    :try_start_23
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_23} :catch_f
    .catchall {:try_start_23 .. :try_end_23} :catchall_7

    const/16 v13, 0x130

    if-ne v10, v13, :cond_1e

    if-eqz v16, :cond_1e

    .line 46
    :try_start_24
    invoke-virtual/range {v31 .. v31}, Ljava/io/File;->isFile()Z

    move-result v13
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_24} :catch_8
    .catchall {:try_start_24 .. :try_end_24} :catchall_1

    if-eqz v13, :cond_1e

    move-object/from16 v13, v31

    :try_start_25
    invoke-static {v13, v4}, Lcom/lituty/megacraftpe/i;->H(Ljava/io/File;I)[B

    move-result-object v2

    invoke-static {v2}, Lcom/lituty/megacraftpe/i;->u([B)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v13, v5, v6}, Ljava/io/File;->setLastModified(J)Z
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_25 .. :try_end_25} :catch_7
    .catchall {:try_start_25 .. :try_end_25} :catchall_1

    const/16 v14, 0xc8

    const/4 v15, 0x0

    :try_start_26
    invoke-direct {v7, v8, v14, v2, v15}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_26} :catch_6
    .catchall {:try_start_26 .. :try_end_26} :catchall_1

    .line 47
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v2, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v2, v1, :cond_1d

    const/4 v1, 0x0

    iput-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_1d
    return-void

    :catch_6
    move-exception v0

    :goto_10
    move-object v6, v1

    goto/16 :goto_8

    :catch_7
    move-exception v0

    :goto_11
    const/16 v14, 0xc8

    const/4 v15, 0x0

    goto :goto_10

    :cond_1e
    move-object/from16 v13, v31

    const/16 v14, 0xc8

    const/4 v15, 0x0

    goto :goto_12

    :catch_8
    move-exception v0

    move-object/from16 v13, v31

    goto :goto_11

    :goto_12
    const/16 v11, 0x1f4

    if-ge v10, v11, :cond_33

    .line 48
    :try_start_27
    invoke-virtual {v1}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_32

    .line 49
    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    move-object/from16 v14, v33

    invoke-virtual {v11, v14}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_27} :catch_e
    .catchall {:try_start_27 .. :try_end_27} :catchall_7

    if-eqz v11, :cond_32

    const/16 v11, 0x190

    if-lt v10, v11, :cond_1f

    .line 50
    :try_start_28
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v11
    :try_end_28
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_28} :catch_6
    .catchall {:try_start_28 .. :try_end_28} :catchall_1

    goto :goto_13

    :cond_1f
    :try_start_29
    invoke-virtual {v1}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_29} :catch_e
    .catchall {:try_start_29 .. :try_end_29} :catchall_7

    .line 51
    :goto_13
    :try_start_2a
    invoke-static {v11, v4}, Lcom/lituty/megacraftpe/i;->G(Ljava/io/InputStream;I)[B

    move-result-object v14
    :try_end_2a
    .catchall {:try_start_2a .. :try_end_2a} :catchall_9

    if-eqz v11, :cond_20

    :try_start_2b
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_2b .. :try_end_2b} :catch_6
    .catchall {:try_start_2b .. :try_end_2b} :catchall_1

    .line 52
    :cond_20
    :try_start_2c
    invoke-static {v14}, Lcom/lituty/megacraftpe/i;->u([B)Lorg/json/JSONObject;

    move-result-object v11

    .line 53
    invoke-static {v6}, Lcom/lituty/megacraftpe/i;->E(Ljava/lang/String;)Z

    move-result v20
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2c} :catch_e
    .catchall {:try_start_2c .. :try_end_2c} :catchall_7

    if-eqz v20, :cond_23

    if-nez p5, :cond_23

    const/16 v4, 0x193

    if-ne v10, v4, :cond_23

    move-object/from16 v4, v18

    :try_start_2d
    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v18

    if-eqz v18, :cond_23

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v15, "code"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v15, "client_clock"

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_23

    move-object/from16 v4, v17

    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v17
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_2d} :catch_c
    .catchall {:try_start_2d .. :try_end_2d} :catchall_7

    cmp-long v15, v17, v27

    if-lez v15, :cond_23

    :try_start_2e
    invoke-virtual {v11, v4}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v9

    mul-long v9, v9, v25

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    sub-long/2addr v9, v11

    iput-wide v9, v7, Lcom/lituty/megacraftpe/i;->h:J

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v2, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_2e} :catch_b
    .catchall {:try_start_2e .. :try_end_2e} :catchall_6

    if-ne v2, v1, :cond_21

    const/4 v9, 0x0

    :try_start_2f
    iput-object v9, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_2f} :catch_9
    .catchall {:try_start_2f .. :try_end_2f} :catchall_4

    goto :goto_14

    :catchall_4
    move-exception v0

    move-object v6, v1

    move-object v4, v9

    goto/16 :goto_7

    :catch_9
    move-exception v0

    move-object v6, v1

    move-object v4, v9

    goto/16 :goto_9

    :cond_21
    const/4 v9, 0x0

    :goto_14
    const/4 v10, 0x1

    move-object v15, v1

    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    const/high16 v11, 0x80000

    move-object v4, v6

    move-object/from16 v5, p4

    const/16 v12, 0xc8

    const/4 v14, 0x0

    move v6, v10

    :try_start_30
    invoke-direct/range {v1 .. v6}, Lcom/lituty/megacraftpe/i;->n(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_30} :catch_a
    .catchall {:try_start_30 .. :try_end_30} :catchall_5

    .line 54
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v1, v15, :cond_22

    iput-object v9, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_22
    return-void

    :catchall_5
    move-exception v0

    :goto_15
    move-object v1, v0

    move-object v4, v9

    :goto_16
    move-object v6, v15

    goto/16 :goto_28

    :catch_a
    move-exception v0

    :goto_17
    move-object v1, v0

    move-object v4, v9

    :goto_18
    move-object v6, v15

    goto/16 :goto_25

    :catchall_6
    move-exception v0

    move-object v15, v1

    const/4 v9, 0x0

    goto :goto_15

    :catch_b
    move-exception v0

    move-object v15, v1

    const/4 v9, 0x0

    const/high16 v11, 0x80000

    const/16 v12, 0xc8

    const/4 v14, 0x0

    goto :goto_17

    :cond_23
    move-object v15, v1

    const/high16 v1, 0x80000

    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v5, 0x0

    goto :goto_1b

    :catchall_7
    move-exception v0

    move-object v15, v1

    const/4 v4, 0x0

    :goto_19
    move-object v1, v0

    goto :goto_16

    :catch_c
    move-exception v0

    move-object v15, v1

    const/high16 v1, 0x80000

    const/16 v3, 0xc8

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1a
    move-object v1, v0

    goto :goto_18

    :goto_1b
    if-lt v10, v3, :cond_2c

    const/16 v3, 0x12c

    if-ge v10, v3, :cond_2c

    .line 55
    :try_start_31
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2c

    .line 56
    const-string v2, "/auth/login"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_24

    const-string v2, "/auth/register"

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    :cond_24
    move-object/from16 v2, v19

    goto :goto_1c

    :cond_25
    move-object/from16 v17, v6

    goto :goto_1d

    :catchall_8
    move-exception v0

    goto :goto_19

    :catch_d
    move-exception v0

    goto :goto_1a

    .line 57
    :goto_1c
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v17, v6

    move-object/from16 v1, v32

    invoke-virtual {v11, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 58
    const-string v9, "[a-f0-9]{64}"

    invoke-virtual {v3, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2b

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    div-long v18, v18, v25

    cmp-long v9, v5, v18

    if-lez v9, :cond_2b

    const-string v9, "user"

    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_2b

    .line 59
    iget-boolean v9, v7, Lcom/lituty/megacraftpe/i;->g:Z
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_31} :catch_d
    .catchall {:try_start_31 .. :try_end_31} :catchall_8

    if-eqz v9, :cond_27

    .line 60
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v1, v15, :cond_26

    iput-object v4, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_26
    return-void

    .line 61
    :cond_27
    :try_start_32
    iget-object v9, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-eqz v1, :cond_2a

    .line 62
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    :goto_1d
    if-eqz v16, :cond_28

    .line 63
    iget-boolean v1, v7, Lcom/lituty/megacraftpe/i;->g:Z

    if-nez v1, :cond_28

    .line 64
    invoke-static {v13, v14}, Lcom/lituty/megacraftpe/i;->L(Ljava/io/File;[B)V

    .line 65
    const-string v1, "ETag"

    invoke-virtual {v15, v1}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 66
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x80

    if-gt v2, v3, :cond_29

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-static {v12, v1}, Lcom/lituty/megacraftpe/i;->L(Ljava/io/File;[B)V

    :cond_28
    :goto_1e
    const/16 v1, 0x191

    goto :goto_1f

    .line 67
    :cond_29
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    goto :goto_1e

    .line 68
    :cond_2a
    new-instance v1, Ljava/io/IOException;

    move-object/from16 v2, v22

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 69
    :cond_2b
    new-instance v1, Ljava/io/IOException;

    const-string v2, "response"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_2c
    move-object/from16 v17, v6

    goto :goto_1e

    :goto_1f
    if-ne v10, v1, :cond_2e

    move-object/from16 v2, v17

    move-object/from16 v1, v34

    .line 70
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, "/forum/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, "/news/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2d

    const-string v1, "/mods/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2f

    :cond_2d
    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->b:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_20

    :cond_2e
    move-object/from16 v2, v17

    .line 71
    :cond_2f
    :goto_20
    const-string v1, "/forum/"

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-direct {v7, v11}, Lcom/lituty/megacraftpe/i;->j(Lorg/json/JSONObject;)V

    :cond_30
    const/4 v1, 0x0

    .line 72
    invoke-direct {v7, v8, v10, v11, v1}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_32} :catch_d
    .catchall {:try_start_32 .. :try_end_32} :catchall_8

    .line 73
    invoke-virtual {v15}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v1, v15, :cond_37

    :goto_21
    iput-object v4, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    goto/16 :goto_27

    :catch_e
    move-exception v0

    move-object v15, v1

    :goto_22
    const/4 v4, 0x0

    goto/16 :goto_1a

    :catchall_9
    move-exception v0

    move-object v15, v1

    const/4 v4, 0x0

    move-object v1, v0

    if-eqz v11, :cond_31

    .line 74
    :try_start_33
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_33
    .catchall {:try_start_33 .. :try_end_33} :catchall_a

    goto :goto_23

    :catchall_a
    move-exception v0

    move-object v2, v0

    :try_start_34
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_31
    :goto_23
    throw v1

    :cond_32
    move-object v15, v1

    const/4 v4, 0x0

    .line 75
    new-instance v1, Ljava/io/IOException;

    const-string v2, "response"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_33
    move-object v15, v1

    const/4 v4, 0x0

    .line 76
    new-instance v1, Ljava/io/IOException;

    const-string v2, "server"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_34
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_34} :catch_d
    .catchall {:try_start_34 .. :try_end_34} :catchall_8

    :catch_f
    move-exception v0

    move-object v15, v1

    move-object/from16 v13, v31

    goto :goto_22

    :catch_10
    move-exception v0

    move-object v15, v1

    move-object/from16 v13, v23

    goto :goto_22

    :catchall_b
    move-exception v0

    const/4 v4, 0x0

    move-object v1, v0

    move-object v6, v4

    goto :goto_28

    :catch_11
    move-exception v0

    move-object/from16 v13, v23

    :goto_24
    const/4 v4, 0x0

    move-object v1, v0

    move-object v6, v4

    goto :goto_25

    :catch_12
    move-exception v0

    goto :goto_24

    :goto_25
    if-eqz v16, :cond_35

    .line 77
    :try_start_35
    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_35

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v13}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    sub-long/2addr v2, v9

    sget-object v5, Ljava/util/concurrent/TimeUnit;->DAYS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v9, 0x7

    invoke-virtual {v5, v9, v10}, Ljava/util/concurrent/TimeUnit;->toMillis(J)J

    move-result-wide v9
    :try_end_35
    .catchall {:try_start_35 .. :try_end_35} :catchall_c

    cmp-long v5, v2, v9

    if-gez v5, :cond_35

    const/high16 v2, 0x80000

    .line 78
    :try_start_36
    invoke-static {v13, v2}, Lcom/lituty/megacraftpe/i;->H(Ljava/io/File;I)[B

    move-result-object v2

    invoke-static {v2}, Lcom/lituty/megacraftpe/i;->u([B)Lorg/json/JSONObject;

    move-result-object v2

    const/16 v3, 0xc8

    const/4 v5, 0x1

    invoke-direct {v7, v8, v3, v2, v5}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_36} :catch_13
    .catchall {:try_start_36 .. :try_end_36} :catchall_c

    if-eqz v6, :cond_34

    .line 79
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v1, v6, :cond_34

    iput-object v4, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_34
    return-void

    :catchall_c
    move-exception v0

    goto/16 :goto_7

    .line 80
    :catch_13
    :cond_35
    :try_start_37
    instance-of v1, v1, Ljava/net/SocketTimeoutException;

    if-eqz v1, :cond_36

    const-string v1, "timeout"

    goto :goto_26

    :cond_36
    const-string v1, "unavailable"

    :goto_26
    invoke-static {v1}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v7, v8, v2, v1, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_37
    .catchall {:try_start_37 .. :try_end_37} :catchall_c

    if-eqz v6, :cond_37

    .line 81
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v1, v6, :cond_37

    goto/16 :goto_21

    :cond_37
    :goto_27
    return-void

    :goto_28
    if-eqz v6, :cond_38

    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v2, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    if-ne v2, v6, :cond_38

    iput-object v4, v7, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    :cond_38
    goto :goto_2a

    :goto_29
    throw v1

    :goto_2a
    goto :goto_29
.end method

.method private o()Ljava/util/TreeSet;
    .locals 7

    .line 1
    new-instance v0, Ljava/util/TreeSet;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p0, Lcom/lituty/megacraftpe/i;->c:Landroid/content/SharedPreferences;

    .line 7
    .line 8
    const-string v2, "favorites"

    .line 9
    .line 10
    const-string v3, ""

    .line 11
    .line 12
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    const-string v2, ","

    .line 17
    .line 18
    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v1

    .line 22
    array-length v2, v1

    .line 23
    const/4 v3, 0x0

    .line 24
    :goto_0
    if-ge v3, v2, :cond_1

    .line 25
    .line 26
    aget-object v4, v1, v3

    .line 27
    .line 28
    const-string v5, "[1-9][0-9]{0,9}"

    .line 29
    .line 30
    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    move-result v5

    .line 34
    if-eqz v5, :cond_0

    .line 35
    .line 36
    invoke-virtual {v0}, Ljava/util/TreeSet;->size()I

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    const/16 v6, 0x200

    .line 41
    .line 42
    if-ge v5, v6, :cond_0

    .line 43
    .line 44
    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    .line 45
    .line 46
    .line 47
    move-result-wide v4

    .line 48
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    .line 49
    .line 50
    .line 51
    move-result-object v4

    .line 52
    invoke-virtual {v0, v4}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 56
    .line 57
    goto :goto_0

    .line 58
    :cond_1
    return-object v0
.end method

.method private p(ILorg/json/JSONObject;)V
    .locals 16

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p2

    .line 4
    .line 5
    const-string v2, "sha256"

    .line 6
    .line 7
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v3

    .line 11
    const-string v4, "url"

    .line 12
    .line 13
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v4, "[a-f0-9]{64}"

    .line 18
    .line 19
    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 20
    .line 21
    .line 22
    move-result v4

    .line 23
    const-string v5, "image"

    .line 24
    .line 25
    if-eqz v4, :cond_e

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    const/16 v6, 0x800

    .line 32
    .line 33
    if-gt v4, v6, :cond_e

    .line 34
    .line 35
    new-instance v4, Ljava/io/File;

    .line 36
    .line 37
    iget-object v6, v1, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 38
    .line 39
    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    const-string v7, "community-media"

    .line 44
    .line 45
    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    .line 49
    .line 50
    .line 51
    move-result v6

    .line 52
    if-nez v6, :cond_1

    .line 53
    .line 54
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    if-eqz v6, :cond_0

    .line 59
    .line 60
    goto :goto_0

    .line 61
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 62
    .line 63
    const-string v2, "storage"

    .line 64
    .line 65
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 66
    .line 67
    .line 68
    throw v0

    .line 69
    :cond_1
    :goto_0
    new-instance v6, Ljava/io/File;

    .line 70
    .line 71
    new-instance v7, Ljava/lang/StringBuilder;

    .line 72
    .line 73
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 74
    .line 75
    .line 76
    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 77
    .line 78
    .line 79
    const-string v8, ".img"

    .line 80
    .line 81
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 82
    .line 83
    .line 84
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v7

    .line 88
    invoke-direct {v6, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 89
    .line 90
    .line 91
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    .line 92
    .line 93
    .line 94
    move-result v7

    .line 95
    const/high16 v8, 0x400000

    .line 96
    .line 97
    const/4 v9, 0x0

    .line 98
    if-eqz v7, :cond_2

    .line 99
    .line 100
    :try_start_0
    invoke-static {v6, v8}, Lcom/lituty/megacraftpe/i;->H(Ljava/io/File;I)[B

    .line 101
    .line 102
    .line 103
    move-result-object v7

    .line 104
    invoke-static {v7}, Lcom/lituty/megacraftpe/i;->K([B)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v7

    .line 108
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v7
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    goto :goto_1

    .line 113
    :catch_0
    nop

    .line 114
    :cond_2
    const/4 v7, 0x0

    .line 115
    :goto_1
    const/16 v10, 0xc8

    .line 116
    .line 117
    if-nez v7, :cond_9

    .line 118
    .line 119
    new-instance v7, Ljava/net/URL;

    .line 120
    .line 121
    new-instance v11, Ljava/net/URL;

    .line 122
    .line 123
    const-string v12, "https://latecraft.ru/megacraft/api/v1/"

    .line 124
    .line 125
    invoke-direct {v11, v12}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 126
    .line 127
    .line 128
    invoke-direct {v7, v11, v0}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    invoke-direct {v1, v7}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 132
    .line 133
    .line 134
    move-result-object v7

    .line 135
    const/4 v11, 0x0

    .line 136
    :try_start_1
    iput-object v7, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 137
    .line 138
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 139
    .line 140
    .line 141
    move-result v0

    .line 142
    if-ne v0, v10, :cond_8

    .line 143
    .line 144
    invoke-virtual {v7}, Ljava/net/URLConnection;->getContentType()Ljava/lang/String;

    .line 145
    .line 146
    .line 147
    move-result-object v0

    .line 148
    if-eqz v0, :cond_7

    .line 149
    .line 150
    const-string v12, "image/jpeg"

    .line 151
    .line 152
    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 153
    .line 154
    .line 155
    move-result v12

    .line 156
    if-nez v12, :cond_3

    .line 157
    .line 158
    const-string v12, "image/png"

    .line 159
    .line 160
    invoke-virtual {v0, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 161
    .line 162
    .line 163
    move-result v0

    .line 164
    if-eqz v0, :cond_7

    .line 165
    .line 166
    goto :goto_2

    .line 167
    :catchall_0
    move-exception v0

    .line 168
    goto :goto_4

    .line 169
    :cond_3
    :goto_2
    invoke-virtual {v7}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 170
    .line 171
    .line 172
    move-result-object v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 173
    :try_start_2
    invoke-static {v5, v8}, Lcom/lituty/megacraftpe/i;->G(Ljava/io/InputStream;I)[B

    .line 174
    .line 175
    .line 176
    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 177
    if-eqz v5, :cond_4

    .line 178
    .line 179
    :try_start_3
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V

    .line 180
    .line 181
    .line 182
    :cond_4
    invoke-static {v0}, Lcom/lituty/megacraftpe/i;->K([B)Ljava/lang/String;

    .line 183
    .line 184
    .line 185
    move-result-object v5

    .line 186
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 187
    .line 188
    .line 189
    move-result v5

    .line 190
    if-eqz v5, :cond_5

    .line 191
    .line 192
    iget-boolean v5, v1, Lcom/lituty/megacraftpe/i;->g:Z

    .line 193
    .line 194
    if-nez v5, :cond_5

    .line 195
    .line 196
    invoke-static {v6, v0}, Lcom/lituty/megacraftpe/i;->L(Ljava/io/File;[B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 197
    .line 198
    .line 199
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 200
    .line 201
    .line 202
    iput-object v11, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 203
    .line 204
    goto :goto_5

    .line 205
    :cond_5
    :try_start_4
    new-instance v0, Ljava/io/IOException;

    .line 206
    .line 207
    const-string v2, "checksum"

    .line 208
    .line 209
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 210
    .line 211
    .line 212
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 213
    :catchall_1
    move-exception v0

    .line 214
    move-object v2, v0

    .line 215
    if-eqz v5, :cond_6

    .line 216
    .line 217
    :try_start_5
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 218
    .line 219
    .line 220
    goto :goto_3

    .line 221
    :catchall_2
    move-exception v0

    .line 222
    move-object v3, v0

    .line 223
    :try_start_6
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 224
    .line 225
    .line 226
    :cond_6
    :goto_3
    throw v2

    .line 227
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 228
    .line 229
    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    throw v0

    .line 233
    :cond_8
    new-instance v0, Ljava/io/IOException;

    .line 234
    .line 235
    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 236
    .line 237
    .line 238
    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 239
    :goto_4
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 240
    .line 241
    .line 242
    iput-object v11, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 243
    .line 244
    throw v0

    .line 245
    :cond_9
    :goto_5
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    .line 246
    .line 247
    .line 248
    move-result-wide v7

    .line 249
    invoke-virtual {v6, v7, v8}, Ljava/io/File;->setLastModified(J)Z

    .line 250
    .line 251
    .line 252
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 253
    .line 254
    .line 255
    move-result-object v0

    .line 256
    if-eqz v0, :cond_d

    .line 257
    .line 258
    new-instance v4, Lcom/lituty/megacraftpe/f;

    .line 259
    .line 260
    invoke-direct {v4}, Lcom/lituty/megacraftpe/f;-><init>()V

    .line 261
    .line 262
    .line 263
    invoke-static {v0, v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 264
    .line 265
    .line 266
    array-length v4, v0

    .line 267
    const-wide/16 v7, 0x0

    .line 268
    .line 269
    const/4 v5, 0x0

    .line 270
    :goto_6
    const-string v11, "[a-f0-9]{64}\\.img"

    .line 271
    .line 272
    if-ge v5, v4, :cond_b

    .line 273
    .line 274
    aget-object v12, v0, v5

    .line 275
    .line 276
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 277
    .line 278
    .line 279
    move-result-object v13

    .line 280
    invoke-virtual {v13, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 281
    .line 282
    .line 283
    move-result v11

    .line 284
    if-eqz v11, :cond_a

    .line 285
    .line 286
    invoke-virtual {v12}, Ljava/io/File;->length()J

    .line 287
    .line 288
    .line 289
    move-result-wide v11

    .line 290
    add-long/2addr v7, v11

    .line 291
    :cond_a
    add-int/lit8 v5, v5, 0x1

    .line 292
    .line 293
    goto :goto_6

    .line 294
    :cond_b
    array-length v4, v0

    .line 295
    const/4 v5, 0x0

    .line 296
    :goto_7
    if-ge v5, v4, :cond_d

    .line 297
    .line 298
    aget-object v12, v0, v5

    .line 299
    .line 300
    const-wide/32 v13, 0x1000000

    .line 301
    .line 302
    .line 303
    cmp-long v15, v7, v13

    .line 304
    .line 305
    if-lez v15, :cond_c

    .line 306
    .line 307
    invoke-virtual {v12, v6}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 308
    .line 309
    .line 310
    move-result v13

    .line 311
    if-nez v13, :cond_c

    .line 312
    .line 313
    invoke-virtual {v12}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 314
    .line 315
    .line 316
    move-result-object v13

    .line 317
    invoke-virtual {v13, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 318
    .line 319
    .line 320
    move-result v13

    .line 321
    if-eqz v13, :cond_c

    .line 322
    .line 323
    invoke-virtual {v12}, Ljava/io/File;->length()J

    .line 324
    .line 325
    .line 326
    move-result-wide v13

    .line 327
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 328
    .line 329
    .line 330
    move-result v12

    .line 331
    if-eqz v12, :cond_c

    .line 332
    .line 333
    sub-long/2addr v7, v13

    .line 334
    :cond_c
    add-int/lit8 v5, v5, 0x1

    .line 335
    .line 336
    goto :goto_7

    .line 337
    :cond_d
    new-instance v0, Lorg/json/JSONObject;

    .line 338
    .line 339
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 340
    .line 341
    .line 342
    const-string v4, "schema"

    .line 343
    .line 344
    const/4 v5, 0x1

    .line 345
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 346
    .line 347
    .line 348
    move-result-object v0

    .line 349
    const-string v4, "ok"

    .line 350
    .line 351
    invoke-virtual {v0, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 352
    .line 353
    .line 354
    move-result-object v0

    .line 355
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 356
    .line 357
    .line 358
    move-result-object v0

    .line 359
    move/from16 v2, p1

    .line 360
    .line 361
    invoke-direct {v1, v2, v10, v0, v9}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    .line 362
    .line 363
    .line 364
    return-void

    .line 365
    :cond_e
    new-instance v0, Ljava/io/IOException;

    .line 366
    .line 367
    invoke-direct {v0, v5}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 368
    .line 369
    .line 370
    goto :goto_9

    .line 371
    :goto_8
    throw v0

    .line 372
    :goto_9
    goto :goto_8
.end method

.method private r(ILorg/json/JSONObject;)V
    .locals 27

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p2

    .line 4
    .line 5
    const-string v4, "schema"

    .line 6
    .line 7
    const-string v5, "id"

    .line 8
    .line 9
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v6

    .line 13
    const-string v7, "sha256"

    .line 14
    .line 15
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v8

    .line 19
    const-string v9, "version"

    .line 20
    .line 21
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v10

    .line 25
    const-string v11, "size_bytes"

    .line 26
    .line 27
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 28
    .line 29
    .line 30
    move-result-wide v11

    .line 31
    const-string v13, "[a-zA-Z0-9_-]{1,64}"

    .line 32
    .line 33
    invoke-virtual {v6, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v13

    .line 37
    const-string v14, "package"

    .line 38
    .line 39
    if-eqz v13, :cond_a

    .line 40
    .line 41
    const-string v13, "[a-f0-9]{64}"

    .line 42
    .line 43
    invoke-virtual {v8, v13}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 44
    .line 45
    .line 46
    move-result v13

    .line 47
    if-eqz v13, :cond_a

    .line 48
    .line 49
    const-string v13, "kind"

    .line 50
    .line 51
    invoke-virtual {v0, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 52
    .line 53
    .line 54
    move-result-object v13

    .line 55
    const-string v15, "resource_pack"

    .line 56
    .line 57
    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v13

    .line 61
    if-eqz v13, :cond_a

    .line 62
    .line 63
    const-wide/16 v15, 0x0

    .line 64
    .line 65
    cmp-long v13, v11, v15

    .line 66
    .line 67
    if-lez v13, :cond_a

    .line 68
    .line 69
    const-wide/32 v17, 0x2000000

    .line 70
    .line 71
    .line 72
    cmp-long v13, v11, v17

    .line 73
    .line 74
    if-gtz v13, :cond_a

    .line 75
    .line 76
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 77
    .line 78
    .line 79
    move-result v13

    .line 80
    const/16 v15, 0x40

    .line 81
    .line 82
    if-gt v13, v15, :cond_a

    .line 83
    .line 84
    new-instance v13, Ljava/io/File;

    .line 85
    .line 86
    iget-object v15, v1, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 87
    .line 88
    invoke-virtual {v15}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 89
    .line 90
    .line 91
    move-result-object v15

    .line 92
    const-string v3, "community-packs"

    .line 93
    .line 94
    invoke-direct {v13, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 95
    .line 96
    .line 97
    invoke-virtual {v13}, Ljava/io/File;->isDirectory()Z

    .line 98
    .line 99
    .line 100
    move-result v3

    .line 101
    const-string v15, "storage"

    .line 102
    .line 103
    if-nez v3, :cond_1

    .line 104
    .line 105
    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    .line 106
    .line 107
    .line 108
    move-result v3

    .line 109
    if-eqz v3, :cond_0

    .line 110
    .line 111
    goto :goto_0

    .line 112
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 113
    .line 114
    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 115
    .line 116
    .line 117
    throw v0

    .line 118
    :cond_1
    :goto_0
    new-instance v3, Ljava/io/File;

    .line 119
    .line 120
    new-instance v2, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 126
    .line 127
    .line 128
    move-object/from16 v21, v14

    .line 129
    .line 130
    const-string v14, ".zip"

    .line 131
    .line 132
    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    invoke-direct {v3, v13, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    new-instance v2, Ljava/io/File;

    .line 143
    .line 144
    new-instance v14, Ljava/lang/StringBuilder;

    .line 145
    .line 146
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 147
    .line 148
    .line 149
    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 150
    .line 151
    .line 152
    move-object/from16 v22, v15

    .line 153
    .line 154
    const-string v15, ".tmp"

    .line 155
    .line 156
    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v14

    .line 163
    invoke-direct {v2, v13, v14}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    new-instance v13, Ljava/net/URL;

    .line 167
    .line 168
    new-instance v14, Ljava/net/URL;

    .line 169
    .line 170
    const-string v15, "https://latecraft.ru/megacraft/api/v1/"

    .line 171
    .line 172
    invoke-direct {v14, v15}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 173
    .line 174
    .line 175
    const-string v15, "url"

    .line 176
    .line 177
    invoke-virtual {v0, v15}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 178
    .line 179
    .line 180
    move-result-object v0

    .line 181
    invoke-direct {v13, v14, v0}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    .line 182
    .line 183
    .line 184
    invoke-direct {v1, v13}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 185
    .line 186
    .line 187
    move-result-object v13

    .line 188
    :try_start_0
    iput-object v13, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 189
    .line 190
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 191
    .line 192
    .line 193
    move-result v0

    .line 194
    const/16 v15, 0xc8

    .line 195
    .line 196
    if-ne v0, v15, :cond_9

    .line 197
    .line 198
    const-string v0, "SHA-256"

    .line 199
    .line 200
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 201
    .line 202
    .line 203
    move-result-object v0

    .line 204
    invoke-virtual {v13}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 205
    .line 206
    .line 207
    move-result-object v14
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 208
    :try_start_1
    new-instance v15, Ljava/io/FileOutputStream;

    .line 209
    .line 210
    invoke-direct {v15, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    .line 211
    .line 212
    .line 213
    move-object/from16 v23, v13

    .line 214
    .line 215
    const/16 v13, 0x4000

    .line 216
    .line 217
    :try_start_2
    new-array v13, v13, [B

    .line 218
    .line 219
    move-object/from16 v24, v9

    .line 220
    .line 221
    const-wide/16 v19, 0x0

    .line 222
    .line 223
    :goto_1
    invoke-virtual {v14, v13}, Ljava/io/InputStream;->read([B)I

    .line 224
    .line 225
    .line 226
    move-result v9

    .line 227
    move-object/from16 v25, v10

    .line 228
    .line 229
    const/4 v10, -0x1

    .line 230
    if-eq v9, v10, :cond_3

    .line 231
    .line 232
    move-object v10, v5

    .line 233
    move-object/from16 v26, v6

    .line 234
    .line 235
    int-to-long v5, v9

    .line 236
    add-long v19, v19, v5

    .line 237
    .line 238
    iget-boolean v5, v1, Lcom/lituty/megacraftpe/i;->g:Z

    .line 239
    .line 240
    if-nez v5, :cond_2

    .line 241
    .line 242
    cmp-long v5, v19, v11

    .line 243
    .line 244
    if-gtz v5, :cond_2

    .line 245
    .line 246
    cmp-long v5, v19, v17

    .line 247
    .line 248
    if-gtz v5, :cond_2

    .line 249
    .line 250
    const/4 v5, 0x0

    .line 251
    invoke-virtual {v0, v13, v5, v9}, Ljava/security/MessageDigest;->update([BII)V

    .line 252
    .line 253
    .line 254
    invoke-virtual {v15, v13, v5, v9}, Ljava/io/FileOutputStream;->write([BII)V

    .line 255
    .line 256
    .line 257
    move-object v5, v10

    .line 258
    move-object/from16 v10, v25

    .line 259
    .line 260
    move-object/from16 v6, v26

    .line 261
    .line 262
    goto :goto_1

    .line 263
    :catchall_0
    move-exception v0

    .line 264
    move-object v3, v0

    .line 265
    goto/16 :goto_6

    .line 266
    .line 267
    :cond_2
    new-instance v0, Ljava/io/IOException;

    .line 268
    .line 269
    const-string v3, "limit"

    .line 270
    .line 271
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 272
    .line 273
    .line 274
    throw v0

    .line 275
    :cond_3
    move-object v10, v5

    .line 276
    move-object/from16 v26, v6

    .line 277
    .line 278
    invoke-virtual {v15}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 279
    .line 280
    .line 281
    move-result-object v5

    .line 282
    invoke-virtual {v5}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 283
    .line 284
    .line 285
    :try_start_3
    invoke-virtual {v15}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    .line 286
    .line 287
    .line 288
    :try_start_4
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 289
    .line 290
    .line 291
    new-instance v5, Ljava/lang/StringBuilder;

    .line 292
    .line 293
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 294
    .line 295
    .line 296
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    .line 297
    .line 298
    .line 299
    move-result-object v0

    .line 300
    array-length v6, v0

    .line 301
    const/4 v9, 0x0

    .line 302
    :goto_2
    if-ge v9, v6, :cond_4

    .line 303
    .line 304
    aget-byte v13, v0, v9

    .line 305
    .line 306
    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 307
    .line 308
    const-string v15, "%02x"

    .line 309
    .line 310
    and-int/lit16 v13, v13, 0xff

    .line 311
    .line 312
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 313
    .line 314
    .line 315
    move-result-object v13

    .line 316
    move-object/from16 v17, v0

    .line 317
    .line 318
    move/from16 v18, v6

    .line 319
    .line 320
    const/4 v0, 0x1

    .line 321
    new-array v6, v0, [Ljava/lang/Object;

    .line 322
    .line 323
    const/16 v16, 0x0

    .line 324
    .line 325
    aput-object v13, v6, v16

    .line 326
    .line 327
    invoke-static {v14, v15, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 328
    .line 329
    .line 330
    move-result-object v6

    .line 331
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 332
    .line 333
    .line 334
    add-int/2addr v9, v0

    .line 335
    move-object/from16 v0, v17

    .line 336
    .line 337
    move/from16 v6, v18

    .line 338
    .line 339
    goto :goto_2

    .line 340
    :catchall_1
    move-exception v0

    .line 341
    goto/16 :goto_a

    .line 342
    .line 343
    :cond_4
    cmp-long v0, v19, v11

    .line 344
    .line 345
    if-nez v0, :cond_7

    .line 346
    .line 347
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object v0

    .line 351
    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 352
    .line 353
    .line 354
    move-result v0

    .line 355
    if-eqz v0, :cond_7

    .line 356
    .line 357
    new-instance v5, Ljava/util/zip/ZipFile;

    .line 358
    .line 359
    invoke-direct {v5, v2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 360
    .line 361
    .line 362
    :try_start_5
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 363
    .line 364
    .line 365
    move-result-object v0

    .line 366
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 367
    .line 368
    .line 369
    move-result v0

    .line 370
    if-eqz v0, :cond_6

    .line 371
    .line 372
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->size()I

    .line 373
    .line 374
    .line 375
    move-result v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 376
    const/16 v6, 0x1000

    .line 377
    .line 378
    if-gt v0, v6, :cond_6

    .line 379
    .line 380
    :try_start_6
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V

    .line 381
    .line 382
    .line 383
    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 384
    .line 385
    .line 386
    move-result v0

    .line 387
    if-eqz v0, :cond_5

    .line 388
    .line 389
    new-instance v0, Lorg/json/JSONObject;

    .line 390
    .line 391
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 392
    .line 393
    .line 394
    const/4 v3, 0x1

    .line 395
    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 396
    .line 397
    .line 398
    move-result-object v0

    .line 399
    move-object/from16 v3, v26

    .line 400
    .line 401
    invoke-virtual {v0, v10, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 402
    .line 403
    .line 404
    move-result-object v0

    .line 405
    invoke-virtual {v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 406
    .line 407
    .line 408
    move-result-object v0

    .line 409
    move-object/from16 v3, v24

    .line 410
    .line 411
    move-object/from16 v5, v25

    .line 412
    .line 413
    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 414
    .line 415
    .line 416
    move-result-object v0

    .line 417
    new-instance v3, Lorg/json/JSONObject;

    .line 418
    .line 419
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 420
    .line 421
    .line 422
    const/4 v5, 0x1

    .line 423
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 424
    .line 425
    .line 426
    move-result-object v3

    .line 427
    const-string v4, "ok"

    .line 428
    .line 429
    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 430
    .line 431
    .line 432
    move-result-object v3

    .line 433
    const-string v4, "manifest"

    .line 434
    .line 435
    invoke-virtual {v3, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 436
    .line 437
    .line 438
    move-result-object v0

    .line 439
    move/from16 v3, p1

    .line 440
    .line 441
    const/16 v4, 0xc8

    .line 442
    .line 443
    const/4 v5, 0x0

    .line 444
    invoke-direct {v1, v3, v4, v0, v5}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 445
    .line 446
    .line 447
    invoke-virtual/range {v23 .. v23}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 448
    .line 449
    .line 450
    const/4 v3, 0x0

    .line 451
    iput-object v3, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 452
    .line 453
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 454
    .line 455
    .line 456
    return-void

    .line 457
    :cond_5
    :try_start_7
    new-instance v0, Ljava/io/IOException;

    .line 458
    .line 459
    move-object/from16 v3, v22

    .line 460
    .line 461
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 462
    .line 463
    .line 464
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 465
    :catchall_2
    move-exception v0

    .line 466
    move-object v3, v0

    .line 467
    goto :goto_3

    .line 468
    :cond_6
    :try_start_8
    new-instance v0, Ljava/io/IOException;

    .line 469
    .line 470
    move-object/from16 v3, v21

    .line 471
    .line 472
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 473
    .line 474
    .line 475
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 476
    :goto_3
    :try_start_9
    invoke-virtual {v5}, Ljava/util/zip/ZipFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    .line 477
    .line 478
    .line 479
    goto :goto_4

    .line 480
    :catchall_3
    move-exception v0

    .line 481
    move-object v4, v0

    .line 482
    :try_start_a
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 483
    .line 484
    .line 485
    :goto_4
    throw v3

    .line 486
    :cond_7
    new-instance v0, Ljava/io/IOException;

    .line 487
    .line 488
    const-string v3, "checksum"

    .line 489
    .line 490
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 491
    .line 492
    .line 493
    throw v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 494
    :catchall_4
    move-exception v0

    .line 495
    :goto_5
    move-object v3, v0

    .line 496
    goto :goto_8

    .line 497
    :goto_6
    :try_start_b
    invoke-virtual {v15}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 498
    .line 499
    .line 500
    goto :goto_7

    .line 501
    :catchall_5
    move-exception v0

    .line 502
    move-object v4, v0

    .line 503
    :try_start_c
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 504
    .line 505
    .line 506
    :goto_7
    throw v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    .line 507
    :catchall_6
    move-exception v0

    .line 508
    move-object/from16 v23, v13

    .line 509
    .line 510
    goto :goto_5

    .line 511
    :goto_8
    if-eqz v14, :cond_8

    .line 512
    .line 513
    :try_start_d
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 514
    .line 515
    .line 516
    goto :goto_9

    .line 517
    :catchall_7
    move-exception v0

    .line 518
    move-object v4, v0

    .line 519
    :try_start_e
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 520
    .line 521
    .line 522
    :cond_8
    :goto_9
    throw v3

    .line 523
    :catchall_8
    move-exception v0

    .line 524
    move-object/from16 v23, v13

    .line 525
    .line 526
    goto :goto_a

    .line 527
    :cond_9
    move-object/from16 v23, v13

    .line 528
    .line 529
    new-instance v0, Ljava/io/IOException;

    .line 530
    .line 531
    const-string v3, "download"

    .line 532
    .line 533
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 534
    .line 535
    .line 536
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    .line 537
    :goto_a
    invoke-virtual/range {v23 .. v23}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 538
    .line 539
    .line 540
    const/4 v3, 0x0

    .line 541
    iput-object v3, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 542
    .line 543
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 544
    .line 545
    .line 546
    throw v0

    .line 547
    :cond_a
    move-object v3, v14

    .line 548
    new-instance v0, Ljava/io/IOException;

    .line 549
    .line 550
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 551
    .line 552
    .line 553
    goto :goto_c

    .line 554
    :goto_b
    throw v0

    .line 555
    :goto_c
    goto :goto_b
.end method

.method private s(ILorg/json/JSONObject;)V
    .locals 20

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v0, p2

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    const-string v4, "sha256"

    .line 7
    .line 8
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 9
    .line 10
    .line 11
    move-result-object v5

    .line 12
    const-string v6, "id"

    .line 13
    .line 14
    invoke-virtual {v0, v6, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v0

    .line 18
    const-string v5, "[a-f0-9]{64}"

    .line 19
    .line 20
    invoke-virtual {v0, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v6

    .line 24
    const-string v7, "mod"

    .line 25
    .line 26
    if-eqz v6, :cond_a

    .line 27
    .line 28
    invoke-direct {v1, v0, v2}, Lcom/lituty/megacraftpe/i;->I(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v4

    .line 36
    const-string v6, "size_bytes"

    .line 37
    .line 38
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 39
    .line 40
    .line 41
    move-result-wide v8

    .line 42
    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 43
    .line 44
    .line 45
    move-result v5

    .line 46
    if-eqz v5, :cond_9

    .line 47
    .line 48
    const-wide/16 v5, 0x16

    .line 49
    .line 50
    cmp-long v10, v8, v5

    .line 51
    .line 52
    if-ltz v10, :cond_9

    .line 53
    .line 54
    const-wide/32 v5, 0x4000000

    .line 55
    .line 56
    .line 57
    cmp-long v10, v8, v5

    .line 58
    .line 59
    if-gtz v10, :cond_9

    .line 60
    .line 61
    const-string v5, "url"

    .line 62
    .line 63
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v5

    .line 67
    new-instance v6, Ljava/lang/StringBuilder;

    .line 68
    .line 69
    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 70
    .line 71
    .line 72
    const-string v10, "/megacraft/api/v1/modfiles/"

    .line 73
    .line 74
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 75
    .line 76
    .line 77
    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 78
    .line 79
    .line 80
    const-string v10, ".zip"

    .line 81
    .line 82
    invoke-virtual {v6, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 83
    .line 84
    .line 85
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 86
    .line 87
    .line 88
    move-result-object v6

    .line 89
    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    if-eqz v5, :cond_8

    .line 94
    .line 95
    iget-object v5, v1, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 96
    .line 97
    invoke-virtual {v5}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    .line 98
    .line 99
    .line 100
    move-result-object v5

    .line 101
    const-string v6, "community-mod-"

    .line 102
    .line 103
    invoke-static {v6, v10, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    .line 104
    .line 105
    .line 106
    move-result-object v5

    .line 107
    new-instance v6, Ljava/net/URL;

    .line 108
    .line 109
    new-instance v11, Ljava/lang/StringBuilder;

    .line 110
    .line 111
    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 112
    .line 113
    .line 114
    const-string v12, "https://latecraft.ru/megacraft/api/v1/modfiles/"

    .line 115
    .line 116
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 117
    .line 118
    .line 119
    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 120
    .line 121
    .line 122
    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 123
    .line 124
    .line 125
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v10

    .line 129
    invoke-direct {v6, v10}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 130
    .line 131
    .line 132
    invoke-direct {v1, v6}, Lcom/lituty/megacraftpe/i;->i(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 133
    .line 134
    .line 135
    move-result-object v6

    .line 136
    iput-object v6, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 137
    .line 138
    const v10, 0x1d4c0

    .line 139
    .line 140
    .line 141
    :try_start_0
    invoke-virtual {v6, v10}, Ljava/net/URLConnection;->setReadTimeout(I)V

    .line 142
    .line 143
    .line 144
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    .line 145
    .line 146
    .line 147
    move-result v10

    .line 148
    const/16 v12, 0xc8

    .line 149
    .line 150
    if-ne v10, v12, :cond_6

    .line 151
    .line 152
    const-string v10, "SHA-256"

    .line 153
    .line 154
    invoke-static {v10}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 155
    .line 156
    .line 157
    move-result-object v10

    .line 158
    invoke-virtual {v6}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    .line 159
    .line 160
    .line 161
    move-result-object v13
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 162
    :try_start_1
    new-instance v14, Ljava/io/FileOutputStream;

    .line 163
    .line 164
    invoke-direct {v14, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 165
    .line 166
    .line 167
    const v15, 0x8000

    .line 168
    .line 169
    .line 170
    :try_start_2
    new-array v15, v15, [B

    .line 171
    .line 172
    const-wide/16 v16, 0x0

    .line 173
    .line 174
    :goto_0
    invoke-virtual {v13, v15}, Ljava/io/InputStream;->read([B)I

    .line 175
    .line 176
    .line 177
    move-result v11

    .line 178
    const/4 v12, -0x1

    .line 179
    move-object/from16 v18, v4

    .line 180
    .line 181
    if-eq v11, v12, :cond_1

    .line 182
    .line 183
    int-to-long v3, v11

    .line 184
    add-long v16, v16, v3

    .line 185
    .line 186
    iget-boolean v3, v1, Lcom/lituty/megacraftpe/i;->g:Z

    .line 187
    .line 188
    if-nez v3, :cond_0

    .line 189
    .line 190
    cmp-long v3, v16, v8

    .line 191
    .line 192
    if-gtz v3, :cond_0

    .line 193
    .line 194
    invoke-virtual {v10, v15, v2, v11}, Ljava/security/MessageDigest;->update([BII)V

    .line 195
    .line 196
    .line 197
    invoke-virtual {v14, v15, v2, v11}, Ljava/io/FileOutputStream;->write([BII)V

    .line 198
    .line 199
    .line 200
    move-object/from16 v4, v18

    .line 201
    .line 202
    const/16 v12, 0xc8

    .line 203
    .line 204
    goto :goto_0

    .line 205
    :catchall_0
    move-exception v0

    .line 206
    move-object v2, v0

    .line 207
    goto/16 :goto_2

    .line 208
    .line 209
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 210
    .line 211
    const-string v2, "limit"

    .line 212
    .line 213
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    throw v0

    .line 217
    :cond_1
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 218
    .line 219
    .line 220
    move-result-object v3

    .line 221
    invoke-virtual {v3}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 222
    .line 223
    .line 224
    :try_start_3
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 225
    .line 226
    .line 227
    :try_start_4
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    .line 228
    .line 229
    .line 230
    new-instance v3, Ljava/lang/StringBuilder;

    .line 231
    .line 232
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 233
    .line 234
    .line 235
    invoke-virtual {v10}, Ljava/security/MessageDigest;->digest()[B

    .line 236
    .line 237
    .line 238
    move-result-object v4

    .line 239
    array-length v10, v4

    .line 240
    const/4 v11, 0x0

    .line 241
    :goto_1
    if-ge v11, v10, :cond_2

    .line 242
    .line 243
    aget-byte v13, v4, v11

    .line 244
    .line 245
    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 246
    .line 247
    const-string v15, "%02x"

    .line 248
    .line 249
    and-int/lit16 v13, v13, 0xff

    .line 250
    .line 251
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 252
    .line 253
    .line 254
    move-result-object v13

    .line 255
    move-object/from16 v19, v4

    .line 256
    .line 257
    const/4 v12, 0x1

    .line 258
    new-array v4, v12, [Ljava/lang/Object;

    .line 259
    .line 260
    aput-object v13, v4, v2

    .line 261
    .line 262
    invoke-static {v14, v15, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 263
    .line 264
    .line 265
    move-result-object v4

    .line 266
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    .line 268
    .line 269
    add-int/2addr v11, v12

    .line 270
    move-object/from16 v4, v19

    .line 271
    .line 272
    goto :goto_1

    .line 273
    :catchall_1
    move-exception v0

    .line 274
    goto/16 :goto_6

    .line 275
    .line 276
    :cond_2
    cmp-long v4, v16, v8

    .line 277
    .line 278
    if-nez v4, :cond_4

    .line 279
    .line 280
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 281
    .line 282
    .line 283
    move-result-object v3

    .line 284
    move-object/from16 v4, v18

    .line 285
    .line 286
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 287
    .line 288
    .line 289
    move-result v3

    .line 290
    if-eqz v3, :cond_4

    .line 291
    .line 292
    iget-object v3, v1, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 293
    .line 294
    new-instance v8, Lcom/lituty/megacraftpe/g;

    .line 295
    .line 296
    invoke-direct {v8, v1, v5, v0, v4}, Lcom/lituty/megacraftpe/g;-><init>(Lcom/lituty/megacraftpe/i;Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 297
    .line 298
    .line 299
    invoke-virtual {v3, v8}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 300
    .line 301
    .line 302
    move-result-object v0

    .line 303
    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    .line 304
    .line 305
    .line 306
    move-result-object v0

    .line 307
    check-cast v0, Lorg/json/JSONObject;

    .line 308
    .line 309
    new-instance v3, Lorg/json/JSONObject;

    .line 310
    .line 311
    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 312
    .line 313
    .line 314
    const-string v4, "schema"

    .line 315
    .line 316
    const/4 v8, 0x1

    .line 317
    invoke-virtual {v3, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 318
    .line 319
    .line 320
    move-result-object v3

    .line 321
    const-string v4, "ok"

    .line 322
    .line 323
    invoke-virtual {v3, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 324
    .line 325
    .line 326
    move-result-object v3

    .line 327
    invoke-virtual {v3, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 328
    .line 329
    .line 330
    move-result-object v0

    .line 331
    move/from16 v3, p1

    .line 332
    .line 333
    const/16 v4, 0xc8

    .line 334
    .line 335
    invoke-direct {v1, v3, v4, v0, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 336
    .line 337
    .line 338
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 339
    .line 340
    .line 341
    iget-object v0, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 342
    .line 343
    if-ne v0, v6, :cond_3

    .line 344
    .line 345
    const/4 v2, 0x0

    .line 346
    iput-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 347
    .line 348
    :cond_3
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 349
    .line 350
    .line 351
    return-void

    .line 352
    :cond_4
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    .line 353
    .line 354
    const-string v2, "checksum"

    .line 355
    .line 356
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 357
    .line 358
    .line 359
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 360
    :catchall_2
    move-exception v0

    .line 361
    move-object v2, v0

    .line 362
    goto :goto_4

    .line 363
    :goto_2
    :try_start_6
    invoke-virtual {v14}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 364
    .line 365
    .line 366
    goto :goto_3

    .line 367
    :catchall_3
    move-exception v0

    .line 368
    move-object v3, v0

    .line 369
    :try_start_7
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 370
    .line 371
    .line 372
    :goto_3
    throw v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 373
    :goto_4
    if-eqz v13, :cond_5

    .line 374
    .line 375
    :try_start_8
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 376
    .line 377
    .line 378
    goto :goto_5

    .line 379
    :catchall_4
    move-exception v0

    .line 380
    move-object v3, v0

    .line 381
    :try_start_9
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 382
    .line 383
    .line 384
    :cond_5
    :goto_5
    throw v2

    .line 385
    :cond_6
    new-instance v0, Ljava/io/IOException;

    .line 386
    .line 387
    const-string v2, "download"

    .line 388
    .line 389
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 390
    .line 391
    .line 392
    throw v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 393
    :goto_6
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 394
    .line 395
    .line 396
    iget-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 397
    .line 398
    if-ne v2, v6, :cond_7

    .line 399
    .line 400
    const/4 v2, 0x0

    .line 401
    iput-object v2, v1, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 402
    .line 403
    :cond_7
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 404
    .line 405
    .line 406
    throw v0

    .line 407
    :cond_8
    new-instance v0, Ljava/io/IOException;

    .line 408
    .line 409
    const-string v2, "origin"

    .line 410
    .line 411
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 412
    .line 413
    .line 414
    throw v0

    .line 415
    :cond_9
    new-instance v0, Ljava/io/IOException;

    .line 416
    .line 417
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 418
    .line 419
    .line 420
    throw v0

    .line 421
    :cond_a
    new-instance v0, Ljava/io/IOException;

    .line 422
    .line 423
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 424
    .line 425
    .line 426
    goto :goto_8

    .line 427
    :goto_7
    throw v0

    .line 428
    :goto_8
    goto :goto_7
.end method

.method private static t(Ljava/util/Set;)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 7
    .line 8
    .line 9
    move-result-object p0

    .line 10
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-eqz v1, :cond_1

    .line 15
    .line 16
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 17
    .line 18
    .line 19
    move-result-object v1

    .line 20
    check-cast v1, Ljava/lang/Long;

    .line 21
    .line 22
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    .line 23
    .line 24
    .line 25
    move-result-wide v1

    .line 26
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 27
    .line 28
    .line 29
    move-result v3

    .line 30
    if-lez v3, :cond_0

    .line 31
    .line 32
    const/16 v3, 0x2c

    .line 33
    .line 34
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    :cond_0
    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    goto :goto_0

    .line 41
    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p0

    .line 45
    return-object p0
.end method

.method private static u([B)Lorg/json/JSONObject;
    .locals 3

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    new-instance v1, Ljava/lang/String;

    .line 4
    .line 5
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 6
    .line 7
    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string p0, "schema"

    .line 14
    .line 15
    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v2, 0x1

    .line 20
    if-ne v1, v2, :cond_0

    .line 21
    .line 22
    return-object v0

    .line 23
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 24
    .line 25
    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 26
    .line 27
    .line 28
    throw v0
.end method

.method private static synthetic v(Ljava/io/File;Ljava/io/File;)I
    .locals 2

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
    move-result-wide p0

    .line 9
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    .line 10
    .line 11
    .line 12
    move-result p0

    .line 13
    return p0
.end method

.method private synthetic w(Lcom/lituty/megacraftpe/h;Ljava/lang/String;I)V
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-interface {p1}, Lcom/lituty/megacraftpe/h;->a()Ljava/io/InputStream;

    .line 3
    .line 4
    .line 5
    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    if-eqz p1, :cond_0

    .line 7
    .line 8
    :try_start_1
    new-instance v1, Lcom/lituty/megacraftpe/d0;

    .line 9
    .line 10
    iget-object v2, p0, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 11
    .line 12
    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    invoke-direct {v1, v2}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    .line 17
    .line 18
    .line 19
    invoke-virtual {v1, p1, p2}, Lcom/lituty/megacraftpe/d0;->m(Ljava/io/InputStream;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    new-instance v1, Lorg/json/JSONObject;

    .line 24
    .line 25
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 26
    .line 27
    .line 28
    const-string v2, "schema"

    .line 29
    .line 30
    const/4 v3, 0x1

    .line 31
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    const-string v2, "ok"

    .line 36
    .line 37
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    const-string v2, "mod"

    .line 42
    .line 43
    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 44
    .line 45
    .line 46
    move-result-object p2

    .line 47
    const/16 v1, 0xc8

    .line 48
    .line 49
    invoke-direct {p0, p3, v1, p2, v0}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 50
    .line 51
    .line 52
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 53
    .line 54
    .line 55
    goto :goto_2

    .line 56
    :catchall_0
    move-exception p2

    .line 57
    goto :goto_0

    .line 58
    :cond_0
    :try_start_3
    new-instance p2, Ljava/io/IOException;

    .line 59
    .line 60
    const-string v1, "empty"

    .line 61
    .line 62
    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 66
    :goto_0
    if-eqz p1, :cond_1

    .line 67
    .line 68
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 69
    .line 70
    .line 71
    goto :goto_1

    .line 72
    :catchall_1
    move-exception p1

    .line 73
    :try_start_5
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 74
    .line 75
    .line 76
    :cond_1
    :goto_1
    throw p2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 77
    :catch_0
    const-string p1, "mod_import_failed"

    .line 78
    .line 79
    invoke-static {p1}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 80
    .line 81
    .line 82
    move-result-object p1

    .line 83
    const/16 p2, 0x1a6

    .line 84
    .line 85
    invoke-direct {p0, p3, p2, p1, v0}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    .line 86
    .line 87
    .line 88
    :goto_2
    return-void
.end method

.method private synthetic x(Ljava/io/File;Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 4

    .line 1
    new-instance v0, Lcom/lituty/megacraftpe/d0;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/i;->a:Landroid/content/Context;

    .line 4
    .line 5
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 6
    .line 7
    .line 8
    move-result-object v1

    .line 9
    invoke-direct {v0, v1}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    .line 10
    .line 11
    .line 12
    new-instance v1, Ljava/io/FileInputStream;

    .line 13
    .line 14
    invoke-direct {v1, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 15
    .line 16
    .line 17
    :try_start_0
    new-instance p1, Ljava/lang/StringBuilder;

    .line 18
    .line 19
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 20
    .line 21
    .line 22
    const-string v2, "name"

    .line 23
    .line 24
    const-string v3, "Mod"

    .line 25
    .line 26
    invoke-virtual {p2, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v2

    .line 30
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    const-string v2, ".zip"

    .line 34
    .line 35
    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 36
    .line 37
    .line 38
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p1

    .line 42
    invoke-virtual {v0, v1, p1}, Lcom/lituty/megacraftpe/d0;->m(Ljava/io/InputStream;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    invoke-virtual {v0, p3, p2}, Lcom/lituty/megacraftpe/d0;->u(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 46
    .line 47
    .line 48
    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 49
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 50
    .line 51
    .line 52
    return-object p1

    .line 53
    :catchall_0
    move-exception p1

    .line 54
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 55
    .line 56
    .line 57
    goto :goto_0

    .line 58
    :catchall_1
    move-exception p2

    .line 59
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 60
    .line 61
    .line 62
    :goto_0
    throw p1
.end method

.method private static synthetic y(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-Community"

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

.method private static synthetic z(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-ModLibrary"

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


# virtual methods
.method D()Ljava/lang/String;
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->f:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->poll()Ljava/lang/Object;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    check-cast v0, Ljava/lang/String;

    .line 8
    .line 9
    if-nez v0, :cond_0

    .line 10
    .line 11
    const-string v0, ""

    .line 12
    .line 13
    :cond_0
    return-object v0
.end method

.method J(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/i;->g:Z

    if-eqz v0, :cond_0

    return-void

    .line 2
    :cond_0
    const-string v0, "invalid_request"

    const/16 v1, 0x190

    const/4 v2, 0x0

    if-eqz p3, :cond_15

    if-eqz p2, :cond_15

    if-eqz p4, :cond_15

    invoke-virtual {p4}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x2000

    if-le v3, v4, :cond_1

    goto/16 :goto_9

    .line 3
    :cond_1
    const-string v3, "GET"

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "POST"

    const/4 v6, 0x1

    if-eqz v4, :cond_2

    const-string v4, "/me"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/auth/captcha"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/feed\\?lang=(ru|en|es|tr|pl|fr)"

    invoke-virtual {p3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 4
    :cond_2
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "/auth/login"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/auth/register"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/auth/logout"

    .line 5
    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/local/install"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/local/remove"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    const-string v4, "/local/image"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_3
    const/4 v4, 0x1

    goto :goto_0

    :cond_4
    const/4 v4, 0x0

    .line 6
    :goto_0
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "/forum/threads\\?sort=(date|popular|oldest)&favorites=[01]&page=[0-9]{1,4}"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    const-string v7, "/forum/threads/[1-9][0-9]{0,9}\\?after=[0-9]{1,12}"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    :cond_5
    const/4 v7, 0x1

    goto :goto_1

    :cond_6
    const/4 v7, 0x0

    :goto_1
    or-int/2addr v4, v7

    .line 7
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    const-string v7, "/forum/threads"

    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "/forum/threads/[1-9][0-9]{0,9}/(posts|favorite|like)"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "/forum/posts/[1-9][0-9]{0,11}/like"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_8

    :cond_7
    const/4 v7, 0x1

    goto :goto_2

    :cond_8
    const/4 v7, 0x0

    :goto_2
    or-int/2addr v4, v7

    .line 8
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const-string v8, "/local/mods"

    if-eqz v7, :cond_a

    const-string v7, "/news/reactions"

    invoke-virtual {p3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    invoke-virtual {p3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    const-string v7, "/local/mods/[a-f0-9]{64}"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    :cond_9
    const/4 v7, 0x1

    goto :goto_3

    :cond_a
    const/4 v7, 0x0

    :goto_3
    or-int/2addr v4, v7

    .line 9
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    const-string v7, "/news/[A-Za-z0-9_-]{1,64}/like"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_b

    const-string v7, "/local/mods/[a-f0-9]{64}/remove"

    invoke-virtual {p3, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_c

    :cond_b
    const/4 v7, 0x1

    goto :goto_4

    :cond_c
    const/4 v7, 0x0

    :goto_4
    or-int/2addr v4, v7

    .line 10
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    const-string v3, "/forum/threads/[1-9][0-9]{0,9}\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}"

    invoke-virtual {p3, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    const-string v3, "/(news/[A-Za-z0-9_-]{1,64}|mods/[a-f0-9]{64})/comments\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}"

    invoke-virtual {p3, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    const-string v3, "/mods\\?sort=(date|popular|oldest)&page=[1-9][0-9]{0,3}"

    invoke-virtual {p3, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_d

    const-string v3, "/mods/[a-f0-9]{64}"

    invoke-virtual {p3, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    :cond_d
    const/4 v3, 0x1

    goto :goto_5

    :cond_e
    const/4 v3, 0x0

    :goto_5
    or-int/2addr v3, v4

    .line 11
    invoke-virtual {p2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "/local/mods/install"

    if-eqz v4, :cond_f

    const-string v4, "/mods/[a-f0-9]{64}/like"

    invoke-virtual {p3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "/local/mods/[a-f0-9]{64}/publish"

    invoke-virtual {p3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_10

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    const-string v4, "/local/mods/prune"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    goto :goto_6

    :cond_f
    const/4 v6, 0x0

    :cond_10
    :goto_6
    or-int/2addr v3, v6

    if-nez v3, :cond_11

    .line 12
    invoke-static {v0}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-direct {p0, p1, v1, p2, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void

    .line 13
    :cond_11
    :try_start_0
    invoke-virtual {p3, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "/publish"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_12

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    :cond_12
    const-string v0, "/favorite"

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_13
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    goto :goto_7

    :cond_14
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    :goto_7
    new-instance v1, Lcom/lituty/megacraftpe/a;

    move-object v3, v1

    move-object v4, p0

    move v5, p1

    move-object v6, p2

    move-object v7, p3

    move-object v8, p4

    invoke-direct/range {v3 .. v8}, Lcom/lituty/megacraftpe/a;-><init>(Lcom/lituty/megacraftpe/i;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_8

    .line 14
    :catch_0
    const-string p2, "busy"

    invoke-static {p2}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const/16 p3, 0x1ad

    invoke-direct {p0, p1, p3, p2, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    :goto_8
    return-void

    .line 15
    :cond_15
    :goto_9
    invoke-static {v0}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-direct {p0, p1, v1, p2, v2}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/i;->g:Z

    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 5
    .line 6
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 7
    .line 8
    .line 9
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 12
    .line 13
    .line 14
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->i:Ljava/net/HttpURLConnection;

    .line 15
    .line 16
    if-eqz v0, :cond_0

    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 19
    .line 20
    .line 21
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->f:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 24
    .line 25
    .line 26
    return-void
.end method

.method h(I)V
    .locals 3

    .line 1
    const-string v0, "cancelled"

    .line 2
    .line 3
    invoke-static {v0}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    const/4 v1, 0x0

    .line 8
    const/16 v2, 0xc8

    .line 9
    .line 10
    invoke-direct {p0, p1, v2, v0, v1}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    .line 11
    .line 12
    .line 13
    return-void
.end method

.method q(ILcom/lituty/megacraftpe/h;Ljava/lang/String;)V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/i;->g:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/i;->e:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 7
    .line 8
    new-instance v1, Lcom/lituty/megacraftpe/b;

    .line 9
    .line 10
    invoke-direct {v1, p0, p2, p3, p1}, Lcom/lituty/megacraftpe/b;-><init>(Lcom/lituty/megacraftpe/i;Lcom/lituty/megacraftpe/h;Ljava/lang/String;I)V

    .line 11
    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catch_0
    const-string p2, "busy"

    .line 18
    .line 19
    invoke-static {p2}, Lcom/lituty/megacraftpe/i;->l(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    move-result-object p2

    .line 23
    const/4 p3, 0x0

    .line 24
    const/16 v0, 0x1ad

    .line 25
    .line 26
    invoke-direct {p0, p1, v0, p2, p3}, Lcom/lituty/megacraftpe/i;->k(IILorg/json/JSONObject;Z)V

    .line 27
    .line 28
    .line 29
    :goto_0
    return-void
.end method
