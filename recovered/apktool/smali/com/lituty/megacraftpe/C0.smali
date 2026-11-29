.class final Lcom/lituty/megacraftpe/C0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Ljava/io/File;

.field private final b:Lcom/lituty/megacraftpe/B0;

.field private final c:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final e:Ljava/util/concurrent/ArrayBlockingQueue;

.field private volatile f:J

.field private volatile g:J

.field private volatile h:Z

.field private volatile i:Ljavax/net/ssl/HttpsURLConnection;

.field private j:Ljava/util/concurrent/Future;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 1

    .line 1
    new-instance v0, Lcom/lituty/megacraftpe/w0;

    invoke-direct {v0}, Lcom/lituty/megacraftpe/w0;-><init>()V

    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/C0;-><init>(Ljava/io/File;Lcom/lituty/megacraftpe/B0;)V

    return-void
.end method

.method constructor <init>(Ljava/io/File;Lcom/lituty/megacraftpe/B0;)V
    .locals 2

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    const-string v0, "MegaCraft-music"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/C0;->m(Ljava/lang/String;I)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/lituty/megacraftpe/C0;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 4
    const-string v0, "MegaCraft-music-cancel"

    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/C0;->m(Ljava/lang/String;I)Ljava/util/concurrent/ThreadPoolExecutor;

    move-result-object v0

    iput-object v0, p0, Lcom/lituty/megacraftpe/C0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 5
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    iput-object v0, p0, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    const-wide/16 v0, -0x1

    .line 6
    iput-wide v0, p0, Lcom/lituty/megacraftpe/C0;->f:J

    .line 7
    new-instance v0, Ljava/io/File;

    const-string v1, "music-assets"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    iput-object p2, p0, Lcom/lituty/megacraftpe/C0;->b:Lcom/lituty/megacraftpe/B0;

    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/C0;JJLjava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/lituty/megacraftpe/C0;->r(JJLjava/lang/String;ILjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/io/File;Ljava/io/File;)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/C0;->t(Ljava/io/File;Ljava/io/File;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic c(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/C0;->s(Ljava/io/File;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic d(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/C0;->p(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic e(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/C0;->o(Ljava/io/File;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic f(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/C0;->q(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method static g(Ljava/lang/String;)Ljava/net/URL;
    .locals 4

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string v0, "[0-9a-f]{40}"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    new-instance v0, Ljava/net/URL;

    .line 12
    .line 13
    new-instance v1, Ljava/lang/StringBuilder;

    .line 14
    .line 15
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 16
    .line 17
    .line 18
    const-string v2, "https://resources.download.minecraft.net/"

    .line 19
    .line 20
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    const/4 v2, 0x0

    .line 24
    const/4 v3, 0x2

    .line 25
    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object v2

    .line 29
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 30
    .line 31
    .line 32
    const-string v2, "/"

    .line 33
    .line 34
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    return-object v0

    .line 48
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 49
    .line 50
    const-string v0, "music_hash"

    .line 51
    .line 52
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 53
    .line 54
    .line 55
    throw p0
.end method

.method private h()V
    .locals 3

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->j:Ljava/util/concurrent/Future;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    const/4 v1, 0x1

    .line 6
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 7
    .line 8
    .line 9
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 10
    .line 11
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->getQueue()Ljava/util/concurrent/BlockingQueue;

    .line 12
    .line 13
    .line 14
    move-result-object v0

    .line 15
    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    .line 19
    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    :try_start_0
    iget-object v1, p0, Lcom/lituty/megacraftpe/C0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 23
    .line 24
    new-instance v2, La/v0;

    .line 25
    .line 26
    invoke-direct {v2, v0}, La/v0;-><init>(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 27
    .line 28
    .line 29
    invoke-virtual {v1, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    .line 31
    .line 32
    :catch_0
    :cond_1
    return-void
.end method

.method private i(JJ)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/C0;->j(JJ)Z

    .line 2
    .line 3
    .line 4
    move-result p1

    .line 5
    if-eqz p1, :cond_0

    .line 6
    .line 7
    return-void

    .line 8
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 9
    .line 10
    const-string p2, "music_cancelled"

    .line 11
    .line 12
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    throw p1
.end method

.method private j(JJ)Z
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/C0;->h:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/lituty/megacraftpe/C0;->f:J

    .line 6
    .line 7
    cmp-long v2, v0, p1

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    iget-wide p1, p0, Lcom/lituty/megacraftpe/C0;->g:J

    .line 12
    .line 13
    cmp-long v0, p1, p3

    .line 14
    .line 15
    if-nez v0, :cond_0

    .line 16
    .line 17
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 18
    .line 19
    .line 20
    move-result-object p1

    .line 21
    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    .line 22
    .line 23
    .line 24
    move-result p1

    .line 25
    if-nez p1, :cond_0

    .line 26
    .line 27
    const/4 p1, 0x1

    .line 28
    goto :goto_0

    .line 29
    :cond_0
    const/4 p1, 0x0

    .line 30
    :goto_0
    return p1
.end method

.method private k(JJLjava/lang/String;ILjava/lang/String;)V
    .locals 20

    move-object/from16 v9, p0

    move-object/from16 v0, p5

    move/from16 v10, p6

    const/4 v11, 0x0

    .line 1
    :try_start_0
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_storage"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v14, v11

    move-object v15, v14

    goto/16 :goto_c

    :catch_0
    move-exception v0

    move-object v14, v11

    move-object v15, v14

    goto/16 :goto_a

    .line 2
    :cond_1
    :goto_0
    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    new-instance v2, Lcom/lituty/megacraftpe/x0;

    invoke-direct {v2}, Lcom/lituty/megacraftpe/x0;-><init>()V

    invoke-virtual {v1, v2}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    move-result-object v1

    const/4 v12, 0x0

    if-eqz v1, :cond_2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 3
    :cond_2
    new-instance v13, Ljava/io/File;

    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".ogg"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v13, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v1, p0

    move-object v2, v13

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-object/from16 v7, p5

    move/from16 v8, p6

    .line 4
    invoke-direct/range {v1 .. v8}, Lcom/lituty/megacraftpe/C0;->x(Ljava/io/File;JJLjava/lang/String;I)Z

    move-result v1

    if-nez v1, :cond_d

    .line 5
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->b:Lcom/lituty/megacraftpe/B0;

    invoke-static/range {p5 .. p5}, Lcom/lituty/megacraftpe/C0;->g(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v2

    invoke-interface {v1, v2}, Lcom/lituty/megacraftpe/B0;->a(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v14
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iput-object v14, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    const/16 v1, 0x1770

    .line 6
    invoke-virtual {v14, v1}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2710

    invoke-virtual {v14, v1}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v14, v12}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 7
    const-string v1, "Accept-Encoding"

    const-string v2, "identity"

    invoke-virtual {v14, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "User-Agent"

    const-string v2, "MegaCraft VanillaMusic/1"

    invoke-virtual {v14, v1, v2}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 8
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_c

    .line 9
    invoke-virtual {v14}, Ljava/net/URLConnection;->getContentLength()I

    move-result v1

    if-ltz v1, :cond_4

    if-ne v1, v10, :cond_3

    goto :goto_2

    :cond_3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    move-object v15, v11

    goto/16 :goto_c

    :catch_1
    move-exception v0

    move-object v15, v11

    goto/16 :goto_a

    .line 10
    :cond_4
    :goto_2
    const-string v1, "music-"

    const-string v2, ".part"

    iget-object v3, v9, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    invoke-static {v1, v2, v3}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v15
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    .line 11
    invoke-virtual {v14}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v15}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    const v5, 0x8000

    .line 12
    :try_start_4
    new-array v5, v5, [B

    const/4 v6, 0x0

    .line 13
    :goto_3
    invoke-virtual {v3, v5}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_7

    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v16

    sub-long v16, v16, v1

    const-wide v18, 0x29e8d60800L

    cmp-long v8, v16, v18

    if-gtz v8, :cond_6

    sub-int v8, v10, v6

    if-gt v7, v8, :cond_5

    invoke-virtual {v4, v5, v12, v7}, Ljava/io/FileOutputStream;->write([BII)V

    add-int/2addr v6, v7

    goto :goto_3

    :catchall_2
    move-exception v0

    move-object v1, v0

    goto :goto_5

    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_timeout"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_7
    if-ne v6, v10, :cond_a

    .line 14
    :try_start_5
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    :try_start_6
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    move-object/from16 v1, p0

    move-object v2, v15

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-object/from16 v7, p5

    move/from16 v8, p6

    .line 15
    invoke-direct/range {v1 .. v8}, Lcom/lituty/megacraftpe/C0;->x(Ljava/io/File;JJLjava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 16
    monitor-enter p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_2
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    invoke-virtual {v15, v13}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    if-eqz v1, :cond_8

    :try_start_8
    monitor-exit p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_9

    :catchall_3
    move-exception v0

    move-object v15, v11

    goto :goto_4

    :cond_8
    :try_start_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_storage"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_4
    move-exception v0

    :goto_4
    monitor-exit p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :try_start_a
    throw v0

    :catchall_5
    move-exception v0

    goto/16 :goto_c

    :catch_2
    move-exception v0

    goto/16 :goto_a

    .line 17
    :cond_9
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_integrity"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_2
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    :catchall_6
    move-exception v0

    move-object v1, v0

    goto :goto_7

    .line 18
    :cond_a
    :try_start_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 19
    :goto_5
    :try_start_c
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception v0

    move-object v2, v0

    :try_start_d
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v1
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :goto_7
    if-eqz v3, :cond_b

    :try_start_e
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_8

    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_f
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_8
    throw v1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_2
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .line 20
    :cond_c
    :try_start_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "music_http"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_d
    move-object v14, v11

    .line 21
    :goto_9
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v13, v1, v2}, Ljava/io/File;->setLastModified(J)Z

    move-object/from16 v1, p7

    invoke-direct {v9, v13, v1}, Lcom/lituty/megacraftpe/C0;->w(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    .line 22
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "kind"

    const-string v3, "ready"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "hash"

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "path"

    invoke-virtual {v13}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/lituty/megacraftpe/C0;->l(JJLorg/json/JSONObject;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    if-eqz v14, :cond_12

    .line 23
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    if-ne v0, v14, :cond_12

    iput-object v11, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    goto :goto_e

    .line 24
    :goto_a
    :try_start_11
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "kind"

    const-string v3, "error"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "reason"

    if-eqz v0, :cond_e

    const-string v3, "music_"

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    goto :goto_b

    :catch_3
    nop

    goto :goto_d

    :cond_e
    const-string v0, "music_download"

    :goto_b
    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    invoke-direct/range {v1 .. v6}, Lcom/lituty/megacraftpe/C0;->l(JJLorg/json/JSONObject;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_11} :catch_3
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    goto :goto_d

    :goto_c
    if-eqz v14, :cond_f

    .line 25
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v1, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    if-ne v1, v14, :cond_f

    iput-object v11, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    :cond_f
    if-eqz v15, :cond_10

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    .line 26
    :cond_10
    throw v0

    :goto_d
    if-eqz v14, :cond_11

    .line 27
    invoke-virtual {v14}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    if-ne v0, v14, :cond_11

    iput-object v11, v9, Lcom/lituty/megacraftpe/C0;->i:Ljavax/net/ssl/HttpsURLConnection;

    :cond_11
    if-eqz v15, :cond_12

    invoke-virtual {v15}, Ljava/io/File;->delete()Z

    :cond_12
    :goto_e
    return-void
.end method

.method private declared-synchronized l(JJLorg/json/JSONObject;)V
    .locals 1

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/C0;->j(JJ)Z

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
    invoke-virtual {p5, v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object p1

    .line 14
    const-string p2, "id"

    .line 15
    .line 16
    invoke-virtual {p1, p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 17
    .line 18
    .line 19
    iget-object p1, p0, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 20
    .line 21
    invoke-virtual {p1}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 22
    .line 23
    .line 24
    iget-object p1, p0, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 25
    .line 26
    invoke-virtual {p5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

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

.method private static m(Ljava/lang/String;I)Ljava/util/concurrent/ThreadPoolExecutor;
    .locals 9

    .line 1
    new-instance v8, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 2
    .line 3
    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 4
    .line 5
    new-instance v6, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 6
    .line 7
    invoke-direct {v6, p1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 8
    .line 9
    .line 10
    new-instance v7, Lcom/lituty/megacraftpe/y0;

    .line 11
    .line 12
    invoke-direct {v7, p0}, Lcom/lituty/megacraftpe/y0;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    const/4 v1, 0x1

    .line 16
    const/4 v2, 0x1

    .line 17
    const-wide/16 v3, 0x0

    .line 18
    .line 19
    move-object v0, v8

    .line 20
    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    .line 21
    .line 22
    .line 23
    return-object v8
.end method

.method private static n([B)Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    const/16 v1, 0x28

    .line 4
    .line 5
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 6
    .line 7
    .line 8
    array-length v1, p0

    .line 9
    const/4 v2, 0x0

    .line 10
    :goto_0
    if-ge v2, v1, :cond_0

    .line 11
    .line 12
    aget-byte v3, p0, v2

    .line 13
    .line 14
    and-int/lit16 v4, v3, 0xff

    .line 15
    .line 16
    shr-int/lit8 v4, v4, 0x4

    .line 17
    .line 18
    const-string v5, "0123456789abcdef"

    .line 19
    .line 20
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    .line 21
    .line 22
    .line 23
    move-result v4

    .line 24
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    and-int/lit8 v3, v3, 0xf

    .line 28
    .line 29
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    .line 30
    .line 31
    .line 32
    move-result v3

    .line 33
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    add-int/lit8 v2, v2, 0x1

    .line 37
    .line 38
    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p0

    .line 43
    return-object p0
.end method

.method private static synthetic o(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    const-string p0, "music-"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const-string p0, ".part"

    .line 10
    .line 11
    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-eqz p0, :cond_0

    .line 16
    .line 17
    const/4 p0, 0x1

    .line 18
    goto :goto_0

    .line 19
    :cond_0
    const/4 p0, 0x0

    .line 20
    :goto_0
    return p0
.end method

.method private static synthetic p(Ljava/lang/String;Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    invoke-direct {v0, p1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 4
    .line 5
    .line 6
    const/4 p0, 0x1

    .line 7
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 8
    .line 9
    .line 10
    return-object v0
.end method

.method private static synthetic q(Ljava/net/URL;)Ljavax/net/ssl/HttpsURLConnection;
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

.method private synthetic r(JJLjava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p7}, Lcom/lituty/megacraftpe/C0;->k(JJLjava/lang/String;ILjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic s(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    const-string p0, "[0-9a-f]{40}\\.ogg"

    .line 2
    .line 3
    invoke-virtual {p1, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    return p0
.end method

.method private static synthetic t(Ljava/io/File;Ljava/io/File;)I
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

.method private w(Ljava/io/File;Ljava/lang/String;)V
    .locals 9

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->a:Ljava/io/File;

    .line 2
    .line 3
    new-instance v1, Lcom/lituty/megacraftpe/z0;

    .line 4
    .line 5
    invoke-direct {v1}, Lcom/lituty/megacraftpe/z0;-><init>()V

    .line 6
    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/io/File;->listFiles(Ljava/io/FilenameFilter;)[Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    return-void

    .line 15
    :cond_0
    new-instance v1, Lcom/lituty/megacraftpe/A0;

    .line 16
    .line 17
    invoke-direct {v1}, Lcom/lituty/megacraftpe/A0;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 21
    .line 22
    .line 23
    array-length v1, v0

    .line 24
    const/4 v2, 0x0

    .line 25
    const-wide/16 v3, 0x0

    .line 26
    .line 27
    const/4 v5, 0x0

    .line 28
    :goto_0
    if-ge v5, v1, :cond_1

    .line 29
    .line 30
    aget-object v6, v0, v5

    .line 31
    .line 32
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 33
    .line 34
    .line 35
    move-result-wide v6

    .line 36
    add-long/2addr v3, v6

    .line 37
    add-int/lit8 v5, v5, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    array-length v1, v0

    .line 41
    :goto_1
    if-ge v2, v1, :cond_3

    .line 42
    .line 43
    aget-object v5, v0, v2

    .line 44
    .line 45
    const-wide/32 v6, 0x8000000

    .line 46
    .line 47
    .line 48
    cmp-long v8, v3, v6

    .line 49
    .line 50
    if-lez v8, :cond_2

    .line 51
    .line 52
    invoke-virtual {v5, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 53
    .line 54
    .line 55
    move-result v6

    .line 56
    if-nez v6, :cond_2

    .line 57
    .line 58
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v6

    .line 62
    new-instance v7, Ljava/lang/StringBuilder;

    .line 63
    .line 64
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 65
    .line 66
    .line 67
    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 68
    .line 69
    .line 70
    const-string v8, ".ogg"

    .line 71
    .line 72
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 73
    .line 74
    .line 75
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object v7

    .line 79
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 80
    .line 81
    .line 82
    move-result v6

    .line 83
    if-nez v6, :cond_2

    .line 84
    .line 85
    invoke-virtual {v5}, Ljava/io/File;->length()J

    .line 86
    .line 87
    .line 88
    move-result-wide v6

    .line 89
    invoke-virtual {v5}, Ljava/io/File;->delete()Z

    .line 90
    .line 91
    .line 92
    move-result v5

    .line 93
    if-eqz v5, :cond_2

    .line 94
    .line 95
    sub-long/2addr v3, v6

    .line 96
    :cond_2
    add-int/lit8 v2, v2, 0x1

    .line 97
    .line 98
    goto :goto_1

    .line 99
    :cond_3
    return-void
.end method

.method private x(Ljava/io/File;JJLjava/lang/String;I)Z
    .locals 8

    .line 1
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v2

    int-to-long v4, p7

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_3

    .line 2
    :cond_0
    const-string v0, "SHA-1"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 3
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const p1, 0x8000

    :try_start_0
    new-array p1, p1, [B

    const/4 v3, 0x0

    :cond_1
    invoke-virtual {v2, p1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    const/4 v6, 0x1

    if-eq v4, v5, :cond_4

    invoke-direct {p0, p2, p3, p4, p5}, Lcom/lituty/megacraftpe/C0;->i(JJ)V

    if-nez v3, :cond_3

    const/4 v5, 0x4

    if-lt v4, v5, :cond_2

    aget-byte v5, p1, v1

    const/16 v7, 0x4f

    if-ne v5, v7, :cond_2

    aget-byte v5, p1, v6

    const/16 v6, 0x67

    if-ne v5, v6, :cond_2

    const/4 v5, 0x2

    aget-byte v5, p1, v5

    if-ne v5, v6, :cond_2

    const/4 v5, 0x3

    aget-byte v5, p1, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v6, 0x53

    if-eq v5, v6, :cond_3

    goto :goto_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_2
    :goto_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return v1

    :cond_3
    :try_start_1
    invoke-virtual {v0, p1, v1, v4}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    add-int/2addr v3, v4

    if-le v3, p7, :cond_1

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return v1

    :cond_4
    if-ne v3, p7, :cond_5

    :try_start_2
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object p1

    invoke-static {p1}, Lcom/lituty/megacraftpe/C0;->n([B)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_5

    const/4 v1, 0x1

    :cond_5
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    return v1

    :goto_1
    :try_start_3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    :cond_6
    :goto_3
    return v1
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
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/C0;->h:Z

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/C0;->h()V

    .line 6
    .line 7
    .line 8
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 11
    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 14
    .line 15
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    .line 16
    .line 17
    .line 18
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 19
    .line 20
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdown()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 21
    .line 22
    .line 23
    monitor-exit p0

    .line 24
    return-void

    .line 25
    :catchall_0
    move-exception v0

    .line 26
    monitor-exit p0

    .line 27
    throw v0
.end method

.method u()[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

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
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 14
    .line 15
    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    return-object v0
.end method

.method declared-synchronized v(JJLjava/lang/String;ILjava/lang/String;)Z
    .locals 15

    move-object v10, p0

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move/from16 v0, p6

    move-object/from16 v9, p7

    monitor-enter p0

    .line 1
    :try_start_0
    iget-boolean v1, v10, Lcom/lituty/megacraftpe/C0;->h:Z

    const/4 v11, 0x0

    if-nez v1, :cond_5

    iget-wide v1, v10, Lcom/lituty/megacraftpe/C0;->f:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v7, v3, v1

    if-ltz v7, :cond_5

    const-wide/16 v1, 0x0

    cmp-long v7, v5, v1

    if-gez v7, :cond_0

    goto/16 :goto_1

    :cond_0
    cmp-long v7, v5, v1

    if-eqz v7, :cond_2

    .line 2
    :try_start_1
    invoke-static/range {p5 .. p5}, Lcom/lituty/megacraftpe/C0;->g(Ljava/lang/String;)Ljava/net/URL;

    const/16 v7, 0x20

    if-lt v0, v7, :cond_1

    const/high16 v7, 0x1000000

    if-gt v0, v7, :cond_1

    if-eqz v9, :cond_1

    invoke-virtual/range {p7 .. p7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    const-string v7, "[0-9a-f]{40}"

    invoke-virtual {v9, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v7, :cond_2

    goto :goto_0

    :catchall_0
    move-exception v0

    goto :goto_2

    :cond_1
    :goto_0
    monitor-exit p0

    return v11

    :catch_0
    monitor-exit p0

    return v11

    .line 3
    :cond_2
    :try_start_2
    iget-wide v7, v10, Lcom/lituty/megacraftpe/C0;->f:J

    const/4 v12, 0x1

    cmp-long v13, v3, v7

    if-nez v13, :cond_3

    iget-wide v7, v10, Lcom/lituty/megacraftpe/C0;->g:J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    cmp-long v13, v5, v7

    if-nez v13, :cond_3

    cmp-long v7, v5, v1

    if-eqz v7, :cond_3

    monitor-exit p0

    return v12

    .line 4
    :cond_3
    :try_start_3
    iput-wide v3, v10, Lcom/lituty/megacraftpe/C0;->f:J

    iput-wide v5, v10, Lcom/lituty/megacraftpe/C0;->g:J

    iget-object v7, v10, Lcom/lituty/megacraftpe/C0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    invoke-virtual {v7}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    invoke-direct {p0}, Lcom/lituty/megacraftpe/C0;->h()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    cmp-long v7, v5, v1

    if-nez v7, :cond_4

    .line 5
    monitor-exit p0

    return v12

    .line 6
    :cond_4
    :try_start_4
    iget-object v13, v10, Lcom/lituty/megacraftpe/C0;->c:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v14, Lcom/lituty/megacraftpe/v0;

    move-object v1, v14

    move-object v2, p0

    move-wide/from16 v3, p1

    move-wide/from16 v5, p3

    move-object/from16 v7, p5

    move/from16 v8, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v9}, Lcom/lituty/megacraftpe/v0;-><init>(Lcom/lituty/megacraftpe/C0;JJLjava/lang/String;ILjava/lang/String;)V

    invoke-virtual {v13, v14}, Ljava/util/concurrent/AbstractExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object v0

    iput-object v0, v10, Lcom/lituty/megacraftpe/C0;->j:Ljava/util/concurrent/Future;
    :try_end_4
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    monitor-exit p0

    return v12

    :catch_1
    monitor-exit p0

    return v11

    .line 7
    :cond_5
    :goto_1
    monitor-exit p0

    return v11

    :goto_2
    monitor-exit p0

    throw v0
.end method
