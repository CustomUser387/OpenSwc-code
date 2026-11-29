.class final Lcom/lituty/megacraftpe/N;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Ljava/io/File;

.field private final b:Ljava/util/concurrent/ExecutorService;

.field private final c:Ljava/util/concurrent/ArrayBlockingQueue;

.field private volatile d:J

.field private volatile e:J

.field private volatile f:Z

.field private volatile g:Ljava/net/HttpURLConnection;

.field private h:Ljava/util/concurrent/Future;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Lcom/lituty/megacraftpe/I;

    .line 5
    .line 6
    invoke-direct {v0}, Lcom/lituty/megacraftpe/I;-><init>()V

    .line 7
    .line 8
    .line 9
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    iput-object v0, p0, Lcom/lituty/megacraftpe/N;->b:Ljava/util/concurrent/ExecutorService;

    .line 14
    .line 15
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 16
    .line 17
    const/16 v1, 0x10

    .line 18
    .line 19
    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 20
    .line 21
    .line 22
    iput-object v0, p0, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 23
    .line 24
    const-wide/16 v0, -0x1

    .line 25
    .line 26
    iput-wide v0, p0, Lcom/lituty/megacraftpe/N;->d:J

    .line 27
    .line 28
    new-instance v0, Ljava/io/File;

    .line 29
    .line 30
    const-string v1, "java-server-packs"

    .line 31
    .line 32
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 33
    .line 34
    .line 35
    iput-object v0, p0, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    .line 36
    .line 37
    return-void
.end method

