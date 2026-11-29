.class final Lcom/lituty/megacraftpe/d0;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/io/File;

    .line 5
    .line 6
    const-string v1, "community-mods"

    .line 7
    .line 8
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 12
    .line 13
    return-void
.end method

.method public static synthetic a(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 0

    .line 1
    invoke-static {p0, p1}, Lcom/lituty/megacraftpe/d0;->o(Lorg/json/JSONObject;Lorg/json/JSONObject;)I

    .line 2
    .line 3
    .line 4
    move-result p0

    .line 5
    return p0
.end method

.method private b(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    const-string v0, "runtime_available"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    const-string v0, "runtime_id"

    .line 11
    .line 12
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    .line 17
    .line 18
    .line 19
    move-result v0

    .line 20
    if-eqz v0, :cond_1

    .line 21
    .line 22
    return-void

    .line 23
    :cond_1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/d0;->c()Lorg/json/JSONObject;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    invoke-virtual {v0, p2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 28
    .line 29
    .line 30
    new-instance p1, Ljava/io/File;

    .line 31
    .line 32
    iget-object p2, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 33
    .line 34
    const-string v1, "active.json"

    .line 35
    .line 36
    invoke-direct {p1, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 37
    .line 38
    .line 39
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object p2

    .line 43
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 44
    .line 45
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V

    .line 50
    .line 51
    .line 52
    return-void
.end method

.method private c()Lorg/json/JSONObject;
    .locals 3

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    iget-object v1, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 4
    .line 5
    const-string v2, "active.json"

    .line 6
    .line 7
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 11
    .line 12
    .line 13
    move-result v1

    .line 14
    if-nez v1, :cond_0

    .line 15
    .line 16
    new-instance v0, Lorg/json/JSONObject;

    .line 17
    .line 18
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 19
    .line 20
    .line 21
    return-object v0

    .line 22
    :cond_0
    :try_start_0
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->n(Ljava/io/File;)Lorg/json/JSONObject;

    .line 23
    .line 24
    .line 25
    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    return-object v0

    .line 27
    :catch_0
    move-exception v0

    .line 28
    new-instance v1, Ljava/io/IOException;

    .line 29
    .line 30
    const-string v2, "active_index"

    .line 31
    .line 32
    invoke-direct {v1, v2, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 33
    .line 34
    .line 35
    throw v1
.end method

.method private static e(Ljava/io/File;[B)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "storage"

    .line 10
    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 21
    .line 22
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0

    .line 26
    :cond_1
    :goto_0
    const-string v1, "mod-"

    .line 27
    .line 28
    const-string v3, ".part"

    .line 29
    .line 30
    invoke-static {v1, v3, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    :try_start_0
    new-instance v1, Ljava/io/FileOutputStream;

    .line 35
    .line 36
    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 37
    .line 38
    .line 39
    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 43
    .line 44
    .line 45
    move-result-object p1

    .line 46
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 47
    .line 48
    .line 49
    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 50
    .line 51
    .line 52
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 53
    .line 54
    .line 55
    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 56
    if-eqz p0, :cond_2

    .line 57
    .line 58
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 59
    .line 60
    .line 61
    return-void

    .line 62
    :cond_2
    :try_start_3
    new-instance p0, Ljava/io/IOException;

    .line 63
    .line 64
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 68
    :catchall_0
    move-exception p0

    .line 69
    goto :goto_2

    .line 70
    :catchall_1
    move-exception p0

    .line 71
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 72
    .line 73
    .line 74
    goto :goto_1

    .line 75
    :catchall_2
    move-exception p1

    .line 76
    :try_start_5
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 77
    .line 78
    .line 79
    :goto_1
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 80
    :goto_2
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 81
    .line 82
    .line 83
    throw p0
.end method

.method private static f(Ljava/lang/String;)Z
    .locals 9

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x0

    .line 5
    const/4 v4, 0x0

    .line 6
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 7
    .line 8
    .line 9
    move-result v5

    .line 10
    const/4 v6, 0x1

    .line 11
    if-ge v1, v5, :cond_8

    .line 12
    .line 13
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 14
    .line 15
    .line 16
    move-result v5

    .line 17
    const/16 v7, 0x22

    .line 18
    .line 19
    if-eqz v3, :cond_2

    .line 20
    .line 21
    if-eqz v4, :cond_0

    .line 22
    .line 23
    const/4 v4, 0x0

    .line 24
    goto :goto_2

    .line 25
    :cond_0
    const/16 v8, 0x5c

    .line 26
    .line 27
    if-ne v5, v8, :cond_1

    .line 28
    .line 29
    const/4 v4, 0x1

    .line 30
    goto :goto_2

    .line 31
    :cond_1
    if-ne v5, v7, :cond_7

    .line 32
    .line 33
    const/4 v3, 0x0

    .line 34
    goto :goto_2

    .line 35
    :cond_2
    if-ne v5, v7, :cond_3

    .line 36
    .line 37
    const/4 v3, 0x1

    .line 38
    goto :goto_2

    .line 39
    :cond_3
    const/16 v6, 0x5b

    .line 40
    .line 41
    if-eq v5, v6, :cond_6

    .line 42
    .line 43
    const/16 v6, 0x7b

    .line 44
    .line 45
    if-ne v5, v6, :cond_4

    .line 46
    .line 47
    goto :goto_1

    .line 48
    :cond_4
    const/16 v6, 0x5d

    .line 49
    .line 50
    if-eq v5, v6, :cond_5

    .line 51
    .line 52
    const/16 v6, 0x7d

    .line 53
    .line 54
    if-ne v5, v6, :cond_7

    .line 55
    .line 56
    :cond_5
    add-int/lit8 v2, v2, -0x1

    .line 57
    .line 58
    if-gez v2, :cond_7

    .line 59
    .line 60
    return v0

    .line 61
    :cond_6
    :goto_1
    add-int/lit8 v2, v2, 0x1

    .line 62
    .line 63
    const/16 v5, 0x18

    .line 64
    .line 65
    if-le v2, v5, :cond_7

    .line 66
    .line 67
    return v0

    .line 68
    :cond_7
    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 69
    .line 70
    goto :goto_0

    .line 71
    :cond_8
    if-nez v2, :cond_9

    .line 72
    .line 73
    if-nez v3, :cond_9

    .line 74
    .line 75
    const/4 v0, 0x1

    .line 76
    :cond_9
    return v0
.end method

.method private static g(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/io/File;)V
    .locals 11

    .line 1
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    .line 6
    .line 7
    .line 8
    move-result v1

    .line 9
    const-string v2, "storage"

    .line 10
    .line 11
    if-nez v1, :cond_1

    .line 12
    .line 13
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 14
    .line 15
    .line 16
    move-result v1

    .line 17
    if-eqz v1, :cond_0

    .line 18
    .line 19
    goto :goto_0

    .line 20
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 21
    .line 22
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p0

    .line 26
    :cond_1
    :goto_0
    const-string v1, "asset-"

    .line 27
    .line 28
    const-string v3, ".part"

    .line 29
    .line 30
    invoke-static {v1, v3, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    :try_start_0
    invoke-virtual {p0, p1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 35
    .line 36
    .line 37
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 38
    :try_start_1
    new-instance v1, Ljava/io/FileOutputStream;

    .line 39
    .line 40
    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 41
    .line 42
    .line 43
    const/16 v3, 0x4000

    .line 44
    .line 45
    :try_start_2
    new-array v3, v3, [B

    .line 46
    .line 47
    const-wide/16 v4, 0x0

    .line 48
    .line 49
    :goto_1
    invoke-virtual {p0, v3}, Ljava/io/InputStream;->read([B)I

    .line 50
    .line 51
    .line 52
    move-result v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 53
    const/4 v7, -0x1

    .line 54
    const-string v8, "resource_size"

    .line 55
    .line 56
    if-eq v6, v7, :cond_4

    .line 57
    .line 58
    :try_start_3
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 59
    .line 60
    .line 61
    move-result-object v7

    .line 62
    invoke-virtual {v7}, Ljava/lang/Thread;->isInterrupted()Z

    .line 63
    .line 64
    .line 65
    move-result v7

    .line 66
    if-nez v7, :cond_3

    .line 67
    .line 68
    int-to-long v9, v6

    .line 69
    add-long/2addr v4, v9

    .line 70
    const-wide/32 v9, 0x2000000

    .line 71
    .line 72
    .line 73
    cmp-long v7, v4, v9

    .line 74
    .line 75
    if-gtz v7, :cond_2

    .line 76
    .line 77
    const/4 v7, 0x0

    .line 78
    invoke-virtual {v1, v3, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V

    .line 79
    .line 80
    .line 81
    goto :goto_1

    .line 82
    :catchall_0
    move-exception p1

    .line 83
    goto :goto_2

    .line 84
    :cond_2
    new-instance p1, Ljava/io/IOException;

    .line 85
    .line 86
    invoke-direct {p1, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 87
    .line 88
    .line 89
    throw p1

    .line 90
    :cond_3
    new-instance p1, Ljava/io/InterruptedIOException;

    .line 91
    .line 92
    invoke-direct {p1}, Ljava/io/InterruptedIOException;-><init>()V

    .line 93
    .line 94
    .line 95
    throw p1

    .line 96
    :cond_4
    invoke-virtual {p1}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 97
    .line 98
    .line 99
    move-result-wide v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 100
    cmp-long p1, v4, v6

    .line 101
    .line 102
    if-nez p1, :cond_6

    .line 103
    .line 104
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 105
    .line 106
    .line 107
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 108
    .line 109
    .line 110
    invoke-virtual {v0, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 111
    .line 112
    .line 113
    move-result p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 114
    if-eqz p0, :cond_5

    .line 115
    .line 116
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :cond_5
    :try_start_6
    new-instance p0, Ljava/io/IOException;

    .line 121
    .line 122
    invoke-direct {p0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 123
    .line 124
    .line 125
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 126
    :catchall_1
    move-exception p0

    .line 127
    goto :goto_6

    .line 128
    :catchall_2
    move-exception p1

    .line 129
    goto :goto_4

    .line 130
    :cond_6
    :try_start_7
    new-instance p1, Ljava/io/IOException;

    .line 131
    .line 132
    invoke-direct {p1, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 133
    .line 134
    .line 135
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 136
    :goto_2
    :try_start_8
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 137
    .line 138
    .line 139
    goto :goto_3

    .line 140
    :catchall_3
    move-exception p2

    .line 141
    :try_start_9
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 142
    .line 143
    .line 144
    :goto_3
    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 145
    :goto_4
    if-eqz p0, :cond_7

    .line 146
    .line 147
    :try_start_a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 148
    .line 149
    .line 150
    goto :goto_5

    .line 151
    :catchall_4
    move-exception p0

    .line 152
    :try_start_b
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 153
    .line 154
    .line 155
    :cond_7
    :goto_5
    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 156
    :goto_6
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 157
    .line 158
    .line 159
    goto :goto_8

    .line 160
    :goto_7
    throw p0

    .line 161
    :goto_8
    goto :goto_7
.end method

.method private h(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 9

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    const-string v1, "runtime_id"

    .line 11
    .line 12
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 13
    .line 14
    .line 15
    move-result-object p2

    .line 16
    invoke-static {p1, p2}, Lcom/lituty/megacraftpe/D0;->a(Ljava/lang/String;Ljava/lang/String;)Z

    .line 17
    .line 18
    .line 19
    move-result p2

    .line 20
    const-string v1, "author"

    .line 21
    .line 22
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object v2

    .line 26
    const-string v3, ".publisher.json"

    .line 27
    .line 28
    invoke-direct {p0, p1, v3}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 29
    .line 30
    .line 31
    move-result-object v3

    .line 32
    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    .line 33
    .line 34
    .line 35
    move-result v4

    .line 36
    const-string v5, "official"

    .line 37
    .line 38
    const-string v6, "MegaCraft"

    .line 39
    .line 40
    const-string v7, "publisher"

    .line 41
    .line 42
    const-string v8, ""

    .line 43
    .line 44
    if-eqz v4, :cond_2

    .line 45
    .line 46
    invoke-static {v3}, Lcom/lituty/megacraftpe/d0;->n(Ljava/io/File;)Lorg/json/JSONObject;

    .line 47
    .line 48
    .line 49
    move-result-object v3

    .line 50
    const-string v4, "sha256"

    .line 51
    .line 52
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 53
    .line 54
    .line 55
    move-result-object v4

    .line 56
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 57
    .line 58
    .line 59
    move-result p1

    .line 60
    if-eqz p1, :cond_2

    .line 61
    .line 62
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    const-string v4, "[A-Za-z0-9_]{3,24}"

    .line 67
    .line 68
    invoke-virtual {p1, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 69
    .line 70
    .line 71
    move-result p1

    .line 72
    if-eqz p1, :cond_2

    .line 73
    .line 74
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 75
    .line 76
    .line 77
    move-result-object p1

    .line 78
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 79
    .line 80
    .line 81
    move-result v2

    .line 82
    if-eqz v2, :cond_0

    .line 83
    .line 84
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 85
    .line 86
    .line 87
    move-result-object v2

    .line 88
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 89
    .line 90
    .line 91
    move-result v2

    .line 92
    if-eqz v2, :cond_0

    .line 93
    .line 94
    const/4 v2, 0x1

    .line 95
    goto :goto_0

    .line 96
    :cond_0
    const/4 v2, 0x0

    .line 97
    :goto_0
    or-int/2addr p2, v2

    .line 98
    if-eqz p2, :cond_1

    .line 99
    .line 100
    move-object v2, v6

    .line 101
    goto :goto_1

    .line 102
    :cond_1
    move-object v2, p1

    .line 103
    goto :goto_1

    .line 104
    :cond_2
    move-object p1, v8

    .line 105
    :goto_1
    if-eqz p2, :cond_3

    .line 106
    .line 107
    goto :goto_2

    .line 108
    :cond_3
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    if-eqz v3, :cond_4

    .line 113
    .line 114
    invoke-static {v2}, Lcom/lituty/megacraftpe/D0;->b(Ljava/lang/String;)Z

    .line 115
    .line 116
    .line 117
    move-result v3

    .line 118
    if-eqz v3, :cond_4

    .line 119
    .line 120
    move-object v6, v8

    .line 121
    goto :goto_2

    .line 122
    :cond_4
    move-object v6, v2

    .line 123
    :goto_2
    invoke-virtual {v0, v1, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 124
    .line 125
    .line 126
    move-result-object v0

    .line 127
    invoke-virtual {v0, v7, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    .line 129
    .line 130
    move-result-object p1

    .line 131
    invoke-virtual {p1, v5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    return-object p1
.end method

.method private static i(Ljava/io/File;)V
    .locals 4

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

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
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    array-length v1, v0

    .line 15
    const/4 v2, 0x0

    .line 16
    :goto_0
    if-ge v2, v1, :cond_1

    .line 17
    .line 18
    aget-object v3, v0, v2

    .line 19
    .line 20
    invoke-static {v3}, Lcom/lituty/megacraftpe/d0;->i(Ljava/io/File;)V

    .line 21
    .line 22
    .line 23
    add-int/lit8 v2, v2, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 27
    .line 28
    .line 29
    move-result p0

    .line 30
    if-eqz p0, :cond_2

    .line 31
    .line 32
    return-void

    .line 33
    :cond_2
    new-instance p0, Ljava/io/IOException;

    .line 34
    .line 35
    const-string v0, "storage"

    .line 36
    .line 37
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    goto :goto_2

    .line 41
    :goto_1
    throw p0

    .line 42
    :goto_2
    goto :goto_1
.end method

.method private k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 1
    if-eqz p1, :cond_0

    .line 2
    .line 3
    const-string v0, "[a-f0-9]{64}"

    .line 4
    .line 5
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result v0

    .line 9
    if-eqz v0, :cond_0

    .line 10
    .line 11
    new-instance v0, Ljava/io/File;

    .line 12
    .line 13
    iget-object v1, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 14
    .line 15
    new-instance v2, Ljava/lang/StringBuilder;

    .line 16
    .line 17
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 18
    .line 19
    .line 20
    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 21
    .line 22
    .line 23
    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 24
    .line 25
    .line 26
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object p1

    .line 30
    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    return-object v0

    .line 34
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 35
    .line 36
    const-string p2, "id"

    .line 37
    .line 38
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 39
    .line 40
    .line 41
    throw p1
.end method

.method private static l([B)Ljava/lang/String;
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
    array-length v2, p0

    .line 8
    const/4 v3, 0x0

    .line 9
    const/4 v4, 0x0

    .line 10
    :goto_0
    if-ge v4, v2, :cond_0

    .line 11
    .line 12
    aget-byte v5, p0, v4

    .line 13
    .line 14
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 15
    .line 16
    and-int/lit16 v5, v5, 0xff

    .line 17
    .line 18
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 19
    .line 20
    .line 21
    move-result-object v5

    .line 22
    new-array v7, v0, [Ljava/lang/Object;

    .line 23
    .line 24
    aput-object v5, v7, v3

    .line 25
    .line 26
    const-string v5, "%02x"

    .line 27
    .line 28
    invoke-static {v6, v5, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    .line 29
    .line 30
    .line 31
    move-result-object v5

    .line 32
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    add-int/2addr v4, v0

    .line 36
    goto :goto_0

    .line 37
    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method private static n(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 4

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 4
    .line 5
    .line 6
    :try_start_0
    new-instance p0, Lorg/json/JSONObject;

    .line 7
    .line 8
    new-instance v1, Ljava/lang/String;

    .line 9
    .line 10
    const/high16 v2, 0x80000

    .line 11
    .line 12
    invoke-static {v0, v2}, Lcom/lituty/megacraftpe/d0;->t(Ljava/io/InputStream;I)[B

    .line 13
    .line 14
    .line 15
    move-result-object v2

    .line 16
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 17
    .line 18
    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 19
    .line 20
    .line 21
    invoke-direct {p0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 22
    .line 23
    .line 24
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 25
    .line 26
    .line 27
    return-object p0

    .line 28
    :catchall_0
    move-exception p0

    .line 29
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 30
    .line 31
    .line 32
    goto :goto_0

    .line 33
    :catchall_1
    move-exception v0

    .line 34
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    :goto_0
    throw p0
.end method

.method private static synthetic o(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 3

    .line 1
    const-string v0, "imported_at"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 4
    .line 5
    .line 6
    move-result-wide v1

    .line 7
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    .line 8
    .line 9
    .line 10
    move-result-wide p0

    .line 11
    invoke-static {v1, v2, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    return p0
.end method

.method private static q([B)Z
    .locals 13

    .line 1
    array-length v0, p0

    .line 2
    const/16 v1, 0x21

    .line 3
    .line 4
    const/4 v2, 0x0

    .line 5
    if-lt v0, v1, :cond_3

    .line 6
    .line 7
    aget-byte v0, p0, v2

    .line 8
    .line 9
    const/16 v1, -0x77

    .line 10
    .line 11
    if-ne v0, v1, :cond_3

    .line 12
    .line 13
    const/4 v0, 0x1

    .line 14
    aget-byte v1, p0, v0

    .line 15
    .line 16
    const/16 v3, 0x50

    .line 17
    .line 18
    if-ne v1, v3, :cond_3

    .line 19
    .line 20
    const/4 v1, 0x2

    .line 21
    aget-byte v1, p0, v1

    .line 22
    .line 23
    const/16 v3, 0x4e

    .line 24
    .line 25
    if-ne v1, v3, :cond_3

    .line 26
    .line 27
    const/4 v1, 0x3

    .line 28
    aget-byte v1, p0, v1

    .line 29
    .line 30
    const/16 v3, 0x47

    .line 31
    .line 32
    if-ne v1, v3, :cond_3

    .line 33
    .line 34
    const/4 v1, 0x4

    .line 35
    aget-byte v1, p0, v1

    .line 36
    .line 37
    const/16 v3, 0xd

    .line 38
    .line 39
    if-ne v1, v3, :cond_3

    .line 40
    .line 41
    const/4 v1, 0x5

    .line 42
    aget-byte v1, p0, v1

    .line 43
    .line 44
    const/16 v4, 0xa

    .line 45
    .line 46
    if-ne v1, v4, :cond_3

    .line 47
    .line 48
    const/4 v1, 0x6

    .line 49
    aget-byte v1, p0, v1

    .line 50
    .line 51
    const/16 v5, 0x1a

    .line 52
    .line 53
    if-ne v1, v5, :cond_3

    .line 54
    .line 55
    const/4 v1, 0x7

    .line 56
    aget-byte v1, p0, v1

    .line 57
    .line 58
    if-ne v1, v4, :cond_3

    .line 59
    .line 60
    const/16 v1, 0xc

    .line 61
    .line 62
    aget-byte v1, p0, v1

    .line 63
    .line 64
    const/16 v4, 0x49

    .line 65
    .line 66
    if-ne v1, v4, :cond_3

    .line 67
    .line 68
    aget-byte v1, p0, v3

    .line 69
    .line 70
    const/16 v3, 0x48

    .line 71
    .line 72
    if-ne v1, v3, :cond_3

    .line 73
    .line 74
    const/16 v1, 0xe

    .line 75
    .line 76
    aget-byte v1, p0, v1

    .line 77
    .line 78
    const/16 v3, 0x44

    .line 79
    .line 80
    if-ne v1, v3, :cond_3

    .line 81
    .line 82
    const/16 v1, 0xf

    .line 83
    .line 84
    aget-byte v1, p0, v1

    .line 85
    .line 86
    const/16 v3, 0x52

    .line 87
    .line 88
    if-eq v1, v3, :cond_0

    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_0
    const-wide/16 v3, 0x0

    .line 92
    .line 93
    const/16 v1, 0x10

    .line 94
    .line 95
    move-wide v5, v3

    .line 96
    :goto_0
    const/16 v7, 0x8

    .line 97
    .line 98
    const/16 v8, 0x14

    .line 99
    .line 100
    if-ge v1, v8, :cond_1

    .line 101
    .line 102
    shl-long/2addr v5, v7

    .line 103
    aget-byte v7, p0, v1

    .line 104
    .line 105
    and-int/lit16 v7, v7, 0xff

    .line 106
    .line 107
    int-to-long v7, v7

    .line 108
    or-long/2addr v5, v7

    .line 109
    add-int/lit8 v1, v1, 0x1

    .line 110
    .line 111
    goto :goto_0

    .line 112
    :cond_1
    move-wide v9, v3

    .line 113
    :goto_1
    const/16 v1, 0x18

    .line 114
    .line 115
    if-ge v8, v1, :cond_2

    .line 116
    .line 117
    shl-long/2addr v9, v7

    .line 118
    aget-byte v1, p0, v8

    .line 119
    .line 120
    and-int/lit16 v1, v1, 0xff

    .line 121
    .line 122
    int-to-long v11, v1

    .line 123
    or-long/2addr v9, v11

    .line 124
    add-int/lit8 v8, v8, 0x1

    .line 125
    .line 126
    goto :goto_1

    .line 127
    :cond_2
    cmp-long p0, v5, v3

    .line 128
    .line 129
    if-lez p0, :cond_3

    .line 130
    .line 131
    const-wide/16 v7, 0x200

    .line 132
    .line 133
    cmp-long p0, v5, v7

    .line 134
    .line 135
    if-gtz p0, :cond_3

    .line 136
    .line 137
    cmp-long p0, v9, v3

    .line 138
    .line 139
    if-lez p0, :cond_3

    .line 140
    .line 141
    cmp-long p0, v9, v7

    .line 142
    .line 143
    if-gtz p0, :cond_3

    .line 144
    .line 145
    const/4 v2, 0x1

    .line 146
    :cond_3
    :goto_2
    return v2
.end method

.method private r(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 51

    .line 1
    move-object/from16 v1, p0

    .line 2
    .line 3
    move-object/from16 v2, p1

    .line 4
    .line 5
    move-object/from16 v3, p2

    .line 6
    .line 7
    const-string v4, "server_entry"

    .line 8
    .line 9
    const-string v5, "memory_mb"

    .line 10
    .line 11
    const-string v6, "version"

    .line 12
    .line 13
    const-string v7, "name"

    .line 14
    .line 15
    const-string v8, "api"

    .line 16
    .line 17
    const-string v9, "id"

    .line 18
    .line 19
    const-string v10, "lua"

    .line 20
    .line 21
    const-string v11, "dependencies"

    .line 22
    .line 23
    const-string v12, "mod.png"

    .line 24
    .line 25
    const-string v13, "main.lua"

    .line 26
    .line 27
    new-instance v14, Ljava/io/File;

    .line 28
    .line 29
    new-instance v0, Ljava/io/File;

    .line 30
    .line 31
    iget-object v15, v1, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 32
    .line 33
    move-object/from16 v16, v4

    .line 34
    .line 35
    const-string v4, "runtime"

    .line 36
    .line 37
    invoke-direct {v0, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    invoke-direct {v14, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-nez v0, :cond_1

    .line 48
    .line 49
    invoke-virtual {v14}, Ljava/io/File;->mkdirs()Z

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    if-eqz v0, :cond_0

    .line 54
    .line 55
    goto :goto_0

    .line 56
    :cond_0
    new-instance v0, Ljava/io/IOException;

    .line 57
    .line 58
    const-string v2, "storage"

    .line 59
    .line 60
    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 61
    .line 62
    .line 63
    throw v0

    .line 64
    :cond_1
    :goto_0
    new-instance v4, Ljava/util/zip/ZipFile;

    .line 65
    .line 66
    const-string v0, ".zip"

    .line 67
    .line 68
    invoke-direct {v1, v2, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 69
    .line 70
    .line 71
    move-result-object v0

    .line 72
    invoke-direct {v4, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 73
    .line 74
    .line 75
    :try_start_0
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 76
    .line 77
    .line 78
    move-result-object v15
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    .line 79
    const/16 v17, 0x0

    .line 80
    .line 81
    const-string v18, ""

    .line 82
    .line 83
    const v0, 0x7fffffff

    .line 84
    .line 85
    .line 86
    move-object/from16 v19, v17

    .line 87
    .line 88
    move-object/from16 v2, v18

    .line 89
    .line 90
    const v1, 0x7fffffff

    .line 91
    .line 92
    .line 93
    :goto_1
    :try_start_1
    invoke-interface {v15}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 94
    .line 95
    .line 96
    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 97
    move-object/from16 v20, v10

    .line 98
    .line 99
    const-string v10, "manifest.json"

    .line 100
    .line 101
    const/16 v21, 0x1

    .line 102
    .line 103
    move-object/from16 v22, v5

    .line 104
    .line 105
    if-eqz v0, :cond_b

    .line 106
    .line 107
    :try_start_2
    invoke-interface {v15}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 108
    .line 109
    .line 110
    move-result-object v0

    .line 111
    check-cast v0, Ljava/util/zip/ZipEntry;

    .line 112
    .line 113
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 114
    .line 115
    .line 116
    move-result-object v5

    .line 117
    move-object/from16 v23, v15

    .line 118
    .line 119
    const/16 v15, 0x2f

    .line 120
    .line 121
    invoke-virtual {v5, v15}, Ljava/lang/String;->lastIndexOf(I)I

    .line 122
    .line 123
    .line 124
    move-result v15

    .line 125
    add-int/lit8 v15, v15, 0x1

    .line 126
    .line 127
    invoke-virtual {v5, v15}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 128
    .line 129
    .line 130
    move-result-object v15

    .line 131
    move-object/from16 v24, v11

    .line 132
    .line 133
    const-string v11, "megacraft.mod.json"

    .line 134
    .line 135
    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result v11

    .line 139
    move-object/from16 v25, v6

    .line 140
    .line 141
    const/16 v6, 0x63

    .line 142
    .line 143
    if-eqz v11, :cond_2

    .line 144
    .line 145
    const/4 v10, 0x0

    .line 146
    goto :goto_2

    .line 147
    :cond_2
    const-string v11, "mod.json"

    .line 148
    .line 149
    invoke-virtual {v15, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 150
    .line 151
    .line 152
    move-result v11

    .line 153
    if-eqz v11, :cond_3

    .line 154
    .line 155
    const/4 v10, 0x1

    .line 156
    goto :goto_2

    .line 157
    :cond_3
    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 158
    .line 159
    .line 160
    move-result v10

    .line 161
    if-eqz v10, :cond_4

    .line 162
    .line 163
    const/16 v21, 0x2

    .line 164
    .line 165
    const/4 v10, 0x2

    .line 166
    goto :goto_2

    .line 167
    :cond_4
    const/16 v10, 0x63

    .line 168
    .line 169
    :goto_2
    if-eq v10, v6, :cond_5

    .line 170
    .line 171
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 172
    .line 173
    .line 174
    move-result v6

    .line 175
    if-nez v6, :cond_5

    .line 176
    .line 177
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 178
    .line 179
    .line 180
    move-result-wide v26

    .line 181
    const-wide/32 v28, 0x20000

    .line 182
    .line 183
    .line 184
    cmp-long v6, v26, v28

    .line 185
    .line 186
    if-lez v6, :cond_6

    .line 187
    .line 188
    :cond_5
    :goto_3
    move/from16 v26, v1

    .line 189
    .line 190
    goto/16 :goto_a

    .line 191
    .line 192
    :cond_6
    const-string v6, "/"

    .line 193
    .line 194
    invoke-virtual {v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 195
    .line 196
    .line 197
    move-result-object v6

    .line 198
    array-length v6, v6
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 199
    mul-int/lit8 v6, v6, 0x4

    .line 200
    .line 201
    add-int/2addr v6, v10

    .line 202
    if-lt v6, v1, :cond_7

    .line 203
    .line 204
    goto :goto_3

    .line 205
    :cond_7
    :try_start_3
    invoke-virtual {v4, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 206
    .line 207
    .line 208
    move-result-object v10
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_1
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 209
    :try_start_4
    new-instance v0, Ljava/lang/String;

    .line 210
    .line 211
    const/high16 v11, 0x20000

    .line 212
    .line 213
    invoke-static {v10, v11}, Lcom/lituty/megacraftpe/d0;->t(Ljava/io/InputStream;I)[B

    .line 214
    .line 215
    .line 216
    move-result-object v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 217
    move/from16 v26, v1

    .line 218
    .line 219
    :try_start_5
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 220
    .line 221
    invoke-direct {v0, v11, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 222
    .line 223
    .line 224
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->f(Ljava/lang/String;)Z

    .line 225
    .line 226
    .line 227
    move-result v1

    .line 228
    if-eqz v1, :cond_8

    .line 229
    .line 230
    new-instance v1, Lorg/json/JSONObject;

    .line 231
    .line 232
    invoke-direct {v1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 233
    .line 234
    .line 235
    :try_start_6
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    .line 236
    .line 237
    .line 238
    move-result v0

    .line 239
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    .line 240
    .line 241
    .line 242
    move-result v11

    .line 243
    sub-int/2addr v0, v11

    .line 244
    const/4 v11, 0x0

    .line 245
    invoke-virtual {v5, v11, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 249
    move-object/from16 v19, v1

    .line 250
    .line 251
    move v1, v6

    .line 252
    goto :goto_5

    .line 253
    :catchall_0
    move-exception v0

    .line 254
    move-object/from16 v19, v1

    .line 255
    .line 256
    :goto_4
    move-object v1, v0

    .line 257
    goto :goto_7

    .line 258
    :catchall_1
    move-exception v0

    .line 259
    goto :goto_4

    .line 260
    :cond_8
    move/from16 v1, v26

    .line 261
    .line 262
    :goto_5
    if-eqz v10, :cond_a

    .line 263
    .line 264
    :try_start_7
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 265
    .line 266
    .line 267
    goto :goto_9

    .line 268
    :catchall_2
    move-exception v0

    .line 269
    move-object/from16 v1, p0

    .line 270
    .line 271
    :goto_6
    move-object v2, v0

    .line 272
    goto/16 :goto_1c

    .line 273
    .line 274
    :catchall_3
    move-exception v0

    .line 275
    move/from16 v26, v1

    .line 276
    .line 277
    goto :goto_4

    .line 278
    :goto_7
    if-eqz v10, :cond_9

    .line 279
    .line 280
    :try_start_8
    invoke-virtual {v10}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 281
    .line 282
    .line 283
    goto :goto_8

    .line 284
    :catchall_4
    move-exception v0

    .line 285
    move-object v5, v0

    .line 286
    :try_start_9
    invoke-virtual {v1, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 287
    .line 288
    .line 289
    goto :goto_8

    .line 290
    :catch_0
    move/from16 v1, v26

    .line 291
    .line 292
    goto :goto_9

    .line 293
    :cond_9
    :goto_8
    throw v1
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_0
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 294
    :catch_1
    move/from16 v26, v1

    .line 295
    .line 296
    :catch_2
    :cond_a
    :goto_9
    move-object/from16 v10, v20

    .line 297
    .line 298
    move-object/from16 v5, v22

    .line 299
    .line 300
    move-object/from16 v15, v23

    .line 301
    .line 302
    move-object/from16 v11, v24

    .line 303
    .line 304
    move-object/from16 v6, v25

    .line 305
    .line 306
    goto/16 :goto_1

    .line 307
    .line 308
    :goto_a
    move-object/from16 v10, v20

    .line 309
    .line 310
    move-object/from16 v5, v22

    .line 311
    .line 312
    move-object/from16 v15, v23

    .line 313
    .line 314
    move-object/from16 v11, v24

    .line 315
    .line 316
    move-object/from16 v6, v25

    .line 317
    .line 318
    move/from16 v1, v26

    .line 319
    .line 320
    goto/16 :goto_1

    .line 321
    .line 322
    :cond_b
    move-object/from16 v25, v6

    .line 323
    .line 324
    move-object/from16 v24, v11

    .line 325
    .line 326
    if-nez v19, :cond_c

    .line 327
    .line 328
    :try_start_a
    new-instance v19, Lorg/json/JSONObject;

    .line 329
    .line 330
    invoke-direct/range {v19 .. v19}, Lorg/json/JSONObject;-><init>()V

    .line 331
    .line 332
    .line 333
    :cond_c
    move-object/from16 v0, v19

    .line 334
    .line 335
    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 336
    .line 337
    .line 338
    move-result-object v1

    .line 339
    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 340
    .line 341
    .line 342
    move-result-object v5

    .line 343
    const-string v6, "entry"

    .line 344
    .line 345
    invoke-virtual {v0, v6, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 346
    .line 347
    .line 348
    move-result-object v6

    .line 349
    const-string v11, "[a-z0-9_.-]{1,96}"

    .line 350
    .line 351
    invoke-virtual {v1, v11}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 352
    .line 353
    .line 354
    move-result v11

    .line 355
    if-eqz v11, :cond_e

    .line 356
    .line 357
    const-string v11, "megacraft.mod/0.3"

    .line 358
    .line 359
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 360
    .line 361
    .line 362
    move-result v11

    .line 363
    if-nez v11, :cond_d

    .line 364
    .line 365
    const-string v11, "megacraft.mod/0.2"

    .line 366
    .line 367
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 368
    .line 369
    .line 370
    move-result v11

    .line 371
    if-nez v11, :cond_d

    .line 372
    .line 373
    const-string v11, "megacraft.mod/0.1"

    .line 374
    .line 375
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 376
    .line 377
    .line 378
    move-result v11

    .line 379
    if-nez v11, :cond_d

    .line 380
    .line 381
    const-string v11, "megacraft.mod/0.1-draft"

    .line 382
    .line 383
    invoke-virtual {v5, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 384
    .line 385
    .line 386
    move-result v11

    .line 387
    if-eqz v11, :cond_e

    .line 388
    .line 389
    :cond_d
    const/4 v11, 0x1

    .line 390
    goto :goto_b

    .line 391
    :cond_e
    const/4 v11, 0x0

    .line 392
    :goto_b
    invoke-static {v6}, Lcom/lituty/megacraftpe/d0;->w(Ljava/lang/String;)Z

    .line 393
    .line 394
    .line 395
    move-result v15

    .line 396
    if-eqz v15, :cond_f

    .line 397
    .line 398
    new-instance v15, Ljava/lang/StringBuilder;

    .line 399
    .line 400
    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    .line 401
    .line 402
    .line 403
    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 404
    .line 405
    .line 406
    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 407
    .line 408
    .line 409
    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 410
    .line 411
    .line 412
    move-result-object v6

    .line 413
    invoke-virtual {v4, v6}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 414
    .line 415
    .line 416
    move-result-object v17

    .line 417
    :cond_f
    move-object/from16 v6, v17

    .line 418
    .line 419
    const-wide/32 v26, 0x40000

    .line 420
    .line 421
    .line 422
    if-nez v11, :cond_10

    .line 423
    .line 424
    const-string v15, "\u041d\u0443\u0436\u043d\u044b ID \u043c\u043e\u0434\u0430 \u0438 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u0430\u044f \u0432\u0435\u0440\u0441\u0438\u044f MegaCraft API"

    .line 425
    .line 426
    move-object/from16 v17, v15

    .line 427
    .line 428
    goto :goto_d

    .line 429
    :cond_10
    if-eqz v6, :cond_12

    .line 430
    .line 431
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 432
    .line 433
    .line 434
    move-result v15

    .line 435
    if-nez v15, :cond_12

    .line 436
    .line 437
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 438
    .line 439
    .line 440
    move-result-wide v28

    .line 441
    cmp-long v15, v28, v26

    .line 442
    .line 443
    if-lez v15, :cond_11

    .line 444
    .line 445
    goto :goto_c

    .line 446
    :cond_11
    move-object/from16 v17, v18

    .line 447
    .line 448
    goto :goto_d

    .line 449
    :cond_12
    :goto_c
    const-string v15, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d main.lua \u0438\u043b\u0438 \u0444\u0430\u0439\u043b \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0431\u043e\u043b\u044c\u0448\u043e\u0439"

    .line 450
    .line 451
    move-object/from16 v17, v15

    .line 452
    .line 453
    const/4 v11, 0x0

    .line 454
    :goto_d
    const/high16 v15, 0x40000

    .line 455
    .line 456
    if-eqz v11, :cond_17

    .line 457
    .line 458
    invoke-virtual {v4, v6}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 459
    .line 460
    .line 461
    move-result-object v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 462
    move/from16 v19, v11

    .line 463
    .line 464
    :try_start_b
    invoke-static {v6, v15}, Lcom/lituty/megacraftpe/d0;->t(Ljava/io/InputStream;I)[B

    .line 465
    .line 466
    .line 467
    move-result-object v11

    .line 468
    array-length v15, v11

    .line 469
    if-eqz v15, :cond_14

    .line 470
    .line 471
    move-object/from16 v28, v10

    .line 472
    .line 473
    const/4 v15, 0x0

    .line 474
    aget-byte v10, v11, v15

    .line 475
    .line 476
    const/16 v15, 0x1b

    .line 477
    .line 478
    if-eq v10, v15, :cond_15

    .line 479
    .line 480
    new-instance v10, Ljava/lang/String;

    .line 481
    .line 482
    sget-object v15, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 483
    .line 484
    invoke-direct {v10, v11, v15}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 485
    .line 486
    .line 487
    const/4 v15, 0x0

    .line 488
    invoke-virtual {v10, v15}, Ljava/lang/String;->indexOf(I)I

    .line 489
    .line 490
    .line 491
    move-result v10

    .line 492
    if-ltz v10, :cond_13

    .line 493
    .line 494
    goto :goto_e

    .line 495
    :cond_13
    new-instance v10, Ljava/io/File;

    .line 496
    .line 497
    invoke-direct {v10, v14, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 498
    .line 499
    .line 500
    invoke-static {v10, v11}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V

    .line 501
    .line 502
    .line 503
    move-object/from16 v15, v17

    .line 504
    .line 505
    move/from16 v11, v19

    .line 506
    .line 507
    goto :goto_f

    .line 508
    :catchall_5
    move-exception v0

    .line 509
    move-object v1, v0

    .line 510
    goto :goto_10

    .line 511
    :cond_14
    move-object/from16 v28, v10

    .line 512
    .line 513
    :cond_15
    :goto_e
    const-string v15, "\u041e\u0436\u0438\u0434\u0430\u0435\u0442\u0441\u044f \u0442\u0435\u043a\u0441\u0442\u043e\u0432\u044b\u0439 Lua-\u0441\u043a\u0440\u0438\u043f\u0442"
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 514
    .line 515
    const/4 v11, 0x0

    .line 516
    :goto_f
    if-eqz v6, :cond_18

    .line 517
    .line 518
    :try_start_c
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 519
    .line 520
    .line 521
    goto :goto_12

    .line 522
    :goto_10
    if-eqz v6, :cond_16

    .line 523
    .line 524
    :try_start_d
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    .line 525
    .line 526
    .line 527
    goto :goto_11

    .line 528
    :catchall_6
    move-exception v0

    .line 529
    move-object v2, v0

    .line 530
    :try_start_e
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 531
    .line 532
    .line 533
    :cond_16
    :goto_11
    throw v1

    .line 534
    :cond_17
    move-object/from16 v28, v10

    .line 535
    .line 536
    move/from16 v19, v11

    .line 537
    .line 538
    move-object/from16 v15, v17

    .line 539
    .line 540
    :cond_18
    :goto_12
    if-nez v11, :cond_19

    .line 541
    .line 542
    new-instance v6, Ljava/io/File;

    .line 543
    .line 544
    invoke-direct {v6, v14, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 545
    .line 546
    .line 547
    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    .line 548
    .line 549
    .line 550
    :cond_19
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 551
    .line 552
    .line 553
    move-result-object v6

    .line 554
    const-wide/16 v29, 0x0

    .line 555
    .line 556
    move-object v10, v7

    .line 557
    move-object v13, v8

    .line 558
    move-wide/from16 v7, v29

    .line 559
    .line 560
    :goto_13
    invoke-interface {v6}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 561
    .line 562
    .line 563
    move-result v17

    .line 564
    if-eqz v17, :cond_21

    .line 565
    .line 566
    invoke-interface {v6}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 567
    .line 568
    .line 569
    move-result-object v17

    .line 570
    move-object/from16 v19, v6

    .line 571
    .line 572
    move-object/from16 v6, v17

    .line 573
    .line 574
    check-cast v6, Ljava/util/zip/ZipEntry;

    .line 575
    .line 576
    move-object/from16 v17, v13

    .line 577
    .line 578
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 579
    .line 580
    .line 581
    move-result-object v13

    .line 582
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 583
    .line 584
    .line 585
    move-result v31

    .line 586
    if-nez v31, :cond_1a

    .line 587
    .line 588
    invoke-virtual {v13, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 589
    .line 590
    .line 591
    move-result v31

    .line 592
    if-nez v31, :cond_1b

    .line 593
    .line 594
    :cond_1a
    move-object/from16 v31, v0

    .line 595
    .line 596
    move-object/from16 v33, v5

    .line 597
    .line 598
    move-object/from16 v35, v10

    .line 599
    .line 600
    goto/16 :goto_15

    .line 601
    .line 602
    :cond_1b
    move-object/from16 v31, v0

    .line 603
    .line 604
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    .line 605
    .line 606
    .line 607
    move-result v0

    .line 608
    invoke-virtual {v13, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 609
    .line 610
    .line 611
    move-result-object v0

    .line 612
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->w(Ljava/lang/String;)Z

    .line 613
    .line 614
    .line 615
    move-result v13

    .line 616
    if-eqz v13, :cond_20

    .line 617
    .line 618
    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 619
    .line 620
    invoke-virtual {v0, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 621
    .line 622
    .line 623
    move-result-object v13

    .line 624
    const-string v32, ".png"

    .line 625
    .line 626
    const-string v33, ".tga"

    .line 627
    .line 628
    const-string v34, ".json"

    .line 629
    .line 630
    const-string v35, ".lua"

    .line 631
    .line 632
    const-string v36, ".txt"

    .line 633
    .line 634
    const-string v37, ".glsl"

    .line 635
    .line 636
    const-string v38, ".vs"

    .line 637
    .line 638
    const-string v39, ".fs"

    .line 639
    .line 640
    const-string v40, ".vertex"

    .line 641
    .line 642
    const-string v41, ".fragment"

    .line 643
    .line 644
    const-string v42, ".wav"

    .line 645
    .line 646
    const-string v43, ".ogg"

    .line 647
    .line 648
    const-string v44, ".mp3"

    .line 649
    .line 650
    const-string v45, ".bin"

    .line 651
    .line 652
    const-string v46, ".md"

    .line 653
    .line 654
    const-string v47, ".vert"

    .line 655
    .line 656
    const-string v48, ".frag"

    .line 657
    .line 658
    const-string v49, ".lang"

    .line 659
    .line 660
    const-string v50, ".properties"

    .line 661
    .line 662
    filled-new-array/range {v32 .. v50}, [Ljava/lang/String;

    .line 663
    .line 664
    .line 665
    move-result-object v32

    .line 666
    move-object/from16 v33, v5

    .line 667
    .line 668
    move-object/from16 v35, v10

    .line 669
    .line 670
    const/4 v5, 0x0

    .line 671
    const/16 v34, 0x0

    .line 672
    .line 673
    :goto_14
    const/16 v10, 0x13

    .line 674
    .line 675
    if-ge v5, v10, :cond_1d

    .line 676
    .line 677
    aget-object v10, v32, v5

    .line 678
    .line 679
    invoke-virtual {v13, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 680
    .line 681
    .line 682
    move-result v10

    .line 683
    if-eqz v10, :cond_1c

    .line 684
    .line 685
    const/16 v34, 0x1

    .line 686
    .line 687
    :cond_1c
    add-int/lit8 v5, v5, 0x1

    .line 688
    .line 689
    goto :goto_14

    .line 690
    :cond_1d
    if-nez v34, :cond_1e

    .line 691
    .line 692
    goto :goto_15

    .line 693
    :cond_1e
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 694
    .line 695
    .line 696
    move-result-wide v36

    .line 697
    cmp-long v5, v36, v29

    .line 698
    .line 699
    if-ltz v5, :cond_1f

    .line 700
    .line 701
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 702
    .line 703
    .line 704
    move-result-wide v36

    .line 705
    const-wide/32 v38, 0x2000000

    .line 706
    .line 707
    .line 708
    cmp-long v5, v36, v38

    .line 709
    .line 710
    if-gtz v5, :cond_1f

    .line 711
    .line 712
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 713
    .line 714
    .line 715
    move-result-wide v36

    .line 716
    add-long v36, v7, v36

    .line 717
    .line 718
    const-wide/32 v38, 0x8000000

    .line 719
    .line 720
    .line 721
    cmp-long v5, v36, v38

    .line 722
    .line 723
    if-gtz v5, :cond_1f

    .line 724
    .line 725
    new-instance v5, Ljava/io/File;

    .line 726
    .line 727
    new-instance v10, Ljava/io/File;

    .line 728
    .line 729
    const-string v13, "assets"

    .line 730
    .line 731
    invoke-direct {v10, v14, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 732
    .line 733
    .line 734
    invoke-direct {v5, v10, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 735
    .line 736
    .line 737
    invoke-static {v4, v6, v5}, Lcom/lituty/megacraftpe/d0;->g(Ljava/util/zip/ZipFile;Ljava/util/zip/ZipEntry;Ljava/io/File;)V

    .line 738
    .line 739
    .line 740
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 741
    .line 742
    .line 743
    move-result-wide v5

    .line 744
    add-long/2addr v7, v5

    .line 745
    :goto_15
    move-object/from16 v13, v17

    .line 746
    .line 747
    move-object/from16 v6, v19

    .line 748
    .line 749
    move-object/from16 v0, v31

    .line 750
    .line 751
    move-object/from16 v5, v33

    .line 752
    .line 753
    move-object/from16 v10, v35

    .line 754
    .line 755
    goto/16 :goto_13

    .line 756
    .line 757
    :cond_1f
    new-instance v0, Ljava/io/IOException;

    .line 758
    .line 759
    const-string v1, "resource_size"

    .line 760
    .line 761
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 762
    .line 763
    .line 764
    throw v0

    .line 765
    :cond_20
    new-instance v0, Ljava/io/IOException;

    .line 766
    .line 767
    const-string v1, "resource_path"

    .line 768
    .line 769
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 770
    .line 771
    .line 772
    throw v0

    .line 773
    :cond_21
    move-object/from16 v31, v0

    .line 774
    .line 775
    move-object/from16 v33, v5

    .line 776
    .line 777
    move-object/from16 v35, v10

    .line 778
    .line 779
    move-object/from16 v17, v13

    .line 780
    .line 781
    const-string v0, "staged_bytes"

    .line 782
    .line 783
    invoke-virtual {v3, v0, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 784
    .line 785
    .line 786
    new-instance v0, Ljava/lang/StringBuilder;

    .line 787
    .line 788
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 789
    .line 790
    .line 791
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 792
    .line 793
    .line 794
    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 795
    .line 796
    .line 797
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 798
    .line 799
    .line 800
    move-result-object v0

    .line 801
    invoke-virtual {v4, v0}, Ljava/util/zip/ZipFile;->getEntry(Ljava/lang/String;)Ljava/util/zip/ZipEntry;

    .line 802
    .line 803
    .line 804
    move-result-object v0

    .line 805
    if-eqz v0, :cond_23

    .line 806
    .line 807
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 808
    .line 809
    .line 810
    move-result v2

    .line 811
    if-nez v2, :cond_23

    .line 812
    .line 813
    invoke-virtual {v0}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 814
    .line 815
    .line 816
    move-result-wide v5

    .line 817
    cmp-long v2, v5, v26

    .line 818
    .line 819
    if-gtz v2, :cond_23

    .line 820
    .line 821
    invoke-virtual {v4, v0}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 822
    .line 823
    .line 824
    move-result-object v2
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    .line 825
    const/high16 v0, 0x40000

    .line 826
    .line 827
    :try_start_f
    invoke-static {v2, v0}, Lcom/lituty/megacraftpe/d0;->t(Ljava/io/InputStream;I)[B

    .line 828
    .line 829
    .line 830
    move-result-object v0

    .line 831
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->q([B)Z

    .line 832
    .line 833
    .line 834
    move-result v5

    .line 835
    if-eqz v5, :cond_22

    .line 836
    .line 837
    const-string v5, "SHA-256"

    .line 838
    .line 839
    invoke-static {v5}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 840
    .line 841
    .line 842
    move-result-object v5

    .line 843
    invoke-virtual {v5, v0}, Ljava/security/MessageDigest;->digest([B)[B

    .line 844
    .line 845
    .line 846
    move-result-object v5

    .line 847
    invoke-static {v5}, Lcom/lituty/megacraftpe/d0;->l([B)Ljava/lang/String;

    .line 848
    .line 849
    .line 850
    move-result-object v18

    .line 851
    new-instance v5, Ljava/io/File;

    .line 852
    .line 853
    invoke-direct {v5, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 854
    .line 855
    .line 856
    invoke-static {v5, v0}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    .line 857
    .line 858
    .line 859
    goto :goto_16

    .line 860
    :catchall_7
    move-exception v0

    .line 861
    move-object v1, v0

    .line 862
    goto :goto_17

    .line 863
    :cond_22
    :goto_16
    if-eqz v2, :cond_23

    .line 864
    .line 865
    :try_start_10
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 866
    .line 867
    .line 868
    :cond_23
    move-object/from16 v0, v18

    .line 869
    .line 870
    goto :goto_19

    .line 871
    :goto_17
    if-eqz v2, :cond_24

    .line 872
    .line 873
    :try_start_11
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_8

    .line 874
    .line 875
    .line 876
    goto :goto_18

    .line 877
    :catchall_8
    move-exception v0

    .line 878
    move-object v2, v0

    .line 879
    :try_start_12
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 880
    .line 881
    .line 882
    :cond_24
    :goto_18
    throw v1

    .line 883
    :goto_19
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 884
    .line 885
    .line 886
    move-result v2

    .line 887
    if-eqz v2, :cond_25

    .line 888
    .line 889
    new-instance v2, Ljava/io/File;

    .line 890
    .line 891
    invoke-direct {v2, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 892
    .line 893
    .line 894
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 895
    .line 896
    .line 897
    :cond_25
    const-string v2, "runtime_version"

    .line 898
    .line 899
    const/4 v5, 0x3

    .line 900
    invoke-virtual {v3, v2, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 901
    .line 902
    .line 903
    move-result-object v2

    .line 904
    const-string v5, "runtime_available"

    .line 905
    .line 906
    invoke-virtual {v2, v5, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 907
    .line 908
    .line 909
    move-result-object v2

    .line 910
    const-string v5, "runtime_id"

    .line 911
    .line 912
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 913
    .line 914
    .line 915
    move-result-object v2

    .line 916
    const-string v5, "runtime_error"

    .line 917
    .line 918
    invoke-virtual {v2, v5, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 919
    .line 920
    .line 921
    move-result-object v2

    .line 922
    const-string v5, "icon_hash"

    .line 923
    .line 924
    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 925
    .line 926
    .line 927
    new-instance v0, Lorg/json/JSONObject;

    .line 928
    .line 929
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 930
    .line 931
    .line 932
    invoke-virtual {v0, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 933
    .line 934
    .line 935
    move-result-object v0

    .line 936
    move-object/from16 v1, v35

    .line 937
    .line 938
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 939
    .line 940
    .line 941
    move-result-object v2

    .line 942
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 943
    .line 944
    .line 945
    move-result-object v0

    .line 946
    move-object/from16 v1, v17

    .line 947
    .line 948
    move-object/from16 v2, v33

    .line 949
    .line 950
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 951
    .line 952
    .line 953
    move-result-object v0

    .line 954
    const-string v1, "supported"

    .line 955
    .line 956
    invoke-virtual {v0, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 957
    .line 958
    .line 959
    move-result-object v0

    .line 960
    const-string v1, "error"

    .line 961
    .line 962
    invoke-virtual {v0, v1, v15}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 963
    .line 964
    .line 965
    move-result-object v0

    .line 966
    move-object/from16 v1, v25

    .line 967
    .line 968
    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 969
    .line 970
    .line 971
    move-result-object v2

    .line 972
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 973
    .line 974
    .line 975
    move-result-object v0

    .line 976
    move-object/from16 v1, v24

    .line 977
    .line 978
    move-object/from16 v2, v31

    .line 979
    .line 980
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 981
    .line 982
    .line 983
    move-result-object v5

    .line 984
    if-eqz v5, :cond_26

    .line 985
    .line 986
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 987
    .line 988
    .line 989
    move-result-object v5

    .line 990
    goto :goto_1a

    .line 991
    :cond_26
    new-instance v5, Lorg/json/JSONArray;

    .line 992
    .line 993
    invoke-direct {v5}, Lorg/json/JSONArray;-><init>()V

    .line 994
    .line 995
    .line 996
    :goto_1a
    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 997
    .line 998
    .line 999
    move-result-object v0

    .line 1000
    move-object/from16 v1, v22

    .line 1001
    .line 1002
    const/4 v5, 0x0

    .line 1003
    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 1004
    .line 1005
    .line 1006
    move-result v5

    .line 1007
    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1008
    .line 1009
    .line 1010
    move-result-object v0

    .line 1011
    move-object/from16 v1, v20

    .line 1012
    .line 1013
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1014
    .line 1015
    .line 1016
    move-result-object v5

    .line 1017
    if-eqz v5, :cond_27

    .line 1018
    .line 1019
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 1020
    .line 1021
    .line 1022
    move-result-object v5

    .line 1023
    goto :goto_1b

    .line 1024
    :cond_27
    new-instance v5, Lorg/json/JSONObject;

    .line 1025
    .line 1026
    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1027
    .line 1028
    .line 1029
    :goto_1b
    invoke-virtual {v0, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1030
    .line 1031
    .line 1032
    move-result-object v0

    .line 1033
    const-string v1, "server.lua"

    .line 1034
    .line 1035
    move-object/from16 v5, v16

    .line 1036
    .line 1037
    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 1038
    .line 1039
    .line 1040
    move-result-object v1

    .line 1041
    invoke-virtual {v0, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1042
    .line 1043
    .line 1044
    move-result-object v0

    .line 1045
    new-instance v1, Ljava/io/File;

    .line 1046
    .line 1047
    move-object/from16 v2, v28

    .line 1048
    .line 1049
    invoke-direct {v1, v14, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1050
    .line 1051
    .line 1052
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 1053
    .line 1054
    .line 1055
    move-result-object v0

    .line 1056
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 1057
    .line 1058
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1059
    .line 1060
    .line 1061
    move-result-object v0

    .line 1062
    invoke-static {v1, v0}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V

    .line 1063
    .line 1064
    .line 1065
    const-string v0, ".json"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_2

    .line 1066
    .line 1067
    move-object/from16 v1, p0

    .line 1068
    .line 1069
    move-object/from16 v5, p1

    .line 1070
    .line 1071
    :try_start_13
    invoke-direct {v1, v5, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 1072
    .line 1073
    .line 1074
    move-result-object v0

    .line 1075
    invoke-virtual/range {p2 .. p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 1076
    .line 1077
    .line 1078
    move-result-object v5

    .line 1079
    invoke-virtual {v5, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 1080
    .line 1081
    .line 1082
    move-result-object v2

    .line 1083
    invoke-static {v0, v2}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_9

    .line 1084
    .line 1085
    .line 1086
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V

    .line 1087
    .line 1088
    .line 1089
    return-object v3

    .line 1090
    :catchall_9
    move-exception v0

    .line 1091
    goto/16 :goto_6

    .line 1092
    .line 1093
    :goto_1c
    :try_start_14
    invoke-virtual {v4}, Ljava/util/zip/ZipFile;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    .line 1094
    .line 1095
    .line 1096
    goto :goto_1d

    .line 1097
    :catchall_a
    move-exception v0

    .line 1098
    move-object v3, v0

    .line 1099
    invoke-virtual {v2, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 1100
    .line 1101
    .line 1102
    :goto_1d
    goto :goto_1f

    .line 1103
    :goto_1e
    throw v2

    .line 1104
    :goto_1f
    goto :goto_1e
.end method

.method private static t(Ljava/io/InputStream;I)[B
    .locals 4

    .line 1
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 4
    .line 5
    .line 6
    const/16 v1, 0x2000

    .line 7
    .line 8
    new-array v1, v1, [B

    .line 9
    .line 10
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    const/4 v3, -0x1

    .line 15
    if-eq v2, v3, :cond_1

    .line 16
    .line 17
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    .line 18
    .line 19
    .line 20
    move-result v3

    .line 21
    add-int/2addr v3, v2

    .line 22
    if-gt v3, p1, :cond_0

    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 30
    .line 31
    const-string p1, "limit"

    .line 32
    .line 33
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 34
    .line 35
    .line 36
    throw p0

    .line 37
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 38
    .line 39
    .line 40
    move-result-object p0

    .line 41
    return-object p0
.end method

.method private static w(Ljava/lang/String;)Z
    .locals 3

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x0

    .line 6
    if-nez v0, :cond_0

    .line 7
    .line 8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    const/16 v2, 0x100

    .line 13
    .line 14
    if-gt v0, v2, :cond_0

    .line 15
    .line 16
    const-string v0, "/"

    .line 17
    .line 18
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 19
    .line 20
    .line 21
    move-result v2

    .line 22
    if-nez v2, :cond_0

    .line 23
    .line 24
    const-string v2, "\\"

    .line 25
    .line 26
    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    .line 27
    .line 28
    .line 29
    move-result v2

    .line 30
    if-nez v2, :cond_0

    .line 31
    .line 32
    const-string v2, "^[A-Za-z]:.*"

    .line 33
    .line 34
    invoke-virtual {p0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 35
    .line 36
    .line 37
    move-result v2

    .line 38
    if-nez v2, :cond_0

    .line 39
    .line 40
    const/4 v2, -0x1

    .line 41
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v0

    .line 45
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 46
    .line 47
    .line 48
    move-result-object v0

    .line 49
    const-string v2, ".."

    .line 50
    .line 51
    invoke-interface {v0, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-nez v0, :cond_0

    .line 56
    .line 57
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    .line 58
    .line 59
    .line 60
    move-result p0

    .line 61
    if-gez p0, :cond_0

    .line 62
    .line 63
    const/4 v1, 0x1

    .line 64
    :cond_0
    return v1
.end method

.method private static x(Ljava/lang/Object;I)Ljava/lang/String;
    .locals 2

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    if-eqz p0, :cond_1

    .line 4
    .line 5
    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    .line 6
    .line 7
    if-ne p0, v1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object p0

    .line 14
    goto :goto_1

    .line 15
    :cond_1
    :goto_0
    move-object p0, v0

    .line 16
    :goto_1
    const-string v1, "[\\x00-\\x08\\x0b\\x0c\\x0e-\\x1f\\x7f]"

    .line 17
    .line 18
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object p0

    .line 22
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 23
    .line 24
    .line 25
    move-result v0

    .line 26
    if-le v0, p1, :cond_2

    .line 27
    .line 28
    const/4 v0, 0x0

    .line 29
    invoke-virtual {p0, v0, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    :cond_2
    return-object p0
.end method


# virtual methods
.method d(Ljava/lang/String;)Ljava/io/File;
    .locals 1

    .line 1
    const-string v0, ".zip"

    .line 2
    .line 3
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object p1

    .line 7
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    return-object p1

    .line 14
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 15
    .line 16
    const-string v0, "missing_mod"

    .line 17
    .line 18
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p1
.end method

.method j(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 3

    .line 1
    const-string v0, ".zip"

    .line 2
    .line 3
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    if-eqz v0, :cond_1

    .line 12
    .line 13
    const-string v0, ".json"

    .line 14
    .line 15
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->n(Ljava/io/File;)Lorg/json/JSONObject;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "runtime_version"

    .line 24
    .line 25
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    const/4 v2, 0x3

    .line 30
    if-ne v1, v2, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->r(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 34
    .line 35
    .line 36
    move-result-object v0

    .line 37
    :goto_0
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->h(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    return-object p1

    .line 42
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 43
    .line 44
    const-string v0, "missing_mod"

    .line 45
    .line 46
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 47
    .line 48
    .line 49
    throw p1
.end method

.method m(Ljava/io/InputStream;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 47

    move-object/from16 v1, p0

    .line 1
    const-string v0, "authors"

    const-string v2, "id"

    const-string v3, "size_bytes"

    const-string v4, "description"

    const-string v5, "version"

    const-string v6, "name"

    const-string v7, "/"

    const-string v8, "author"

    iget-object v9, v1, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v9

    const-string v10, "storage"

    if-nez v9, :cond_1

    iget-object v9, v1, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    move-result v9

    if-eqz v9, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v10}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 2
    :cond_1
    :goto_0
    const-string v9, "import-"

    iget-object v11, v1, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    const-string v12, ".part"

    invoke-static {v9, v12, v11}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    .line 3
    :try_start_0
    const-string v11, "SHA-256"

    invoke-static {v11}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v11

    .line 4
    new-instance v13, Ljava/io/FileOutputStream;

    invoke-direct {v13, v9}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 v14, 0x4000

    :try_start_1
    new-array v14, v14, [B

    move-object/from16 v15, p1

    move-object/from16 v16, v3

    move-object/from16 v19, v4

    move-object/from16 v20, v10

    const-wide/16 v3, 0x0

    :goto_1
    invoke-virtual {v15, v14}, Ljava/io/InputStream;->read([B)I

    move-result v10

    const/4 v15, -0x1

    move-object/from16 v21, v12

    if-eq v10, v15, :cond_4

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v15, :cond_3

    move-object/from16 v22, v13

    int-to-long v12, v10

    add-long/2addr v3, v12

    const-wide/32 v12, 0x4000000

    cmp-long v15, v3, v12

    if-gtz v15, :cond_2

    const/4 v12, 0x0

    :try_start_2
    invoke-virtual {v11, v14, v12, v10}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object/from16 v13, v22

    :try_start_3
    invoke-virtual {v13, v14, v12, v10}, Ljava/io/FileOutputStream;->write([BII)V

    move-object/from16 v15, p1

    move-object/from16 v12, v21

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_2
    move-object v3, v1

    move-object v2, v9

    move-object v1, v0

    goto/16 :goto_1e

    :catchall_1
    move-exception v0

    move-object/from16 v13, v22

    goto :goto_2

    :cond_2
    move-object/from16 v13, v22

    new-instance v0, Ljava/io/IOException;

    const-string v2, "zip_limit"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0

    :cond_4
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v10

    invoke-virtual {v10}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V

    .line 5
    invoke-virtual {v11}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v10

    invoke-static {v10}, Lcom/lituty/megacraftpe/d0;->l([B)Ljava/lang/String;

    move-result-object v10

    const-string v11, ".zip"

    invoke-direct {v1, v10, v11}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    const-string v12, ".json"

    invoke-direct {v1, v10, v12}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v12

    .line 6
    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v13
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    if-eqz v13, :cond_5

    :try_start_5
    invoke-virtual {v1, v10}, Lcom/lituty/megacraftpe/d0;->j(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    invoke-direct {v1, v10, v13}, Lcom/lituty/megacraftpe/d0;->b(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 7
    invoke-virtual {v9}, Ljava/io/File;->delete()Z

    return-object v13

    :catchall_2
    move-exception v0

    move-object v3, v1

    move-object v2, v9

    goto/16 :goto_20

    .line 8
    :catch_0
    :cond_5
    :try_start_6
    invoke-virtual/range {p0 .. p0}, Lcom/lituty/megacraftpe/d0;->p()Lorg/json/JSONArray;

    move-result-object v13

    .line 9
    new-instance v14, Lorg/json/JSONArray;

    invoke-direct {v14}, Lorg/json/JSONArray;-><init>()V

    new-instance v15, Ljava/util/HashSet;

    invoke-direct {v15}, Ljava/util/HashSet;-><init>()V

    move-object/from16 p1, v12

    .line 10
    new-instance v12, Ljava/util/zip/ZipFile;

    invoke-direct {v12, v9}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 11
    :try_start_7
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->size()I

    move-result v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_e

    move-object/from16 v24, v9

    const/16 v9, 0x2000

    if-gt v1, v9, :cond_31

    :try_start_8
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_c

    const/16 v25, 0x0

    const-string v9, ""

    const v26, 0x7fffffff

    move-object/from16 v29, v0

    move-object/from16 v28, v9

    move-object/from16 v27, v11

    move-object/from16 v26, v13

    move-object/from16 v0, v25

    const/4 v11, 0x0

    const v13, 0x7fffffff

    const-wide/16 v30, 0x0

    .line 12
    :goto_3
    :try_start_9
    invoke-interface {v1}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v32
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_c

    const/16 v33, 0x1

    if-eqz v32, :cond_1a

    .line 13
    :try_start_a
    invoke-interface {v1}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v32

    move-object/from16 v34, v1

    move-object/from16 v1, v32

    check-cast v1, Ljava/util/zip/ZipEntry;

    move-object/from16 v32, v0

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v15, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v35

    if-eqz v35, :cond_19

    move-object/from16 v35, v15

    .line 14
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v15

    move-wide/from16 v36, v3

    const/16 v3, 0x100

    if-gt v15, v3, :cond_18

    invoke-virtual {v0, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_18

    const/16 v3, 0x5c

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-gez v3, :cond_18

    const-string v3, "^[A-Za-z]:.*"

    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_18

    const/4 v3, -0x1

    invoke-virtual {v0, v7, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    const-string v4, ".."

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_18

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-gez v4, :cond_18

    .line 15
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_6

    move-object/from16 v0, v32

    move-object/from16 v1, v34

    move-object/from16 v15, v35

    move-wide/from16 v3, v36

    goto :goto_3

    :cond_6
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    const-wide/16 v17, 0x0

    cmp-long v15, v3, v17

    if-ltz v15, :cond_17

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v3

    const-wide/32 v38, 0x2000000

    cmp-long v15, v3, v38

    if-gtz v15, :cond_17

    add-int/lit8 v11, v11, 0x1

    .line 16
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/16 v4, 0xa0

    if-ge v3, v4, :cond_7

    invoke-virtual {v14, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_4

    :catchall_3
    move-exception v0

    move-object/from16 v3, p0

    move-object v1, v0

    move-object/from16 v2, v24

    goto/16 :goto_1c

    :cond_7
    :goto_4
    const/16 v3, 0x2f

    .line 17
    invoke-virtual {v0, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    .line 18
    const-string v4, "megacraft.mod.json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    const-string v4, "manifest.json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_9

    const-string v4, "mod.json"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_5

    :cond_8
    const/4 v4, 0x0

    goto :goto_6

    :cond_9
    :goto_5
    const/4 v4, 0x1

    :goto_6
    const-string v15, "readme.md"

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_b

    const-string v15, "readme.txt"

    invoke-virtual {v3, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_7

    :cond_a
    const/16 v33, 0x0

    :cond_b
    :goto_7
    if-nez v4, :cond_d

    if-eqz v33, :cond_c

    goto :goto_8

    :cond_c
    move-object/from16 v3, v25

    goto :goto_9

    .line 19
    :cond_d
    :goto_8
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    :goto_9
    new-instance v15, Ljava/util/zip/CRC32;

    invoke-direct {v15}, Ljava/util/zip/CRC32;-><init>()V

    move-object/from16 v40, v3

    .line 20
    invoke-virtual {v12, v1}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    move-object/from16 v41, v7

    move/from16 v42, v11

    const/16 v7, 0x2000

    :try_start_b
    new-array v11, v7, [B

    move-wide/from16 v43, v17

    move-object/from16 v7, v40

    move-object/from16 v40, v14

    :goto_a
    invoke-virtual {v3, v11}, Ljava/io/InputStream;->read([B)I

    move-result v14

    move-object/from16 v45, v8

    const/4 v8, -0x1

    if-eq v14, v8, :cond_12

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v22

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v22

    if-nez v22, :cond_11

    move-object/from16 v22, v9

    int-to-long v8, v14

    add-long v43, v43, v8

    add-long v30, v30, v8

    cmp-long v8, v43, v38

    if-gtz v8, :cond_10

    const-wide/32 v8, 0x8000000

    cmp-long v46, v30, v8

    if-gtz v46, :cond_10

    const/4 v8, 0x0

    invoke-virtual {v15, v11, v8, v14}, Ljava/util/zip/CRC32;->update([BII)V

    if-eqz v7, :cond_e

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v9

    add-int/2addr v9, v14

    move-object/from16 v23, v5

    const/high16 v5, 0x20000

    if-gt v9, v5, :cond_f

    invoke-virtual {v7, v11, v8, v14}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    move-object/from16 v9, v22

    move-object/from16 v5, v23

    :goto_b
    move-object/from16 v8, v45

    goto :goto_a

    :catchall_4
    move-exception v0

    move-object v1, v0

    goto/16 :goto_d

    :cond_e
    move-object/from16 v23, v5

    :cond_f
    move-object/from16 v9, v22

    move-object/from16 v5, v23

    move-object/from16 v7, v25

    goto :goto_b

    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "unpacked_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    new-instance v0, Ljava/io/InterruptedIOException;

    invoke-direct {v0}, Ljava/io/InterruptedIOException;-><init>()V

    throw v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    :cond_12
    move-object/from16 v23, v5

    move-object/from16 v22, v9

    const/4 v8, 0x0

    :try_start_c
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    .line 21
    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getSize()J

    move-result-wide v38

    cmp-long v3, v43, v38

    if-nez v3, :cond_15

    invoke-virtual {v15}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v14

    invoke-virtual {v1}, Ljava/util/zip/ZipEntry;->getCrc()J

    move-result-wide v38

    cmp-long v1, v14, v38

    if-nez v1, :cond_15

    if-eqz v7, :cond_13

    .line 22
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v3, v5}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    if-eqz v4, :cond_14

    if-ge v0, v13, :cond_14

    invoke-static {v1}, Lcom/lituty/megacraftpe/d0;->f(Ljava/lang/String;)Z

    move-result v3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    if-eqz v3, :cond_14

    :try_start_d
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_1
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    move v13, v0

    move-object/from16 v32, v3

    :catch_1
    :cond_13
    const/16 v0, 0x2000

    goto :goto_c

    :cond_14
    if-eqz v33, :cond_13

    :try_start_e
    invoke-virtual/range {v28 .. v28}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_13

    const/16 v0, 0x2000

    invoke-static {v1, v0}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v28, v1

    :goto_c
    move-object/from16 v9, v22

    move-object/from16 v5, v23

    move-object/from16 v0, v32

    move-object/from16 v1, v34

    move-object/from16 v15, v35

    move-wide/from16 v3, v36

    move-object/from16 v14, v40

    move-object/from16 v7, v41

    move/from16 v11, v42

    move-object/from16 v8, v45

    goto/16 :goto_3

    .line 23
    :cond_15
    new-instance v0, Ljava/io/IOException;

    const-string v1, "zip_crc"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    :goto_d
    if-eqz v3, :cond_16

    .line 24
    :try_start_f
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    goto :goto_e

    :catchall_5
    move-exception v0

    move-object v2, v0

    :try_start_10
    invoke-virtual {v1, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_16
    :goto_e
    throw v1

    .line 25
    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v1, "entry_size"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 26
    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "entry_path"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 27
    :cond_19
    new-instance v0, Ljava/io/IOException;

    const-string v1, "duplicate_entry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_3

    :cond_1a
    move-object/from16 v32, v0

    move-wide/from16 v36, v3

    move-object/from16 v23, v5

    move-object/from16 v45, v8

    move-object/from16 v22, v9

    move-object/from16 v40, v14

    const/4 v8, 0x0

    const-wide/16 v17, 0x0

    .line 28
    :try_start_11
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V

    if-eqz v11, :cond_30

    const/16 v0, 0x60

    move-object/from16 v1, p2

    .line 29
    invoke-static {v1, v0}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v1

    const-string v3, "(?i)\\.zip$"

    move-object/from16 v4, v22

    invoke-virtual {v1, v3, v4}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1b

    const-string v1, "Mod"

    goto :goto_f

    :catchall_6
    move-exception v0

    move-object/from16 v3, p0

    move-object/from16 v2, v24

    goto/16 :goto_20

    .line 30
    :cond_1b
    :goto_f
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v2, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v6, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v3, v23

    invoke-virtual {v1, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v5, v45

    invoke-virtual {v1, v5, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v7, v19

    invoke-virtual {v1, v7, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v9, v16

    move-wide/from16 v12, v36

    invoke-virtual {v1, v9, v12, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v14, "file_count"

    invoke-virtual {v1, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v14, "imported_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    const-wide/16 v22, 0x3e8

    move-object/from16 v25, v9

    div-long v8, v15, v22

    invoke-virtual {v1, v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v1

    const-string v8, "readme"

    move-object/from16 v9, v28

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v8, "files"

    move-object/from16 v9, v40

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v8, "files_truncated"

    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-le v11, v9, :cond_1c

    const/4 v9, 0x1

    goto :goto_10

    :cond_1c
    const/4 v9, 0x0

    :goto_10
    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v32, :cond_26

    .line 31
    const-string v9, "header"

    move-object/from16 v11, v32

    invoke-virtual {v11, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_1d

    move-object v9, v11

    :cond_1d
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14, v0}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-eqz v15, :cond_1e

    const-string v14, "title"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14, v0}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v14

    :cond_1e
    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v15

    if-nez v15, :cond_1f

    invoke-virtual {v1, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1f
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    instance-of v14, v6, Lorg/json/JSONArray;

    if-eqz v14, :cond_22

    check-cast v6, Lorg/json/JSONArray;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v15, 0x0

    :goto_11
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v8, 0x4

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge v15, v0, :cond_21

    if-lez v15, :cond_20

    const/16 v0, 0x2e

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_20
    invoke-virtual {v6, v15}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    add-int/lit8 v15, v15, 0x1

    goto :goto_11

    :cond_21
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :cond_22
    const/16 v0, 0x40

    invoke-static {v6, v0}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/16 v6, 0x800

    invoke-static {v3, v6}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v7, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    const/16 v6, 0x80

    invoke-static {v3, v6}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    const-string v0, "metadata"

    invoke-virtual {v11, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_27

    move-object/from16 v3, v29

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_25

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, 0x0

    :goto_12
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/16 v8, 0x8

    invoke-static {v8, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    if-ge v3, v7, :cond_24

    if-lez v3, :cond_23

    const-string v7, ", "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    invoke-virtual {v6, v3}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v7

    const/16 v8, 0x60

    invoke-static {v7, v8}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_24
    const/16 v3, 0x80

    invoke-static {v0, v3}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    :goto_13
    invoke-virtual {v1, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_14

    :cond_25
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const/16 v3, 0x80

    invoke-static {v0, v3}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    move-result-object v0

    goto :goto_13

    :cond_26
    move-object/from16 v11, v32

    :cond_27
    :goto_14
    if-nez v11, :cond_28

    move-object v9, v4

    goto :goto_15

    .line 32
    :cond_28
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :goto_15
    move-wide v3, v12

    move-wide/from16 v15, v17

    const/4 v12, 0x0

    const/16 v19, 0x0

    .line 33
    :goto_16
    invoke-virtual/range {v26 .. v26}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v12, v0, :cond_2a

    move-object/from16 v0, v26

    invoke-virtual {v0, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    move-object/from16 v5, v25

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    add-long/2addr v3, v6

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_29

    const-string v6, "runtime_id"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_29

    add-int/lit8 v19, v19, 0x1

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    add-long/2addr v15, v6

    :cond_29
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v26, v0

    move-object/from16 v25, v5

    goto :goto_16

    :cond_2a
    move-object/from16 v0, v26

    .line 34
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    sub-int v0, v0, v19

    const/16 v2, 0x80

    if-ge v0, v2, :cond_2f

    sub-long/2addr v3, v15

    const-wide/32 v5, 0x20000000

    cmp-long v0, v3, v5

    if-gtz v0, :cond_2f

    move-object/from16 v2, v24

    move-object/from16 v0, v27

    .line 35
    :try_start_12
    invoke-virtual {v2, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2e

    .line 36
    const-string v0, "metadata-"
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_b

    move-object/from16 v3, p0

    :try_start_13
    iget-object v4, v3, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    move-object/from16 v5, v21

    invoke-static {v0, v5, v4}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v4
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_7

    .line 37
    :try_start_14
    new-instance v5, Ljava/io/FileOutputStream;

    invoke-direct {v5, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_8

    :try_start_15
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_9

    :try_start_16
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V

    move-object/from16 v0, p1

    invoke-virtual {v4, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_8

    if-eqz v0, :cond_2d

    :try_start_17
    invoke-virtual {v4}, Ljava/io/File;->delete()Z
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_7

    .line 38
    :try_start_18
    invoke-direct {v3, v10, v1}, Lcom/lituty/megacraftpe/d0;->r(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0

    if-lez v19, :cond_2c

    const-string v1, "runtime_available"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_17

    :cond_2b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "invalid_replacement"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_7
    move-exception v0

    goto/16 :goto_20

    :catch_2
    move-exception v0

    goto :goto_18

    :cond_2c
    :goto_17
    invoke-direct {v3, v10, v0}, Lcom/lituty/megacraftpe/d0;->b(Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-direct {v3, v10, v0}, Lcom/lituty/megacraftpe/d0;->h(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_18} :catch_2
    .catchall {:try_start_18 .. :try_end_18} :catchall_7

    .line 39
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    return-object v0

    .line 40
    :goto_18
    :try_start_19
    invoke-virtual {v3, v10}, Lcom/lituty/megacraftpe/d0;->v(Ljava/lang/String;)V

    throw v0
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_7

    .line 41
    :cond_2d
    :try_start_1a
    new-instance v0, Ljava/io/IOException;

    move-object/from16 v1, v20

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_8

    :catchall_8
    move-exception v0

    goto :goto_1a

    :catchall_9
    move-exception v0

    move-object v1, v0

    :try_start_1b
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_a

    goto :goto_19

    :catchall_a
    move-exception v0

    move-object v5, v0

    :try_start_1c
    invoke-virtual {v1, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_19
    throw v1
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_8

    :goto_1a
    :try_start_1d
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    throw v0

    :catchall_b
    move-exception v0

    move-object/from16 v3, p0

    goto :goto_20

    :cond_2e
    move-object/from16 v3, p0

    move-object/from16 v1, v20

    .line 42
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    move-object/from16 v3, p0

    move-object/from16 v2, v24

    .line 43
    new-instance v0, Ljava/io/IOException;

    const-string v1, "library_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_30
    move-object/from16 v3, p0

    move-object/from16 v2, v24

    .line 44
    new-instance v0, Ljava/io/IOException;

    const-string v1, "empty_zip"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_7

    :catchall_c
    move-exception v0

    move-object/from16 v3, p0

    move-object/from16 v2, v24

    :goto_1b
    move-object v1, v0

    goto :goto_1c

    :cond_31
    move-object/from16 v3, p0

    move-object/from16 v2, v24

    .line 45
    :try_start_1e
    new-instance v0, Ljava/io/IOException;

    const-string v1, "entries_limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_d

    :catchall_d
    move-exception v0

    goto :goto_1b

    :catchall_e
    move-exception v0

    move-object/from16 v3, p0

    move-object v2, v9

    goto :goto_1b

    .line 46
    :goto_1c
    :try_start_1f
    invoke-virtual {v12}, Ljava/util/zip/ZipFile;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_f

    goto :goto_1d

    :catchall_f
    move-exception v0

    move-object v4, v0

    :try_start_20
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1d
    throw v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_7

    .line 47
    :goto_1e
    :try_start_21
    invoke-virtual {v13}, Ljava/io/FileOutputStream;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_10

    goto :goto_1f

    :catchall_10
    move-exception v0

    move-object v4, v0

    :try_start_22
    invoke-virtual {v1, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1f
    throw v1
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_7

    .line 48
    :goto_20
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_22

    :goto_21
    throw v0

    :goto_22
    goto :goto_21
.end method

.method p()Lorg/json/JSONArray;
    .locals 11

    .line 1
    const-string v0, "description"

    .line 2
    .line 3
    :try_start_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/d0;->c()Lorg/json/JSONObject;

    .line 4
    .line 5
    .line 6
    move-result-object v1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 7
    new-instance v2, Ljava/util/ArrayList;

    .line 8
    .line 9
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 10
    .line 11
    .line 12
    iget-object v3, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 13
    .line 14
    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 15
    .line 16
    .line 17
    move-result-object v3

    .line 18
    if-eqz v3, :cond_3

    .line 19
    .line 20
    array-length v4, v3

    .line 21
    const/4 v5, 0x0

    .line 22
    const/4 v6, 0x0

    .line 23
    :goto_0
    if-ge v6, v4, :cond_3

    .line 24
    .line 25
    aget-object v7, v3, v6

    .line 26
    .line 27
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object v8

    .line 31
    const-string v9, "[a-f0-9]{64}\\.json"

    .line 32
    .line 33
    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v8

    .line 37
    if-eqz v8, :cond_2

    .line 38
    .line 39
    invoke-interface {v2}, Ljava/util/List;->size()I

    .line 40
    .line 41
    .line 42
    move-result v8

    .line 43
    const/16 v9, 0x80

    .line 44
    .line 45
    if-ge v8, v9, :cond_2

    .line 46
    .line 47
    :try_start_1
    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 48
    .line 49
    .line 50
    move-result-object v7

    .line 51
    const/16 v8, 0x40

    .line 52
    .line 53
    invoke-virtual {v7, v5, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object v7

    .line 57
    invoke-virtual {p0, v7}, Lcom/lituty/megacraftpe/d0;->j(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 58
    .line 59
    .line 60
    move-result-object v8

    .line 61
    const-string v9, "runtime_id"

    .line 62
    .line 63
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v9

    .line 67
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    .line 68
    .line 69
    .line 70
    move-result v10

    .line 71
    if-nez v10, :cond_0

    .line 72
    .line 73
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 74
    .line 75
    .line 76
    move-result v10

    .line 77
    if-eqz v10, :cond_0

    .line 78
    .line 79
    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 80
    .line 81
    .line 82
    move-result-object v9

    .line 83
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 84
    .line 85
    .line 86
    move-result v9

    .line 87
    if-nez v9, :cond_0

    .line 88
    .line 89
    goto :goto_1

    .line 90
    :cond_0
    const-string v9, ".zip"

    .line 91
    .line 92
    invoke-direct {p0, v7, v9}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 93
    .line 94
    .line 95
    move-result-object v9

    .line 96
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    .line 97
    .line 98
    .line 99
    move-result v9

    .line 100
    if-nez v9, :cond_1

    .line 101
    .line 102
    goto :goto_1

    .line 103
    :cond_1
    new-instance v9, Lorg/json/JSONObject;

    .line 104
    .line 105
    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 106
    .line 107
    .line 108
    move-result-object v8

    .line 109
    invoke-direct {v9, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    const-string v8, "id"

    .line 113
    .line 114
    invoke-virtual {v9, v8, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 115
    .line 116
    .line 117
    const-string v7, "files"

    .line 118
    .line 119
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 120
    .line 121
    .line 122
    const-string v7, "readme"

    .line 123
    .line 124
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 125
    .line 126
    .line 127
    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    .line 128
    .line 129
    .line 130
    move-result-object v7

    .line 131
    const/16 v8, 0xf0

    .line 132
    .line 133
    invoke-static {v7, v8}, Lcom/lituty/megacraftpe/d0;->x(Ljava/lang/Object;I)Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    invoke-virtual {v9, v0, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 138
    .line 139
    .line 140
    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 141
    .line 142
    .line 143
    :catch_0
    :cond_2
    :goto_1
    add-int/lit8 v6, v6, 0x1

    .line 144
    .line 145
    goto :goto_0

    .line 146
    :cond_3
    new-instance v0, Lcom/lituty/megacraftpe/c0;

    .line 147
    .line 148
    invoke-direct {v0}, Lcom/lituty/megacraftpe/c0;-><init>()V

    .line 149
    .line 150
    .line 151
    invoke-static {v2, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 152
    .line 153
    .line 154
    new-instance v0, Lorg/json/JSONArray;

    .line 155
    .line 156
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 157
    .line 158
    .line 159
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    .line 164
    .line 165
    .line 166
    move-result v2

    .line 167
    if-eqz v2, :cond_4

    .line 168
    .line 169
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 170
    .line 171
    .line 172
    move-result-object v2

    .line 173
    check-cast v2, Lorg/json/JSONObject;

    .line 174
    .line 175
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 176
    .line 177
    .line 178
    goto :goto_2

    .line 179
    :cond_4
    return-object v0

    .line 180
    :catch_1
    new-instance v0, Lorg/json/JSONArray;

    .line 181
    .line 182
    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 183
    .line 184
    .line 185
    return-object v0
.end method

.method s()V
    .locals 8

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/d0;->c()Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    iget-object v1, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 6
    .line 7
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    .line 8
    .line 9
    .line 10
    move-result-object v1

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    array-length v2, v1

    .line 15
    const/4 v3, 0x0

    .line 16
    const/4 v4, 0x0

    .line 17
    :goto_0
    if-ge v4, v2, :cond_2

    .line 18
    .line 19
    aget-object v5, v1, v4

    .line 20
    .line 21
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v6

    .line 25
    const-string v7, "[a-f0-9]{64}\\.json"

    .line 26
    .line 27
    invoke-virtual {v6, v7}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 28
    .line 29
    .line 30
    move-result v6

    .line 31
    if-eqz v6, :cond_1

    .line 32
    .line 33
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    .line 34
    .line 35
    .line 36
    move-result-object v6

    .line 37
    const/16 v7, 0x40

    .line 38
    .line 39
    invoke-virtual {v6, v3, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v6

    .line 43
    invoke-static {v5}, Lcom/lituty/megacraftpe/d0;->n(Ljava/io/File;)Lorg/json/JSONObject;

    .line 44
    .line 45
    .line 46
    move-result-object v5

    .line 47
    const-string v7, "runtime_id"

    .line 48
    .line 49
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 50
    .line 51
    .line 52
    move-result-object v5

    .line 53
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    if-nez v7, :cond_1

    .line 58
    .line 59
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    .line 60
    .line 61
    .line 62
    move-result v7

    .line 63
    if-eqz v7, :cond_1

    .line 64
    .line 65
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 66
    .line 67
    .line 68
    move-result-object v5

    .line 69
    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v5

    .line 73
    if-nez v5, :cond_1

    .line 74
    .line 75
    invoke-virtual {p0, v6}, Lcom/lituty/megacraftpe/d0;->v(Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    :cond_1
    add-int/lit8 v4, v4, 0x1

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    .line 82
    .line 83
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 84
    .line 85
    .line 86
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 87
    .line 88
    .line 89
    move-result-object v2

    .line 90
    :cond_3
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 91
    .line 92
    .line 93
    move-result v3

    .line 94
    if-eqz v3, :cond_4

    .line 95
    .line 96
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 97
    .line 98
    .line 99
    move-result-object v3

    .line 100
    check-cast v3, Ljava/lang/String;

    .line 101
    .line 102
    const-string v4, "-"

    .line 103
    .line 104
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v5

    .line 108
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 109
    .line 110
    .line 111
    move-result v4

    .line 112
    if-eqz v4, :cond_3

    .line 113
    .line 114
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    goto :goto_1

    .line 118
    :cond_4
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 119
    .line 120
    .line 121
    move-result-object v2

    .line 122
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 123
    .line 124
    .line 125
    move-result v3

    .line 126
    if-eqz v3, :cond_5

    .line 127
    .line 128
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 129
    .line 130
    .line 131
    move-result-object v3

    .line 132
    check-cast v3, Ljava/lang/String;

    .line 133
    .line 134
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_5
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 139
    .line 140
    .line 141
    move-result v1

    .line 142
    if-nez v1, :cond_6

    .line 143
    .line 144
    new-instance v1, Ljava/io/File;

    .line 145
    .line 146
    iget-object v2, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 147
    .line 148
    const-string v3, "active.json"

    .line 149
    .line 150
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 158
    .line 159
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 160
    .line 161
    .line 162
    move-result-object v0

    .line 163
    invoke-static {v1, v0}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V

    .line 164
    .line 165
    .line 166
    :cond_6
    return-void
.end method

.method u(Ljava/lang/String;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .locals 5

    .line 1
    const-string v0, "sha256"

    .line 2
    .line 3
    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 8
    .line 9
    .line 10
    move-result v1

    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    const-string v1, "author"

    .line 14
    .line 15
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v2

    .line 19
    const-string v3, "publisher"

    .line 20
    .line 21
    invoke-virtual {p2, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    const-string v4, "[A-Za-z0-9_]{3,24}"

    .line 26
    .line 27
    invoke-virtual {v2, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 28
    .line 29
    .line 30
    move-result v4

    .line 31
    if-eqz v4, :cond_0

    .line 32
    .line 33
    new-instance v4, Lorg/json/JSONObject;

    .line 34
    .line 35
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v4, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 39
    .line 40
    .line 41
    move-result-object v0

    .line 42
    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 43
    .line 44
    .line 45
    move-result-object v0

    .line 46
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 51
    .line 52
    .line 53
    move-result-object v0

    .line 54
    const-string v1, "official"

    .line 55
    .line 56
    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 57
    .line 58
    .line 59
    move-result p2

    .line 60
    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 61
    .line 62
    .line 63
    move-result-object p2

    .line 64
    const-string v0, ".publisher.json"

    .line 65
    .line 66
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 67
    .line 68
    .line 69
    move-result-object v0

    .line 70
    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 71
    .line 72
    .line 73
    move-result-object p2

    .line 74
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 75
    .line 76
    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 77
    .line 78
    .line 79
    move-result-object p2

    .line 80
    invoke-static {v0, p2}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {p0, p1}, Lcom/lituty/megacraftpe/d0;->j(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    return-object p1

    .line 88
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 89
    .line 90
    invoke-direct {p1, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    throw p1

    .line 94
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 95
    .line 96
    const-string p2, "publisher_hash"

    .line 97
    .line 98
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 99
    .line 100
    .line 101
    throw p1
.end method

.method v(Ljava/lang/String;)V
    .locals 5

    .line 1
    :try_start_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/d0;->c()Lorg/json/JSONObject;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    new-instance v1, Ljava/util/ArrayList;

    .line 6
    .line 7
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 8
    .line 9
    .line 10
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-eqz v3, :cond_1

    .line 19
    .line 20
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    check-cast v3, Ljava/lang/String;

    .line 25
    .line 26
    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 31
    .line 32
    .line 33
    move-result v4

    .line 34
    if-eqz v4, :cond_0

    .line 35
    .line 36
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :catch_0
    move-exception p1

    .line 41
    goto/16 :goto_5

    .line 42
    .line 43
    :catch_1
    move-exception p1

    .line 44
    goto/16 :goto_6

    .line 45
    .line 46
    :cond_1
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 51
    .line 52
    .line 53
    move-result v3

    .line 54
    if-eqz v3, :cond_2

    .line 55
    .line 56
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 57
    .line 58
    .line 59
    move-result-object v3

    .line 60
    check-cast v3, Ljava/lang/String;

    .line 61
    .line 62
    const-string v4, "-"

    .line 63
    .line 64
    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 65
    .line 66
    .line 67
    goto :goto_1

    .line 68
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    .line 69
    .line 70
    .line 71
    move-result v1

    .line 72
    if-nez v1, :cond_3

    .line 73
    .line 74
    new-instance v1, Ljava/io/File;

    .line 75
    .line 76
    iget-object v2, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 77
    .line 78
    const-string v3, "active.json"

    .line 79
    .line 80
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 81
    .line 82
    .line 83
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    move-result-object v0

    .line 87
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 88
    .line 89
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 90
    .line 91
    .line 92
    move-result-object v0

    .line 93
    invoke-static {v1, v0}, Lcom/lituty/megacraftpe/d0;->e(Ljava/io/File;[B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 94
    .line 95
    .line 96
    :cond_3
    const-string v0, ".publisher.json"

    .line 97
    .line 98
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 99
    .line 100
    .line 101
    move-result-object v0

    .line 102
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 103
    .line 104
    .line 105
    move-result v1

    .line 106
    const-string v2, "storage"

    .line 107
    .line 108
    if-eqz v1, :cond_5

    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 111
    .line 112
    .line 113
    move-result v0

    .line 114
    if-eqz v0, :cond_4

    .line 115
    .line 116
    goto :goto_2

    .line 117
    :cond_4
    new-instance p1, Ljava/io/IOException;

    .line 118
    .line 119
    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 120
    .line 121
    .line 122
    throw p1

    .line 123
    :cond_5
    :goto_2
    new-instance v0, Ljava/io/File;

    .line 124
    .line 125
    new-instance v1, Ljava/io/File;

    .line 126
    .line 127
    iget-object v3, p0, Lcom/lituty/megacraftpe/d0;->a:Ljava/io/File;

    .line 128
    .line 129
    const-string v4, "runtime"

    .line 130
    .line 131
    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 132
    .line 133
    .line 134
    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    .line 136
    .line 137
    invoke-static {v0}, Lcom/lituty/megacraftpe/d0;->i(Ljava/io/File;)V

    .line 138
    .line 139
    .line 140
    const-string v0, ".zip"

    .line 141
    .line 142
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 143
    .line 144
    .line 145
    move-result-object v0

    .line 146
    const-string v1, ".json"

    .line 147
    .line 148
    invoke-direct {p0, p1, v1}, Lcom/lituty/megacraftpe/d0;->k(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    .line 149
    .line 150
    .line 151
    move-result-object p1

    .line 152
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    .line 153
    .line 154
    .line 155
    move-result v1

    .line 156
    if-eqz v1, :cond_7

    .line 157
    .line 158
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 159
    .line 160
    .line 161
    move-result v0

    .line 162
    if-eqz v0, :cond_6

    .line 163
    .line 164
    goto :goto_3

    .line 165
    :cond_6
    new-instance p1, Ljava/io/IOException;

    .line 166
    .line 167
    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 168
    .line 169
    .line 170
    throw p1

    .line 171
    :cond_7
    :goto_3
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 172
    .line 173
    .line 174
    move-result v0

    .line 175
    if-eqz v0, :cond_9

    .line 176
    .line 177
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 178
    .line 179
    .line 180
    move-result p1

    .line 181
    if-eqz p1, :cond_8

    .line 182
    .line 183
    goto :goto_4

    .line 184
    :cond_8
    new-instance p1, Ljava/io/IOException;

    .line 185
    .line 186
    invoke-direct {p1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 187
    .line 188
    .line 189
    throw p1

    .line 190
    :cond_9
    :goto_4
    return-void

    .line 191
    :goto_5
    new-instance v0, Ljava/io/IOException;

    .line 192
    .line 193
    const-string v1, "active_index"

    .line 194
    .line 195
    invoke-direct {v0, v1, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 196
    .line 197
    .line 198
    throw v0

    .line 199
    :goto_6
    goto :goto_8

    .line 200
    :goto_7
    throw p1

    .line 201
    :goto_8
    goto :goto_7
.end method