.method public static synthetic a(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/N;->m(Ljava/io/File;Ljava/lang/String;)Z

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method public static synthetic b(Lcom/lituty/megacraftpe/N;JJLjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct/range {p0 .. p6}, Lcom/lituty/megacraftpe/N;->l(JJLjava/lang/String;Ljava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic c(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/N;->k(Ljava/lang/Runnable;)Ljava/lang/Thread;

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
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/N;->n(Ljava/io/File;Ljava/io/File;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private e(JJ)Z
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/N;->f:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/lituty/megacraftpe/N;->d:J

    .line 6
    .line 7
    cmp-long v2, v0, p1

    .line 8
    .line 9
    if-nez v2, :cond_0

    .line 10
    .line 11
    iget-wide p1, p0, Lcom/lituty/megacraftpe/N;->e:J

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

.method private static f(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 2
    .line 3
    .line 4
    move-result-object p1

    .line 5
    new-instance v0, Ljava/io/FileInputStream;

    .line 6
    .line 7
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 8
    .line 9
    .line 10
    const p0, 0x8000

    .line 11
    .line 12
    .line 13
    :try_start_0
    new-array p0, p0, [B

    .line 14
    .line 15
    :goto_0
    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    const/4 v2, -0x1

    .line 20
    if-eq v1, v2, :cond_0

    .line 21
    .line 22
    const/4 v2, 0x0

    .line 23
    invoke-virtual {p1, p0, v2, v1}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    .line 26
    goto :goto_0

    .line 27
    :catchall_0
    move-exception p0

    .line 28
    goto :goto_1

    .line 29
    :cond_0
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 30
    .line 31
    .line 32
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    .line 33
    .line 34
    .line 35
    move-result-object p0

    .line 36
    invoke-static {p0}, Lcom/lituty/megacraftpe/N;->j([B)Ljava/lang/String;

    .line 37
    .line 38
    .line 39
    move-result-object p0

    .line 40
    return-object p0

    .line 41
    :goto_1
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 42
    .line 43
    .line 44
    goto :goto_2

    .line 45
    :catchall_1
    move-exception p1

    .line 46
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 47
    .line 48
    .line 49
    :goto_2
    goto :goto_4

    .line 50
    :goto_3
    throw p0

    .line 51
    :goto_4
    goto :goto_3
.end method

.method private g(JJLjava/lang/String;Ljava/lang/String;)V
    .locals 31

    move-object/from16 v8, p0

    move-object/from16 v0, p6

    const/4 v9, 0x0

    .line 1
    :try_start_0
    invoke-static/range {p5 .. p5}, Lcom/lituty/megacraftpe/N;->s(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v1

    iget-object v2, v8, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_7
    .catchall {:try_start_0 .. :try_end_0} :catchall_14

    const-string v10, "pack_storage"

    if-nez v2, :cond_1

    :try_start_1
    iget-object v2, v8, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v9

    move-object v14, v2

    goto/16 :goto_17

    :catch_0
    move-exception v0

    move-object v14, v9

    goto/16 :goto_15

    .line 2
    :cond_1
    :goto_0
    :try_start_2
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_7
    .catchall {:try_start_2 .. :try_end_2} :catchall_14

    if-eqz v2, :cond_2

    :try_start_3
    const-string v2, "SHA-256"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move-object/from16 v4, p5

    invoke-virtual {v4, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v2

    invoke-static {v2}, Lcom/lituty/megacraftpe/N;->j([B)Ljava/lang/String;

    move-result-object v2
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_2
    move-object v2, v0

    .line 3
    :goto_1
    :try_start_4
    new-instance v11, Ljava/io/File;

    iget-object v3, v8, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".zip"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 4
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_7
    .catchall {:try_start_4 .. :try_end_4} :catchall_14

    const-string v3, "SHA-1"

    const-wide/32 v12, 0x2000000

    if-nez v2, :cond_4

    :try_start_5
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v4

    cmp-long v2, v4, v12

    if-gtz v2, :cond_4

    invoke-static {v11, v3}, Lcom/lituty/megacraftpe/N;->f(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-static {v11}, Lcom/lituty/megacraftpe/N;->t(Ljava/io/File;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v11, v1, v2}, Ljava/io/File;->setLastModified(J)Z

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-object v6, v11

    move-object/from16 v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->p(JJLjava/io/File;Ljava/lang/String;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 5
    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-nez v0, :cond_3

    iput-object v9, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_3
    return-void

    .line 6
    :cond_4
    :try_start_6
    const-string v2, "pack-"

    const-string v4, ".part"

    iget-object v5, v8, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    invoke-static {v2, v4, v5}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v14
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_7
    .catchall {:try_start_6 .. :try_end_6} :catchall_14

    :try_start_7
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_13

    const/4 v7, 0x0

    move-object v2, v9

    const/4 v4, 0x0

    .line 7
    :goto_2
    :try_start_8
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/N;->e(JJ)Z

    move-result v5
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_5
    .catchall {:try_start_8 .. :try_end_8} :catchall_12

    if-nez v5, :cond_8

    if-eqz v2, :cond_5

    .line 8
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-ne v0, v2, :cond_6

    iput-object v9, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_6
    if-eqz v14, :cond_7

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_7
    return-void

    .line 9
    :cond_8
    :try_start_9
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    move-object v6, v5

    check-cast v6, Ljavax/net/ssl/HttpsURLConnection;
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_5
    .catchall {:try_start_9 .. :try_end_9} :catchall_12

    :try_start_a
    iput-object v6, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    .line 10
    new-instance v2, Lcom/lituty/megacraftpe/M;

    invoke-virtual {v6}, Ljavax/net/ssl/HttpsURLConnection;->getSSLSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v5

    invoke-direct {v2, v5}, Lcom/lituty/megacraftpe/M;-><init>(Ljavax/net/ssl/SSLSocketFactory;)V

    invoke-virtual {v6, v2}, Ljavax/net/ssl/HttpsURLConnection;->setSSLSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)V

    const/16 v2, 0x2ee0

    .line 11
    invoke-virtual {v6, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    const/16 v2, 0x4e20

    invoke-virtual {v6, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v6, v7}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    .line 12
    const-string v2, "User-Agent"

    const-string v5, "MegaCraft/0.2.3-beta ResourcePack/1"

    invoke-virtual {v6, v2, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "Accept-Encoding"

    const-string v5, "identity"

    invoke-virtual {v6, v2, v5}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 13
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v2

    const/16 v5, 0x12d

    if-eq v2, v5, :cond_9

    const/16 v5, 0x12e

    if-eq v2, v5, :cond_9

    const/16 v5, 0x12f

    if-eq v2, v5, :cond_9

    const/16 v5, 0x133

    if-eq v2, v5, :cond_9

    const/16 v5, 0x134

    if-ne v2, v5, :cond_a

    :cond_9
    move-object v9, v6

    move-object v2, v10

    move-wide/from16 v17, v12

    move-wide/from16 v24, v15

    const/16 v27, 0x0

    goto/16 :goto_14

    :cond_a
    const/16 v1, 0xc8

    if-ne v2, v1, :cond_1d

    .line 14
    invoke-virtual {v6}, Ljava/net/URLConnection;->getContentLength()I

    move-result v1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_11

    int-to-long v4, v1

    const-string v2, "pack_size"

    cmp-long v1, v4, v12

    if-gtz v1, :cond_1c

    .line 15
    :try_start_b
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v3

    .line 16
    invoke-virtual {v6}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_1
    .catchall {:try_start_b .. :try_end_b} :catchall_11

    :try_start_c
    new-instance v7, Ljava/io/FileOutputStream;

    invoke-direct {v7, v14}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    const v12, 0x8000

    .line 17
    :try_start_d
    new-array v12, v12, [B

    move-object/from16 v19, v10

    const-wide/16 v20, 0x0

    const-wide/16 v22, 0x0

    :goto_3
    invoke-virtual {v1, v12}, Ljava/io/InputStream;->read([B)I

    move-result v13
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    const/4 v9, -0x1

    if-eq v13, v9, :cond_11

    .line 18
    :try_start_e
    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/N;->e(JJ)Z

    move-result v9
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_6

    if-nez v9, :cond_d

    .line 19
    :try_start_f
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    :try_start_10
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_10} :catch_1
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    .line 20
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-ne v0, v6, :cond_b

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_b
    if-eqz v14, :cond_c

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_c
    return-void

    :catchall_1
    move-exception v0

    move-object v2, v6

    goto/16 :goto_17

    :catch_1
    move-exception v0

    move-object v9, v6

    goto/16 :goto_15

    :catchall_2
    move-exception v0

    move-object/from16 v16, v1

    move-object v9, v6

    :goto_4
    move-object v1, v0

    goto/16 :goto_12

    :cond_d
    int-to-long v9, v13

    add-long v9, v20, v9

    const-wide/32 v17, 0x2000000

    cmp-long v20, v9, v17

    if-gtz v20, :cond_10

    .line 21
    :try_start_11
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v20

    sub-long v20, v20, v15

    const-wide v24, 0x199c82cc00L

    cmp-long v26, v20, v24

    if-gtz v26, :cond_f

    move-wide/from16 v24, v15

    const/4 v15, 0x0

    .line 22
    invoke-virtual {v7, v12, v15, v13}, Ljava/io/FileOutputStream;->write([BII)V

    invoke-virtual {v3, v12, v15, v13}, Ljava/security/MessageDigest;->update([BII)V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v20

    sub-long v26, v20, v22

    const-wide/32 v28, 0xee6b280

    cmp-long v13, v26, v28

    if-lez v13, :cond_e

    new-instance v13, Lorg/json/JSONObject;

    invoke-direct {v13}, Lorg/json/JSONObject;-><init>()V

    const-string v15, "kind"
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    move-object/from16 v16, v1

    :try_start_12
    const-string v1, "progress"

    invoke-virtual {v13, v15, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v13, "received"

    invoke-virtual {v1, v13, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v13, "total"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_5

    move-object v15, v2

    move-object/from16 v26, v3

    move-object/from16 v27, v6

    move-object/from16 v28, v7

    const-wide/16 v2, 0x0

    :try_start_13
    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    invoke-virtual {v1, v13, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    const/4 v7, 0x0

    move-object/from16 v1, p0

    move-object/from16 v13, v26

    move-wide/from16 v2, p1

    move-wide/from16 v29, v4

    move-wide/from16 v4, p3

    move-object/from16 v26, v27

    const/16 v27, 0x0

    :try_start_14
    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->i(JJLorg/json/JSONObject;Z)V

    move-wide/from16 v22, v20

    goto :goto_7

    :catchall_3
    move-exception v0

    :goto_5
    move-object v1, v0

    move-object/from16 v9, v26

    goto/16 :goto_10

    :catchall_4
    move-exception v0

    move-object/from16 v26, v27

    goto :goto_5

    :catchall_5
    move-exception v0

    :goto_6
    move-object/from16 v26, v6

    move-object/from16 v28, v7

    goto :goto_5

    :catchall_6
    move-exception v0

    move-object/from16 v16, v1

    goto :goto_6

    :cond_e
    move-object/from16 v16, v1

    move-object v15, v2

    move-object v13, v3

    move-wide/from16 v29, v4

    move-object/from16 v26, v6

    move-object/from16 v28, v7

    const/16 v27, 0x0

    :goto_7
    move-wide/from16 v20, v9

    move-object v3, v13

    move-object v2, v15

    move-object/from16 v1, v16

    move-wide/from16 v15, v24

    move-object/from16 v6, v26

    move-object/from16 v7, v28

    move-wide/from16 v4, v29

    goto/16 :goto_3

    :cond_f
    move-object/from16 v16, v1

    move-object/from16 v26, v6

    move-object/from16 v28, v7

    .line 23
    new-instance v0, Ljava/io/IOException;

    const-string v1, "pack_timeout"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    move-object/from16 v16, v1

    move-object v15, v2

    move-object/from16 v26, v6

    move-object/from16 v28, v7

    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    :cond_11
    move-object/from16 v16, v1

    move-object v13, v3

    move-wide/from16 v29, v4

    move-object/from16 v26, v6

    move-object/from16 v28, v7

    .line 24
    :try_start_15
    invoke-virtual/range {v28 .. v28}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_c

    .line 25
    :try_start_16
    invoke-virtual/range {v28 .. v28}, Ljava/io/FileOutputStream;->close()V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_b

    :try_start_17
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V

    .line 26
    invoke-virtual {v13}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-static {v1}, Lcom/lituty/megacraftpe/N;->j([B)Ljava/lang/String;

    move-result-object v7

    const-wide/16 v1, 0x16

    cmp-long v3, v20, v1

    if-ltz v3, :cond_12

    const-wide/16 v1, 0x0

    cmp-long v3, v29, v1

    if-ltz v3, :cond_13

    cmp-long v1, v29, v20

    if-nez v1, :cond_12

    goto :goto_8

    :cond_12
    move-object/from16 v9, v26

    goto/16 :goto_e

    :cond_13
    :goto_8
    invoke-virtual/range {p6 .. p6}, Ljava/lang/String;->isEmpty()Z

    move-result v1
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_17} :catch_2
    .catchall {:try_start_17 .. :try_end_17} :catchall_a

    if-nez v1, :cond_14

    :try_start_18
    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_2
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    if-eqz v0, :cond_12

    goto :goto_9

    :catchall_7
    move-exception v0

    move-object/from16 v2, v26

    goto/16 :goto_17

    :catch_2
    move-exception v0

    move-object/from16 v9, v26

    goto/16 :goto_15

    .line 27
    :cond_14
    :goto_9
    :try_start_19
    invoke-static {v14}, Lcom/lituty/megacraftpe/N;->t(Ljava/io/File;)V

    invoke-direct/range {p0 .. p4}, Lcom/lituty/megacraftpe/N;->e(JJ)Z

    move-result v0
    :try_end_19
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_19} :catch_2
    .catchall {:try_start_19 .. :try_end_19} :catchall_a

    if-nez v0, :cond_17

    .line 28
    invoke-virtual/range {v26 .. v26}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    move-object/from16 v9, v26

    if-ne v0, v9, :cond_15

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_15
    if-eqz v14, :cond_16

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_16
    return-void

    :cond_17
    move-object/from16 v9, v26

    .line 29
    :try_start_1a
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_19

    :cond_18
    move-object/from16 v2, v19

    goto :goto_b

    :cond_19
    new-instance v0, Ljava/io/IOException;

    move-object/from16 v2, v19

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_8
    move-exception v0

    :goto_a
    move-object v2, v9

    goto/16 :goto_17

    :catch_3
    move-exception v0

    goto/16 :goto_15

    :goto_b
    invoke-virtual {v14, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_1a} :catch_3
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    if-eqz v0, :cond_1a

    .line 30
    :try_start_1b
    invoke-direct {v8, v11}, Lcom/lituty/megacraftpe/N;->r(Ljava/io/File;)V

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    move-object v6, v11

    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->p(JJLjava/io/File;Ljava/lang/String;)V
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_1b} :catch_4
    .catchall {:try_start_1b .. :try_end_1b} :catchall_9

    .line 31
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-ne v0, v9, :cond_22

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    goto/16 :goto_16

    :catchall_9
    move-exception v0

    move-object v2, v9

    :goto_c
    const/4 v14, 0x0

    goto/16 :goto_17

    :catch_4
    move-exception v0

    :goto_d
    const/4 v14, 0x0

    goto/16 :goto_15

    .line 32
    :cond_1a
    :try_start_1c
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_a
    move-exception v0

    move-object/from16 v9, v26

    goto :goto_a

    .line 33
    :goto_e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "pack_checksum"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_1c .. :try_end_1c} :catch_3
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    :catchall_b
    move-exception v0

    move-object/from16 v9, v26

    goto/16 :goto_4

    :catchall_c
    move-exception v0

    move-object/from16 v9, v26

    :goto_f
    move-object v1, v0

    goto :goto_10

    :catchall_d
    move-exception v0

    move-object/from16 v16, v1

    move-object v9, v6

    move-object/from16 v28, v7

    goto :goto_f

    .line 34
    :goto_10
    :try_start_1d
    invoke-virtual/range {v28 .. v28}, Ljava/io/FileOutputStream;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_e

    goto :goto_11

    :catchall_e
    move-exception v0

    move-object v2, v0

    :try_start_1e
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_11
    throw v1
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_f

    :catchall_f
    move-exception v0

    goto/16 :goto_4

    :goto_12
    if-eqz v16, :cond_1b

    :try_start_1f
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_10

    goto :goto_13

    :catchall_10
    move-exception v0

    move-object v2, v0

    :try_start_20
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1b
    :goto_13
    throw v1

    :catchall_11
    move-exception v0

    move-object v9, v6

    goto :goto_a

    :cond_1c
    move-object v15, v2

    move-object v9, v6

    .line 35
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1d
    move-object v9, v6

    .line 36
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "pack_http_"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_20} :catch_3
    .catchall {:try_start_20 .. :try_end_20} :catchall_8

    :goto_14
    const/4 v5, 0x4

    .line 37
    const-string v6, "pack_redirects"

    if-ge v4, v5, :cond_1f

    :try_start_21
    const-string v5, "Location"

    invoke-virtual {v9, v5}, Ljava/net/URLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1e

    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v1, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/lituty/megacraftpe/N;->s(Ljava/lang/String;)Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    add-int/lit8 v4, v4, 0x1

    move-object v10, v2

    move-object v2, v9

    move-wide/from16 v12, v17

    move-wide/from16 v15, v24

    const/4 v7, 0x0

    const/4 v9, 0x0

    goto/16 :goto_2

    :cond_1e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1f
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_21
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_21} :catch_3
    .catchall {:try_start_21 .. :try_end_21} :catchall_8

    :catchall_12
    move-exception v0

    goto :goto_17

    :catch_5
    move-exception v0

    move-object v9, v2

    goto :goto_15

    :catchall_13
    move-exception v0

    const/4 v2, 0x0

    goto :goto_17

    :catch_6
    move-exception v0

    const/4 v9, 0x0

    goto :goto_15

    :catchall_14
    move-exception v0

    const/4 v2, 0x0

    goto/16 :goto_c

    :catch_7
    move-exception v0

    const/4 v9, 0x0

    goto/16 :goto_d

    .line 38
    :goto_15
    :try_start_22
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/lituty/megacraftpe/N;->h(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const/4 v7, 0x1

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-wide/from16 v4, p3

    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->i(JJLorg/json/JSONObject;Z)V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_8

    if-eqz v9, :cond_20

    .line 39
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_20
    iget-object v0, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-ne v0, v9, :cond_21

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_21
    if-eqz v14, :cond_22

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_22
    :goto_16
    return-void

    :goto_17
    if-eqz v2, :cond_23

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_23
    iget-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    if-ne v1, v2, :cond_24

    const/4 v1, 0x0

    iput-object v1, v8, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    :cond_24
    if-eqz v14, :cond_25

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_25
    goto :goto_19

    :goto_18
    throw v0

    :goto_19
    goto :goto_18
.end method

.method private static h(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "kind"

    .line 7
    .line 8
    const-string v2, "error"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "message"

    .line 15
    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    const-string v2, "pack_"

    .line 19
    .line 20
    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-eqz v2, :cond_0

    .line 25
    .line 26
    goto :goto_0

    .line 27
    :cond_0
    const-string p0, "pack_download"

    .line 28
    .line 29
    :goto_0
    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    return-object p0

    .line 34
    :catch_0
    new-instance p0, Lorg/json/JSONObject;

    .line 35
    .line 36
    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    .line 37
    .line 38
    .line 39
    return-object p0
.end method

.method private i(JJLorg/json/JSONObject;Z)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/lituty/megacraftpe/N;->e(JJ)Z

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
    :try_start_0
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
    if-eqz p6, :cond_1

    .line 20
    .line 21
    iget-object p1, p0, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 22
    .line 23
    invoke-virtual {p1}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 24
    .line 25
    .line 26
    :cond_1
    iget-object p1, p0, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 27
    .line 28
    invoke-virtual {p5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object p2

    .line 32
    invoke-virtual {p1, p2}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 33
    .line 34
    .line 35
    :catch_0
    return-void
.end method

.method private static j([B)Ljava/lang/String;
    .locals 6

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    array-length v1, p0

    .line 4
    mul-int/lit8 v1, v1, 0x2

    .line 5
    .line 6
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 7
    .line 8
    .line 9
    array-length v1, p0

    .line 10
    const/4 v2, 0x0

    .line 11
    :goto_0
    if-ge v2, v1, :cond_0

    .line 12
    .line 13
    aget-byte v3, p0, v2

    .line 14
    .line 15
    and-int/lit16 v4, v3, 0xff

    .line 16
    .line 17
    shr-int/lit8 v4, v4, 0x4

    .line 18
    .line 19
    const-string v5, "0123456789abcdef"

    .line 20
    .line 21
    invoke-virtual {v5, v4}, Ljava/lang/String;->charAt(I)C

    .line 22
    .line 23
    .line 24
    move-result v4

    .line 25
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26
    .line 27
    .line 28
    and-int/lit8 v3, v3, 0xf

    .line 29
    .line 30
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    .line 31
    .line 32
    .line 33
    move-result v3

    .line 34
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 35
    .line 36
    .line 37
    add-int/lit8 v2, v2, 0x1

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    return-object p0
.end method

.method private static synthetic k(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-Java-pack"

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

.method private synthetic l(JJLjava/lang/String;Ljava/lang/String;)V
    .locals 8

    .line 1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 2
    .line 3
    invoke-virtual {p6, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v7

    .line 7
    move-object v1, p0

    .line 8
    move-wide v2, p1

    .line 9
    move-wide v4, p3

    .line 10
    move-object v6, p5

    .line 11
    invoke-direct/range {v1 .. v7}, Lcom/lituty/megacraftpe/N;->g(JJLjava/lang/String;Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    return-void
.end method

.method private static synthetic m(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    .line 1
    const-string p0, ".zip"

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

.method private static synthetic n(Ljava/io/File;Ljava/io/File;)I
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

.method private p(JJLjava/io/File;Ljava/lang/String;)V
    .locals 11

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "kind"

    .line 7
    .line 8
    const-string v2, "ready"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object v1

    .line 18
    const-string v2, "path"

    .line 19
    .line 20
    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 21
    .line 22
    .line 23
    move-result-object v0

    .line 24
    const-string v1, "sha1"

    .line 25
    .line 26
    move-object/from16 v2, p6

    .line 27
    .line 28
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 29
    .line 30
    .line 31
    move-result-object v0

    .line 32
    const-string v1, "size"

    .line 33
    .line 34
    invoke-virtual/range {p5 .. p5}, Ljava/io/File;->length()J

    .line 35
    .line 36
    .line 37
    move-result-wide v2

    .line 38
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 39
    .line 40
    .line 41
    move-result-object v9

    .line 42
    const/4 v10, 0x1

    .line 43
    move-object v4, p0

    .line 44
    move-wide v5, p1

    .line 45
    move-wide v7, p3

    .line 46
    invoke-direct/range {v4 .. v10}, Lcom/lituty/megacraftpe/N;->i(JJLorg/json/JSONObject;Z)V

    .line 47
    .line 48
    .line 49
    return-void
.end method

.method private r(Ljava/io/File;)V
    .locals 10

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/N;->a:Ljava/io/File;

    .line 2
    .line 3
    new-instance v1, Lcom/lituty/megacraftpe/K;

    .line 4
    .line 5
    invoke-direct {v1}, Lcom/lituty/megacraftpe/K;-><init>()V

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
    new-instance v1, Lcom/lituty/megacraftpe/L;

    .line 16
    .line 17
    invoke-direct {v1}, Lcom/lituty/megacraftpe/L;-><init>()V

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
    array-length v5, v0

    .line 42
    :goto_1
    if-ge v2, v5, :cond_4

    .line 43
    .line 44
    aget-object v6, v0, v2

    .line 45
    .line 46
    invoke-virtual {v6, p1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 47
    .line 48
    .line 49
    move-result v7

    .line 50
    if-nez v7, :cond_3

    .line 51
    .line 52
    const-wide/32 v7, 0x4000000

    .line 53
    .line 54
    .line 55
    cmp-long v9, v3, v7

    .line 56
    .line 57
    if-gtz v9, :cond_2

    .line 58
    .line 59
    const/16 v7, 0x10

    .line 60
    .line 61
    if-le v1, v7, :cond_3

    .line 62
    .line 63
    :cond_2
    invoke-virtual {v6}, Ljava/io/File;->length()J

    .line 64
    .line 65
    .line 66
    move-result-wide v7

    .line 67
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 68
    .line 69
    .line 70
    move-result v6

    .line 71
    if-eqz v6, :cond_3

    .line 72
    .line 73
    sub-long/2addr v3, v7

    .line 74
    add-int/lit8 v1, v1, -0x1

    .line 75
    .line 76
    :cond_3
    add-int/lit8 v2, v2, 0x1

    .line 77
    .line 78
    goto :goto_1

    .line 79
    :cond_4
    return-void
.end method

.method static s(Ljava/lang/String;)Ljava/net/URL;
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/16 v1, 0x800

    .line 6
    .line 7
    const-string v2, "pack_url"

    .line 8
    .line 9
    if-gt v0, v1, :cond_1

    .line 10
    .line 11
    const/16 v0, 0x5c

    .line 12
    .line 13
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-gez v0, :cond_1

    .line 18
    .line 19
    const/16 v0, 0xd

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-gez v0, :cond_1

    .line 26
    .line 27
    const/16 v0, 0xa

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-gez v0, :cond_1

    .line 34
    .line 35
    new-instance v0, Ljava/net/URI;

    .line 36
    .line 37
    invoke-direct {v0, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-virtual {v0}, Ljava/net/URI;->toURL()Ljava/net/URL;

    .line 41
    .line 42
    .line 43
    move-result-object p0

    .line 44
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v0

    .line 48
    const-string v1, "https"

    .line 49
    .line 50
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 51
    .line 52
    .line 53
    move-result v0

    .line 54
    if-eqz v0, :cond_0

    .line 55
    .line 56
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    .line 57
    .line 58
    .line 59
    move-result-object v0

    .line 60
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-nez v0, :cond_0

    .line 65
    .line 66
    invoke-virtual {p0}, Ljava/net/URL;->getUserInfo()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    if-nez v0, :cond_0

    .line 71
    .line 72
    invoke-virtual {p0}, Ljava/net/URL;->getRef()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v0

    .line 76
    if-nez v0, :cond_0

    .line 77
    .line 78
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    .line 79
    .line 80
    .line 81
    move-result v0

    .line 82
    if-eqz v0, :cond_0

    .line 83
    .line 84
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    .line 85
    .line 86
    .line 87
    move-result v0

    .line 88
    const v1, 0xffff

    .line 89
    .line 90
    .line 91
    if-gt v0, v1, :cond_0

    .line 92
    .line 93
    return-object p0

    .line 94
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 95
    .line 96
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 97
    .line 98
    .line 99
    throw p0

    .line 100
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 101
    .line 102
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 103
    .line 104
    .line 105
    throw p0
.end method

.method static t(Ljava/io/File;)V
    .locals 10

    .line 1
    new-instance v0, Ljava/util/zip/ZipFile;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->size()I

    .line 7
    .line 8
    .line 9
    move-result p0

    .line 10
    const/4 v1, 0x1

    .line 11
    if-lt p0, v1, :cond_2

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->size()I

    .line 14
    .line 15
    .line 16
    move-result p0

    .line 17
    const/16 v1, 0x4000

    .line 18
    .line 19
    if-gt p0, v1, :cond_2

    .line 20
    .line 21
    const-string p0, "pack.mcmeta"

    .line 22
    .line 23
    invoke-virtual {v0, p0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_2

    .line 28
    .line 29
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    const-wide/16 v1, 0x0

    .line 34
    .line 35
    move-wide v3, v1

    .line 36
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 37
    .line 38
    .line 39
    move-result v5

    .line 40
    if-eqz v5, :cond_1

    .line 41
    .line 42
    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 43
    .line 44
    .line 45
    move-result-object v5

    .line 46
    check-cast v5, Ljava/util/zip/ZipEntry;

    .line 47
    .line 48
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 49
    .line 50
    .line 51
    move-result-wide v5

    .line 52
    cmp-long v7, v5, v1

    .line 53
    .line 54
    if-ltz v7, :cond_0

    .line 55
    .line 56
    const-wide/32 v7, 0x800000

    .line 57
    .line 58
    .line 59
    cmp-long v9, v5, v7

    .line 60
    .line 61
    if-gtz v9, :cond_0

    .line 62
    .line 63
    const-wide/32 v7, 0x8000000

    .line 64
    .line 65
    .line 66
    sub-long/2addr v7, v5

    .line 67
    cmp-long v9, v3, v7

    .line 68
    .line 69
    if-gtz v9, :cond_0

    .line 70
    .line 71
    add-long/2addr v3, v5

    .line 72
    goto :goto_0

    .line 73
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 74
    .line 75
    const-string v1, "pack_expanded_limit"

    .line 76
    .line 77
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    throw p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 81
    :catchall_0
    move-exception p0

    .line 82
    goto :goto_1

    .line 83
    :cond_1
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    .line 84
    .line 85
    .line 86
    return-void

    .line 87
    :cond_2
    :try_start_1
    new-instance p0, Ljava/io/IOException;

    .line 88
    .line 89
    const-string v1, "pack_archive"

    .line 90
    .line 91
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 92
    .line 93
    .line 94
    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 95
    :goto_1
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 96
    .line 97
    .line 98
    goto :goto_2

    .line 99
    :catchall_1
    move-exception v0

    .line 100
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 101
    .line 102
    .line 103
    :goto_2
    goto :goto_4

    .line 104
    :goto_3
    throw p0

    .line 105
    :goto_4
    goto :goto_3
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 3

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/N;->f:Z

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    iput-wide v1, p0, Lcom/lituty/megacraftpe/N;->e:J

    .line 8
    .line 9
    iget-object v1, p0, Lcom/lituty/megacraftpe/N;->h:Ljava/util/concurrent/Future;

    .line 10
    .line 11
    if-eqz v1, :cond_0

    .line 12
    .line 13
    invoke-interface {v1, v0}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 14
    .line 15
    .line 16
    goto :goto_0

    .line 17
    :catchall_0
    move-exception v0

    .line 18
    goto :goto_1

    .line 19
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    .line 20
    .line 21
    if-eqz v0, :cond_1

    .line 22
    .line 23
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 24
    .line 25
    .line 26
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/N;->b:Ljava/util/concurrent/ExecutorService;

    .line 27
    .line 28
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 29
    .line 30
    .line 31
    iget-object v0, p0, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 32
    .line 33
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    .line 36
    monitor-exit p0

    .line 37
    return-void

    .line 38
    :goto_1
    monitor-exit p0

    .line 39
    throw v0
.end method

.method o()[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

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

.method declared-synchronized q(JJLjava/lang/String;Ljava/lang/String;)Z
    .locals 14

    .line 1
    move-object v9, p0

    .line 2
    move-wide v3, p1

    .line 3
    move-wide/from16 v5, p3

    .line 4
    .line 5
    move-object/from16 v0, p6

    .line 6
    .line 7
    monitor-enter p0

    .line 8
    :try_start_0
    iget-boolean v1, v9, Lcom/lituty/megacraftpe/N;->f:Z

    .line 9
    .line 10
    const/4 v10, 0x0

    .line 11
    if-nez v1, :cond_7

    .line 12
    .line 13
    iget-wide v1, v9, Lcom/lituty/megacraftpe/N;->d:J

    .line 14
    .line 15
    cmp-long v7, v3, v1

    .line 16
    .line 17
    if-ltz v7, :cond_7

    .line 18
    .line 19
    if-eqz p5, :cond_7

    .line 20
    .line 21
    if-nez v0, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-wide v1, v9, Lcom/lituty/megacraftpe/N;->d:J

    .line 25
    .line 26
    const-wide/16 v7, 0x0

    .line 27
    .line 28
    const/4 v11, 0x1

    .line 29
    cmp-long v12, v3, v1

    .line 30
    .line 31
    if-nez v12, :cond_1

    .line 32
    .line 33
    iget-wide v1, v9, Lcom/lituty/megacraftpe/N;->e:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 34
    .line 35
    cmp-long v12, v5, v1

    .line 36
    .line 37
    if-nez v12, :cond_1

    .line 38
    .line 39
    cmp-long v1, v5, v7

    .line 40
    .line 41
    if-eqz v1, :cond_1

    .line 42
    .line 43
    monitor-exit p0

    .line 44
    return v11

    .line 45
    :catchall_0
    move-exception v0

    .line 46
    goto :goto_2

    .line 47
    :cond_1
    :try_start_1
    iput-wide v3, v9, Lcom/lituty/megacraftpe/N;->d:J

    .line 48
    .line 49
    iput-wide v5, v9, Lcom/lituty/megacraftpe/N;->e:J

    .line 50
    .line 51
    iget-object v1, v9, Lcom/lituty/megacraftpe/N;->c:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 52
    .line 53
    invoke-virtual {v1}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 54
    .line 55
    .line 56
    iget-object v1, v9, Lcom/lituty/megacraftpe/N;->h:Ljava/util/concurrent/Future;

    .line 57
    .line 58
    if-eqz v1, :cond_2

    .line 59
    .line 60
    invoke-interface {v1, v11}, Ljava/util/concurrent/Future;->cancel(Z)Z

    .line 61
    .line 62
    .line 63
    :cond_2
    iget-object v1, v9, Lcom/lituty/megacraftpe/N;->g:Ljava/net/HttpURLConnection;

    .line 64
    .line 65
    if-eqz v1, :cond_3

    .line 66
    .line 67
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    .line 69
    .line 70
    :cond_3
    cmp-long v1, v5, v7

    .line 71
    .line 72
    if-nez v1, :cond_4

    .line 73
    .line 74
    monitor-exit p0

    .line 75
    return v11

    .line 76
    :cond_4
    :try_start_2
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->length()I

    .line 77
    .line 78
    .line 79
    move-result v1

    .line 80
    const/16 v2, 0x800

    .line 81
    .line 82
    if-gt v1, v2, :cond_6

    .line 83
    .line 84
    const-string v1, "(?i)[a-f0-9]{40}|"

    .line 85
    .line 86
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 87
    .line 88
    .line 89
    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    if-nez v1, :cond_5

    .line 91
    .line 92
    goto :goto_0

    .line 93
    :cond_5
    :try_start_3
    iget-object v12, v9, Lcom/lituty/megacraftpe/N;->b:Ljava/util/concurrent/ExecutorService;

    .line 94
    .line 95
    new-instance v13, Lcom/lituty/megacraftpe/J;

    .line 96
    .line 97
    move-object v1, v13

    .line 98
    move-object v2, p0

    .line 99
    move-wide v3, p1

    .line 100
    move-wide/from16 v5, p3

    .line 101
    .line 102
    move-object/from16 v7, p5

    .line 103
    .line 104
    move-object/from16 v8, p6

    .line 105
    .line 106
    invoke-direct/range {v1 .. v8}, Lcom/lituty/megacraftpe/J;-><init>(Lcom/lituty/megacraftpe/N;JJLjava/lang/String;Ljava/lang/String;)V

    .line 107
    .line 108
    .line 109
    invoke-interface {v12, v13}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    .line 110
    .line 111
    .line 112
    move-result-object v0

    .line 113
    iput-object v0, v9, Lcom/lituty/megacraftpe/N;->h:Ljava/util/concurrent/Future;
    :try_end_3
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 114
    .line 115
    monitor-exit p0

    .line 116
    return v11

    .line 117
    :catch_0
    monitor-exit p0

    .line 118
    return v10

    .line 119
    :cond_6
    :goto_0
    monitor-exit p0

    .line 120
    return v10

    .line 121
    :cond_7
    :goto_1
    monitor-exit p0

    .line 122
    return v10

    .line 123
    :goto_2
    monitor-exit p0

    .line 124
    throw v0
.end method
