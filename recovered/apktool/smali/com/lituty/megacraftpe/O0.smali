.class final Lcom/lituty/megacraftpe/O0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Landroid/app/Activity;

.field private final b:Ljava/io/File;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/util/concurrent/ExecutorService;

.field private volatile f:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, ""

    .line 5
    .line 6
    iput-object v0, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 7
    .line 8
    iput-object v0, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 9
    .line 10
    iput-object p1, p0, Lcom/lituty/megacraftpe/O0;->a:Landroid/app/Activity;

    .line 11
    .line 12
    new-instance v0, Ljava/io/File;

    .line 13
    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    const-string v1, "world-archives"

    .line 19
    .line 20
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 24
    .line 25
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/O0;->l(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/O0;->k(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method public static synthetic c(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/O0;->j(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static e(Ljava/io/InputStream;Ljava/io/OutputStream;JLjava/util/zip/CRC32;)J
    .locals 6

    .line 1
    const/high16 v0, 0x10000

    .line 2
    .line 3
    new-array v0, v0, [B

    .line 4
    .line 5
    const-wide/16 v1, 0x0

    .line 6
    .line 7
    :cond_0
    :goto_0
    invoke-virtual {p0, v0}, Ljava/io/InputStream;->read([B)I

    .line 8
    .line 9
    .line 10
    move-result v3

    .line 11
    const/4 v4, -0x1

    .line 12
    if-eq v3, v4, :cond_3

    .line 13
    .line 14
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 15
    .line 16
    .line 17
    move-result-object v4

    .line 18
    invoke-virtual {v4}, Ljava/lang/Thread;->isInterrupted()Z

    .line 19
    .line 20
    .line 21
    move-result v4

    .line 22
    if-nez v4, :cond_2

    .line 23
    .line 24
    int-to-long v4, v3

    .line 25
    add-long/2addr v1, v4

    .line 26
    cmp-long v4, v1, p2

    .line 27
    .line 28
    if-gtz v4, :cond_1

    .line 29
    .line 30
    const/4 v4, 0x0

    .line 31
    invoke-virtual {p1, v0, v4, v3}, Ljava/io/OutputStream;->write([BII)V

    .line 32
    .line 33
    .line 34
    if-eqz p4, :cond_0

    .line 35
    .line 36
    invoke-virtual {p4, v0, v4, v3}, Ljava/util/zip/CRC32;->update([BII)V

    .line 37
    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_1
    new-instance p0, Ljava/io/IOException;

    .line 41
    .line 42
    const-string p1, "size_limit"

    .line 43
    .line 44
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 45
    .line 46
    .line 47
    throw p0

    .line 48
    :cond_2
    new-instance p0, Ljava/io/InterruptedIOException;

    .line 49
    .line 50
    invoke-direct {p0}, Ljava/io/InterruptedIOException;-><init>()V

    .line 51
    .line 52
    .line 53
    throw p0

    .line 54
    :cond_3
    return-wide v1
.end method

.method private static f(Ljava/io/File;)V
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
    invoke-static {v3}, Lcom/lituty/megacraftpe/O0;->f(Ljava/io/File;)V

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
    return-void
.end method

.method private static g(Ljava/io/File;)V
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_1

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 8
    .line 9
    .line 10
    move-result p0

    .line 11
    if-eqz p0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 15
    .line 16
    const-string v0, "storage"

    .line 17
    .line 18
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 19
    .line 20
    .line 21
    throw p0

    .line 22
    :cond_1
    :goto_0
    return-void
.end method

.method private declared-synchronized h(Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 2

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/O0;->f:Z

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-eqz v0, :cond_0

    .line 6
    .line 7
    const-string p1, ""

    .line 8
    .line 9
    const/4 v0, 0x1

    .line 10
    invoke-direct {p0, p2, v1, v0, p1}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    .line 12
    .line 13
    monitor-exit p0

    .line 14
    return-void

    .line 15
    :catchall_0
    move-exception p1

    .line 16
    goto :goto_1

    .line 17
    :cond_0
    :try_start_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->e:Ljava/util/concurrent/ExecutorService;

    .line 18
    .line 19
    if-nez v0, :cond_1

    .line 20
    .line 21
    new-instance v0, Lcom/lituty/megacraftpe/N0;

    .line 22
    .line 23
    invoke-direct {v0}, Lcom/lituty/megacraftpe/N0;-><init>()V

    .line 24
    .line 25
    .line 26
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    iput-object v0, p0, Lcom/lituty/megacraftpe/O0;->e:Ljava/util/concurrent/ExecutorService;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 31
    .line 32
    :cond_1
    :try_start_2
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->e:Ljava/util/concurrent/ExecutorService;

    .line 33
    .line 34
    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catch_0
    :try_start_3
    const-string p1, "\u041e\u043f\u0435\u0440\u0430\u0446\u0438\u044f \u0441 \u0430\u0440\u0445\u0438\u0432\u043e\u043c \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    .line 39
    .line 40
    invoke-direct {p0, p2, v1, v1, p1}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 41
    .line 42
    .line 43
    :goto_0
    monitor-exit p0

    .line 44
    return-void

    .line 45
    :goto_1
    monitor-exit p0

    .line 46
    throw p1
.end method

.method static i(Ljava/io/File;Ljava/io/File;)V
    .locals 20

    .line 1
    move-object/from16 v1, p1

    .line 2
    .line 3
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->exists()Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-nez v0, :cond_13

    .line 8
    .line 9
    invoke-static/range {p1 .. p1}, Lcom/lituty/megacraftpe/O0;->g(Ljava/io/File;)V

    .line 10
    .line 11
    .line 12
    new-instance v0, Ljava/io/File;

    .line 13
    .line 14
    const-string v2, "region"

    .line 15
    .line 16
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 17
    .line 18
    .line 19
    invoke-static {v0}, Lcom/lituty/megacraftpe/O0;->g(Ljava/io/File;)V

    .line 20
    .line 21
    .line 22
    :try_start_0
    new-instance v2, Ljava/util/zip/ZipFile;

    .line 23
    .line 24
    move-object/from16 v0, p0

    .line 25
    .line 26
    invoke-direct {v2, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    .line 29
    :try_start_1
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->size()I

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    const/16 v3, 0x1000

    .line 34
    .line 35
    if-gt v0, v3, :cond_12

    .line 36
    .line 37
    new-instance v0, Ljava/util/HashSet;

    .line 38
    .line 39
    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 40
    .line 41
    .line 42
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 43
    .line 44
    .line 45
    move-result-object v3

    .line 46
    const/4 v4, 0x0

    .line 47
    const v5, 0x7fffffff

    .line 48
    .line 49
    .line 50
    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 51
    .line 52
    .line 53
    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 54
    const-string v7, "entry_path"

    .line 55
    .line 56
    const/4 v8, 0x0

    .line 57
    const-string v9, "level.dat"

    .line 58
    .line 59
    if-eqz v6, :cond_4

    .line 60
    .line 61
    :try_start_2
    invoke-interface {v3}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 62
    .line 63
    .line 64
    move-result-object v6

    .line 65
    check-cast v6, Ljava/util/zip/ZipEntry;

    .line 66
    .line 67
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 68
    .line 69
    .line 70
    move-result-object v10

    .line 71
    invoke-static {v10}, Lcom/lituty/megacraftpe/O0;->q(Ljava/lang/String;)Z

    .line 72
    .line 73
    .line 74
    move-result v11

    .line 75
    if-eqz v11, :cond_3

    .line 76
    .line 77
    invoke-interface {v0, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v11

    .line 81
    if-eqz v11, :cond_3

    .line 82
    .line 83
    invoke-virtual {v6}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 84
    .line 85
    .line 86
    move-result v6

    .line 87
    if-nez v6, :cond_0

    .line 88
    .line 89
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v6

    .line 93
    if-nez v6, :cond_1

    .line 94
    .line 95
    const-string v6, "[^/]+/level\\.dat"

    .line 96
    .line 97
    invoke-virtual {v10, v6}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 98
    .line 99
    .line 100
    move-result v6

    .line 101
    if-eqz v6, :cond_0

    .line 102
    .line 103
    goto :goto_2

    .line 104
    :catchall_0
    move-exception v0

    .line 105
    :goto_1
    move-object v3, v0

    .line 106
    goto/16 :goto_b

    .line 107
    .line 108
    :cond_1
    :goto_2
    const-string v6, "/"

    .line 109
    .line 110
    invoke-virtual {v10, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v6

    .line 114
    array-length v6, v6

    .line 115
    if-eq v6, v5, :cond_2

    .line 116
    .line 117
    if-ge v6, v5, :cond_0

    .line 118
    .line 119
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    .line 120
    .line 121
    .line 122
    move-result v4

    .line 123
    add-int/lit8 v4, v4, -0x9

    .line 124
    .line 125
    invoke-virtual {v10, v8, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 126
    .line 127
    .line 128
    move-result-object v4

    .line 129
    move v5, v6

    .line 130
    goto :goto_0

    .line 131
    :cond_2
    new-instance v0, Ljava/io/IOException;

    .line 132
    .line 133
    const-string v3, "\u041c\u0438\u0440: \u0432 ZIP \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u0440\u043e\u0432"

    .line 134
    .line 135
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 136
    .line 137
    .line 138
    throw v0

    .line 139
    :cond_3
    new-instance v0, Ljava/io/IOException;

    .line 140
    .line 141
    invoke-direct {v0, v7}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 142
    .line 143
    .line 144
    throw v0

    .line 145
    :cond_4
    if-eqz v4, :cond_11

    .line 146
    .line 147
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    .line 148
    .line 149
    .line 150
    move-result-object v0

    .line 151
    const-wide/16 v5, 0x0

    .line 152
    .line 153
    move-wide v10, v5

    .line 154
    :goto_3
    invoke-interface {v0}, Ljava/util/Enumeration;->hasMoreElements()Z

    .line 155
    .line 156
    .line 157
    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 158
    if-eqz v3, :cond_f

    .line 159
    .line 160
    :try_start_3
    invoke-interface {v0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    .line 161
    .line 162
    .line 163
    move-result-object v3

    .line 164
    check-cast v3, Ljava/util/zip/ZipEntry;

    .line 165
    .line 166
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    .line 167
    .line 168
    .line 169
    move-result-object v12

    .line 170
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    .line 171
    .line 172
    .line 173
    move-result v13

    .line 174
    if-nez v13, :cond_5

    .line 175
    .line 176
    invoke-virtual {v12, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 177
    .line 178
    .line 179
    move-result v13

    .line 180
    if-nez v13, :cond_6

    .line 181
    .line 182
    :cond_5
    :goto_4
    move-object/from16 p0, v0

    .line 183
    .line 184
    move-object v13, v7

    .line 185
    goto/16 :goto_7

    .line 186
    .line 187
    :cond_6
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    .line 188
    .line 189
    .line 190
    move-result v13

    .line 191
    invoke-virtual {v12, v13}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 192
    .line 193
    .line 194
    move-result-object v12

    .line 195
    invoke-virtual {v12, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 196
    .line 197
    .line 198
    move-result v13

    .line 199
    const-string v14, "region/r\\.-?[0-9]{1,7}\\.-?[0-9]{1,7}\\.mc[ra]"

    .line 200
    .line 201
    invoke-virtual {v12, v14}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 202
    .line 203
    .line 204
    move-result v14

    .line 205
    if-nez v13, :cond_7

    .line 206
    .line 207
    if-nez v14, :cond_7

    .line 208
    .line 209
    goto :goto_4

    .line 210
    :cond_7
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 211
    .line 212
    .line 213
    move-result-wide v15

    .line 214
    cmp-long v17, v15, v5

    .line 215
    .line 216
    if-ltz v17, :cond_e

    .line 217
    .line 218
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 219
    .line 220
    .line 221
    move-result-wide v15

    .line 222
    if-eqz v13, :cond_8

    .line 223
    .line 224
    const-wide/32 v17, 0x20000

    .line 225
    .line 226
    .line 227
    goto :goto_5

    .line 228
    :cond_8
    const-wide/32 v17, 0x10000000

    .line 229
    .line 230
    .line 231
    :goto_5
    cmp-long v13, v15, v17

    .line 232
    .line 233
    if-gtz v13, :cond_e

    .line 234
    .line 235
    new-instance v13, Ljava/io/File;

    .line 236
    .line 237
    invoke-direct {v13, v1, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    new-instance v12, Ljava/lang/StringBuilder;

    .line 241
    .line 242
    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    .line 243
    .line 244
    .line 245
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 246
    .line 247
    .line 248
    move-result-object v15

    .line 249
    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 250
    .line 251
    .line 252
    sget-object v15, Ljava/io/File;->separator:Ljava/lang/String;

    .line 253
    .line 254
    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 255
    .line 256
    .line 257
    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v12

    .line 261
    invoke-virtual {v13}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    .line 262
    .line 263
    .line 264
    move-result-object v15

    .line 265
    invoke-virtual {v15, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 266
    .line 267
    .line 268
    move-result v12

    .line 269
    if-eqz v12, :cond_d

    .line 270
    .line 271
    new-instance v12, Ljava/util/zip/CRC32;

    .line 272
    .line 273
    invoke-direct {v12}, Ljava/util/zip/CRC32;-><init>()V

    .line 274
    .line 275
    .line 276
    invoke-virtual {v2, v3}, Ljava/util/zip/ZipFile;->getInputStream(Ljava/util/zip/ZipEntry;)Ljava/io/InputStream;

    .line 277
    .line 278
    .line 279
    move-result-object v15
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 280
    :try_start_4
    new-instance v5, Ljava/io/FileOutputStream;

    .line 281
    .line 282
    invoke-direct {v5, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 283
    .line 284
    .line 285
    move-object/from16 p0, v0

    .line 286
    .line 287
    :try_start_5
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 288
    .line 289
    .line 290
    move-result-wide v0

    .line 291
    const-wide/32 v18, 0x20000000

    .line 292
    .line 293
    .line 294
    move-object v13, v7

    .line 295
    sub-long v6, v18, v10

    .line 296
    .line 297
    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    .line 298
    .line 299
    .line 300
    move-result-wide v0

    .line 301
    invoke-static {v15, v5, v0, v1, v12}, Lcom/lituty/megacraftpe/O0;->e(Ljava/io/InputStream;Ljava/io/OutputStream;JLjava/util/zip/CRC32;)J

    .line 302
    .line 303
    .line 304
    move-result-wide v0

    .line 305
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 306
    .line 307
    .line 308
    move-result-object v6

    .line 309
    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    .line 310
    .line 311
    .line 312
    :try_start_6
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 313
    .line 314
    .line 315
    if-eqz v15, :cond_9

    .line 316
    .line 317
    :try_start_7
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V

    .line 318
    .line 319
    .line 320
    goto :goto_6

    .line 321
    :catchall_1
    move-exception v0

    .line 322
    move-object/from16 v1, p1

    .line 323
    .line 324
    goto/16 :goto_1

    .line 325
    .line 326
    :cond_9
    :goto_6
    add-long/2addr v10, v0

    .line 327
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getSize()J

    .line 328
    .line 329
    .line 330
    move-result-wide v5

    .line 331
    cmp-long v7, v0, v5

    .line 332
    .line 333
    if-nez v7, :cond_b

    .line 334
    .line 335
    invoke-virtual {v12}, Ljava/util/zip/CRC32;->getValue()J

    .line 336
    .line 337
    .line 338
    move-result-wide v0

    .line 339
    invoke-virtual {v3}, Ljava/util/zip/ZipEntry;->getCrc()J

    .line 340
    .line 341
    .line 342
    move-result-wide v5

    .line 343
    cmp-long v3, v0, v5

    .line 344
    .line 345
    if-nez v3, :cond_b

    .line 346
    .line 347
    cmp-long v0, v10, v18

    .line 348
    .line 349
    if-gtz v0, :cond_b

    .line 350
    .line 351
    if-eqz v14, :cond_a

    .line 352
    .line 353
    add-int/lit8 v8, v8, 0x1

    .line 354
    .line 355
    :cond_a
    :goto_7
    move-object/from16 v0, p0

    .line 356
    .line 357
    move-object/from16 v1, p1

    .line 358
    .line 359
    move-object v7, v13

    .line 360
    const-wide/16 v5, 0x0

    .line 361
    .line 362
    goto/16 :goto_3

    .line 363
    .line 364
    :cond_b
    new-instance v0, Ljava/io/IOException;

    .line 365
    .line 366
    const-string v1, "zip_crc"

    .line 367
    .line 368
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 369
    .line 370
    .line 371
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    .line 372
    :catchall_2
    move-exception v0

    .line 373
    move-object v1, v0

    .line 374
    goto :goto_9

    .line 375
    :catchall_3
    move-exception v0

    .line 376
    move-object v1, v0

    .line 377
    :try_start_8
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 378
    .line 379
    .line 380
    goto :goto_8

    .line 381
    :catchall_4
    move-exception v0

    .line 382
    move-object v3, v0

    .line 383
    :try_start_9
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 384
    .line 385
    .line 386
    :goto_8
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 387
    :goto_9
    if-eqz v15, :cond_c

    .line 388
    .line 389
    :try_start_a
    invoke-virtual {v15}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    .line 390
    .line 391
    .line 392
    goto :goto_a

    .line 393
    :catchall_5
    move-exception v0

    .line 394
    move-object v3, v0

    .line 395
    :try_start_b
    invoke-virtual {v1, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 396
    .line 397
    .line 398
    :cond_c
    :goto_a
    throw v1

    .line 399
    :cond_d
    move-object v13, v7

    .line 400
    new-instance v0, Ljava/io/IOException;

    .line 401
    .line 402
    invoke-direct {v0, v13}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 403
    .line 404
    .line 405
    throw v0

    .line 406
    :cond_e
    new-instance v0, Ljava/io/IOException;

    .line 407
    .line 408
    const-string v1, "entry_size"

    .line 409
    .line 410
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 411
    .line 412
    .line 413
    throw v0

    .line 414
    :cond_f
    new-instance v0, Ljava/io/File;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_1

    .line 415
    .line 416
    move-object/from16 v1, p1

    .line 417
    .line 418
    :try_start_c
    invoke-direct {v0, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    .line 422
    .line 423
    .line 424
    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    .line 425
    if-eqz v0, :cond_10

    .line 426
    .line 427
    if-eqz v8, :cond_10

    .line 428
    .line 429
    :try_start_d
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_0

    .line 430
    .line 431
    .line 432
    return-void

    .line 433
    :catch_0
    move-exception v0

    .line 434
    goto :goto_d

    .line 435
    :cond_10
    :try_start_e
    new-instance v0, Ljava/io/IOException;

    .line 436
    .line 437
    const-string v3, "\u041c\u0438\u0440: \u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 region/*.mcr \u0438\u043b\u0438 *.mca"

    .line 438
    .line 439
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 440
    .line 441
    .line 442
    throw v0

    .line 443
    :cond_11
    new-instance v0, Ljava/io/IOException;

    .line 444
    .line 445
    const-string v3, "\u041c\u0438\u0440: \u0432 ZIP \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d level.dat"

    .line 446
    .line 447
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 448
    .line 449
    .line 450
    throw v0

    .line 451
    :cond_12
    new-instance v0, Ljava/io/IOException;

    .line 452
    .line 453
    const-string v3, "entries_limit"

    .line 454
    .line 455
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 456
    .line 457
    .line 458
    throw v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_0

    .line 459
    :goto_b
    :try_start_f
    invoke-virtual {v2}, Ljava/util/zip/ZipFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 460
    .line 461
    .line 462
    goto :goto_c

    .line 463
    :catchall_6
    move-exception v0

    .line 464
    move-object v2, v0

    .line 465
    :try_start_10
    invoke-virtual {v3, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 466
    .line 467
    .line 468
    :goto_c
    throw v3
    :try_end_10
    .catch Ljava/io/IOException; {:try_start_10 .. :try_end_10} :catch_0

    .line 469
    :goto_d
    invoke-static/range {p1 .. p1}, Lcom/lituty/megacraftpe/O0;->f(Ljava/io/File;)V

    .line 470
    .line 471
    .line 472
    throw v0

    .line 473
    :cond_13
    new-instance v0, Ljava/io/IOException;

    .line 474
    .line 475
    const-string v1, "import_exists"

    .line 476
    .line 477
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 478
    .line 479
    .line 480
    goto :goto_f

    .line 481
    :goto_e
    throw v0

    .line 482
    :goto_f
    goto :goto_e
.end method

.method private synthetic j(Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V
    .locals 10

    .line 1
    const-string v0, "save"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    const-string v0, ""

    .line 8
    .line 9
    const/4 v1, 0x1

    .line 10
    const/4 v2, 0x0

    .line 11
    const-wide/32 v3, 0x8000000

    .line 12
    .line 13
    .line 14
    const/4 v5, 0x0

    .line 15
    if-eqz p1, :cond_2

    .line 16
    .line 17
    :try_start_0
    new-instance p1, Ljava/io/FileInputStream;

    .line 18
    .line 19
    new-instance v6, Ljava/io/File;

    .line 20
    .line 21
    iget-object v7, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 22
    .line 23
    new-instance v8, Ljava/lang/StringBuilder;

    .line 24
    .line 25
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 26
    .line 27
    .line 28
    const-string v9, "world-"

    .line 29
    .line 30
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 31
    .line 32
    .line 33
    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 34
    .line 35
    .line 36
    const-string v9, ".zip"

    .line 37
    .line 38
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object v8

    .line 45
    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    invoke-direct {p1, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    .line 50
    .line 51
    :try_start_1
    iget-object v6, p0, Lcom/lituty/megacraftpe/O0;->a:Landroid/app/Activity;

    .line 52
    .line 53
    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 54
    .line 55
    .line 56
    move-result-object v6

    .line 57
    const-string v7, "wt"

    .line 58
    .line 59
    invoke-virtual {v6, p3, v7}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    .line 60
    .line 61
    .line 62
    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 63
    if-eqz p3, :cond_0

    .line 64
    .line 65
    :try_start_2
    invoke-static {p1, p3, v3, v4, v2}, Lcom/lituty/megacraftpe/O0;->e(Ljava/io/InputStream;Ljava/io/OutputStream;JLjava/util/zip/CRC32;)J

    .line 66
    .line 67
    .line 68
    invoke-direct {p0, p2, v1, v5, v0}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 69
    .line 70
    .line 71
    :try_start_3
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 72
    .line 73
    .line 74
    :try_start_4
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 75
    .line 76
    .line 77
    goto/16 :goto_b

    .line 78
    .line 79
    :catchall_0
    move-exception p3

    .line 80
    goto :goto_2

    .line 81
    :catchall_1
    move-exception v0

    .line 82
    goto :goto_0

    .line 83
    :cond_0
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    .line 84
    .line 85
    const-string v1, "empty_output"

    .line 86
    .line 87
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 91
    :goto_0
    if-eqz p3, :cond_1

    .line 92
    .line 93
    :try_start_6
    invoke-virtual {p3}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 94
    .line 95
    .line 96
    goto :goto_1

    .line 97
    :catchall_2
    move-exception p3

    .line 98
    :try_start_7
    invoke-virtual {v0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 99
    .line 100
    .line 101
    :cond_1
    :goto_1
    throw v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 102
    :goto_2
    :try_start_8
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    .line 103
    .line 104
    .line 105
    goto :goto_3

    .line 106
    :catchall_3
    move-exception p1

    .line 107
    :try_start_9
    invoke-virtual {p3, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 108
    .line 109
    .line 110
    :goto_3
    throw p3
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    .line 111
    :catch_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c ZIP. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0435 \u043c\u0435\u0441\u0442\u043e"

    .line 112
    .line 113
    invoke-direct {p0, p2, v5, v5, p1}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V

    .line 114
    .line 115
    .line 116
    goto/16 :goto_b

    .line 117
    .line 118
    :cond_2
    new-instance p1, Ljava/io/File;

    .line 119
    .line 120
    iget-object v6, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 121
    .line 122
    new-instance v7, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    const-string v8, ".input.zip"

    .line 131
    .line 132
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    .line 134
    .line 135
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 136
    .line 137
    .line 138
    move-result-object v7

    .line 139
    invoke-direct {p1, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 140
    .line 141
    .line 142
    new-instance v6, Ljava/io/File;

    .line 143
    .line 144
    iget-object v7, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 145
    .line 146
    new-instance v8, Ljava/lang/StringBuilder;

    .line 147
    .line 148
    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 149
    .line 150
    .line 151
    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 152
    .line 153
    .line 154
    const-string v9, ".import"

    .line 155
    .line 156
    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 160
    .line 161
    .line 162
    move-result-object v8

    .line 163
    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 164
    .line 165
    .line 166
    :try_start_a
    iget-object v7, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 167
    .line 168
    invoke-static {v7}, Lcom/lituty/megacraftpe/O0;->g(Ljava/io/File;)V

    .line 169
    .line 170
    .line 171
    iget-object v7, p0, Lcom/lituty/megacraftpe/O0;->a:Landroid/app/Activity;

    .line 172
    .line 173
    invoke-virtual {v7}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 174
    .line 175
    .line 176
    move-result-object v7

    .line 177
    invoke-virtual {v7, p3}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 178
    .line 179
    .line 180
    move-result-object p3
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    .line 181
    :try_start_b
    new-instance v7, Ljava/io/FileOutputStream;

    .line 182
    .line 183
    invoke-direct {v7, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 184
    .line 185
    .line 186
    if-eqz p3, :cond_3

    .line 187
    .line 188
    :try_start_c
    invoke-static {p3, v7, v3, v4, v2}, Lcom/lituty/megacraftpe/O0;->e(Ljava/io/InputStream;Ljava/io/OutputStream;JLjava/util/zip/CRC32;)J

    .line 189
    .line 190
    .line 191
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 192
    .line 193
    .line 194
    move-result-object v2

    .line 195
    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 196
    .line 197
    .line 198
    :try_start_d
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_5

    .line 199
    .line 200
    .line 201
    :try_start_e
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V

    .line 202
    .line 203
    .line 204
    invoke-static {p1, v6}, Lcom/lituty/megacraftpe/O0;->i(Ljava/io/File;Ljava/io/File;)V

    .line 205
    .line 206
    .line 207
    invoke-direct {p0, p2, v1, v5, v0}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_e} :catch_1
    .catchall {:try_start_e .. :try_end_e} :catchall_4

    .line 208
    .line 209
    .line 210
    :goto_4
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 211
    .line 212
    .line 213
    goto :goto_b

    .line 214
    :catchall_4
    move-exception p2

    .line 215
    goto :goto_c

    .line 216
    :catch_1
    move-exception p3

    .line 217
    goto :goto_9

    .line 218
    :catchall_5
    move-exception v0

    .line 219
    goto :goto_7

    .line 220
    :catchall_6
    move-exception v0

    .line 221
    goto :goto_5

    .line 222
    :cond_3
    :try_start_f
    new-instance v0, Ljava/io/IOException;

    .line 223
    .line 224
    const-string v1, "empty_input"

    .line 225
    .line 226
    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 227
    .line 228
    .line 229
    throw v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_6

    .line 230
    :goto_5
    :try_start_10
    invoke-virtual {v7}, Ljava/io/FileOutputStream;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_7

    .line 231
    .line 232
    .line 233
    goto :goto_6

    .line 234
    :catchall_7
    move-exception v1

    .line 235
    :try_start_11
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 236
    .line 237
    .line 238
    :goto_6
    throw v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_5

    .line 239
    :goto_7
    if-eqz p3, :cond_4

    .line 240
    .line 241
    :try_start_12
    invoke-virtual {p3}, Ljava/io/InputStream;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_8

    .line 242
    .line 243
    .line 244
    goto :goto_8

    .line 245
    :catchall_8
    move-exception p3

    .line 246
    :try_start_13
    invoke-virtual {v0, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 247
    .line 248
    .line 249
    :cond_4
    :goto_8
    throw v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_13} :catch_1
    .catchall {:try_start_13 .. :try_end_13} :catchall_4

    .line 250
    :goto_9
    :try_start_14
    invoke-static {v6}, Lcom/lituty/megacraftpe/O0;->f(Ljava/io/File;)V

    .line 251
    .line 252
    .line 253
    invoke-virtual {p3}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 254
    .line 255
    .line 256
    move-result-object p3

    .line 257
    if-eqz p3, :cond_5

    .line 258
    .line 259
    const-string v0, "\u041c\u0438\u0440:"

    .line 260
    .line 261
    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 262
    .line 263
    .line 264
    move-result v0

    .line 265
    if-eqz v0, :cond_5

    .line 266
    .line 267
    goto :goto_a

    .line 268
    :cond_5
    const-string p3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c ZIP \u043c\u0438\u0440\u0430 McRegion/Anvil"

    .line 269
    .line 270
    :goto_a
    invoke-direct {p0, p2, v5, v5, p3}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_4

    .line 271
    .line 272
    .line 273
    goto :goto_4

    .line 274
    :goto_b
    return-void

    .line 275
    :goto_c
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 276
    .line 277
    .line 278
    goto :goto_e

    .line 279
    :goto_d
    throw p2

    .line 280
    :goto_e
    goto :goto_d
.end method

.method private static synthetic k(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-WorldFiles"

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

.method private synthetic l(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/O0;->f:Z

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-nez v0, :cond_8

    .line 5
    .line 6
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 9
    .line 10
    .line 11
    move-result v0

    .line 12
    if-nez v0, :cond_0

    .line 13
    .line 14
    goto/16 :goto_6

    .line 15
    .line 16
    :cond_0
    :try_start_0
    const-string v0, "/save"

    .line 17
    .line 18
    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 19
    .line 20
    .line 21
    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 22
    const-string v0, ".zip"

    .line 23
    .line 24
    if-eqz p2, :cond_2

    .line 25
    .line 26
    :try_start_1
    new-instance v2, Ljava/io/File;

    .line 27
    .line 28
    iget-object v3, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 29
    .line 30
    new-instance v4, Ljava/lang/StringBuilder;

    .line 31
    .line 32
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 33
    .line 34
    .line 35
    const-string v5, "world-"

    .line 36
    .line 37
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 38
    .line 39
    .line 40
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 41
    .line 42
    .line 43
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 44
    .line 45
    .line 46
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 47
    .line 48
    .line 49
    move-result-object v4

    .line 50
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    .line 54
    .line 55
    .line 56
    move-result v2

    .line 57
    if-eqz v2, :cond_1

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_1
    new-instance p2, Ljava/io/IOException;

    .line 61
    .line 62
    const-string p3, "\u0410\u0440\u0445\u0438\u0432 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d"

    .line 63
    .line 64
    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    throw p2

    .line 68
    :cond_2
    :goto_0
    new-instance v2, Landroid/content/Intent;

    .line 69
    .line 70
    if-eqz p2, :cond_3

    .line 71
    .line 72
    const-string v3, "android.intent.action.CREATE_DOCUMENT"

    .line 73
    .line 74
    goto :goto_1

    .line 75
    :cond_3
    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    .line 76
    .line 77
    :goto_1
    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 78
    .line 79
    .line 80
    const-string v3, "android.intent.category.OPENABLE"

    .line 81
    .line 82
    invoke-virtual {v2, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 83
    .line 84
    .line 85
    const-string v3, "application/zip"

    .line 86
    .line 87
    if-eqz p2, :cond_5

    .line 88
    .line 89
    :try_start_2
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 90
    .line 91
    .line 92
    const-string v3, "name"

    .line 93
    .line 94
    const-string v4, "MegaCraft"

    .line 95
    .line 96
    invoke-virtual {p3, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object p3

    .line 100
    const-string v3, "[\\p{Cntrl}/\\\\:*?\"<>|]"

    .line 101
    .line 102
    const-string v4, "_"

    .line 103
    .line 104
    invoke-virtual {p3, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object p3

    .line 108
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 109
    .line 110
    .line 111
    move-result v3

    .line 112
    const/16 v4, 0x50

    .line 113
    .line 114
    if-le v3, v4, :cond_4

    .line 115
    .line 116
    invoke-virtual {p3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 117
    .line 118
    .line 119
    move-result-object p3

    .line 120
    :cond_4
    const-string v3, "android.intent.extra.TITLE"

    .line 121
    .line 122
    new-instance v4, Ljava/lang/StringBuilder;

    .line 123
    .line 124
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 125
    .line 126
    .line 127
    invoke-virtual {v4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 128
    .line 129
    .line 130
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 134
    .line 135
    .line 136
    move-result-object p3

    .line 137
    invoke-virtual {v2, v3, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 138
    .line 139
    .line 140
    const/4 p3, 0x2

    .line 141
    invoke-virtual {v2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 142
    .line 143
    .line 144
    goto :goto_2

    .line 145
    :cond_5
    const-string p3, "*/*"

    .line 146
    .line 147
    invoke-virtual {v2, p3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 148
    .line 149
    .line 150
    const-string p3, "android.intent.extra.MIME_TYPES"

    .line 151
    .line 152
    const-string v0, "application/x-zip-compressed"

    .line 153
    .line 154
    const-string v4, "application/octet-stream"

    .line 155
    .line 156
    filled-new-array {v3, v0, v4}, [Ljava/lang/String;

    .line 157
    .line 158
    .line 159
    move-result-object v0

    .line 160
    invoke-virtual {v2, p3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 161
    .line 162
    .line 163
    const/4 p3, 0x1

    .line 164
    invoke-virtual {v2, p3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 165
    .line 166
    .line 167
    :goto_2
    iput-object p1, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 168
    .line 169
    if-eqz p2, :cond_6

    .line 170
    .line 171
    const-string p3, "save"

    .line 172
    .line 173
    goto :goto_3

    .line 174
    :cond_6
    const-string p3, "import"

    .line 175
    .line 176
    :goto_3
    iput-object p3, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 177
    .line 178
    iget-object p3, p0, Lcom/lituty/megacraftpe/O0;->a:Landroid/app/Activity;

    .line 179
    .line 180
    if-eqz p2, :cond_7

    .line 181
    .line 182
    const/16 p2, 0x3ec

    .line 183
    .line 184
    goto :goto_4

    .line 185
    :cond_7
    const/16 p2, 0x3eb

    .line 186
    .line 187
    :goto_4
    invoke-virtual {p3, v2, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 188
    .line 189
    .line 190
    goto :goto_5

    .line 191
    :catch_0
    const-string p2, ""

    .line 192
    .line 193
    iput-object p2, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 194
    .line 195
    iput-object p2, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 196
    .line 197
    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0432\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u0430"

    .line 198
    .line 199
    invoke-direct {p0, p1, v1, v1, p2}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V

    .line 200
    .line 201
    .line 202
    :goto_5
    return-void

    .line 203
    :cond_8
    :goto_6
    const-string p2, "\u0424\u0430\u0439\u043b\u043e\u0432\u043e\u0435 \u043e\u043a\u043d\u043e \u0443\u0436\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u043e"

    .line 204
    .line 205
    invoke-direct {p0, p1, v1, v1, p2}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V

    .line 206
    .line 207
    .line 208
    return-void
.end method

.method private o(Ljava/lang/String;ZZLjava/lang/String;)V
    .locals 5

    .line 1
    const-string v0, "bridge-"

    .line 2
    .line 3
    invoke-static {p1}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    if-nez v1, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 11
    .line 12
    invoke-static {v1}, Lcom/lituty/megacraftpe/O0;->g(Ljava/io/File;)V

    .line 13
    .line 14
    .line 15
    new-instance v1, Ljava/io/File;

    .line 16
    .line 17
    iget-object v2, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 18
    .line 19
    new-instance v3, Ljava/lang/StringBuilder;

    .line 20
    .line 21
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 22
    .line 23
    .line 24
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 25
    .line 26
    .line 27
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 28
    .line 29
    .line 30
    const-string v4, ".json"

    .line 31
    .line 32
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 33
    .line 34
    .line 35
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 40
    .line 41
    .line 42
    new-instance v2, Ljava/io/File;

    .line 43
    .line 44
    iget-object v3, p0, Lcom/lituty/megacraftpe/O0;->b:Ljava/io/File;

    .line 45
    .line 46
    new-instance v4, Ljava/lang/StringBuilder;

    .line 47
    .line 48
    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 49
    .line 50
    .line 51
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 52
    .line 53
    .line 54
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    const-string p1, ".part"

    .line 58
    .line 59
    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 60
    .line 61
    .line 62
    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    invoke-direct {v2, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    new-instance p1, Lorg/json/JSONObject;

    .line 70
    .line 71
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 72
    .line 73
    .line 74
    const-string v0, "ok"

    .line 75
    .line 76
    invoke-virtual {p1, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    const-string p2, "cancelled"

    .line 81
    .line 82
    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 83
    .line 84
    .line 85
    move-result-object p1

    .line 86
    const-string p2, "error"

    .line 87
    .line 88
    invoke-virtual {p1, p2, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 93
    .line 94
    .line 95
    move-result-object p1

    .line 96
    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 97
    .line 98
    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 99
    .line 100
    .line 101
    move-result-object p1

    .line 102
    new-instance p2, Ljava/io/FileOutputStream;

    .line 103
    .line 104
    invoke-direct {p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 105
    .line 106
    .line 107
    :try_start_1
    invoke-virtual {p2, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 108
    .line 109
    .line 110
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 111
    .line 112
    .line 113
    move-result-object p1

    .line 114
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 115
    .line 116
    .line 117
    :try_start_2
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V

    .line 118
    .line 119
    .line 120
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 121
    .line 122
    .line 123
    move-result p1

    .line 124
    if-nez p1, :cond_1

    .line 125
    .line 126
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 127
    .line 128
    .line 129
    goto :goto_1

    .line 130
    :catchall_0
    move-exception p1

    .line 131
    :try_start_3
    invoke-virtual {p2}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 132
    .line 133
    .line 134
    goto :goto_0

    .line 135
    :catchall_1
    move-exception p2

    .line 136
    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 137
    .line 138
    .line 139
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    .line 140
    :catch_0
    :cond_1
    :goto_1
    return-void
.end method

.method static p(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    .line 1
    const-string v0, "POST"

    .line 2
    .line 3
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 4
    .line 5
    .line 6
    move-result p0

    .line 7
    if-eqz p0, :cond_1

    .line 8
    .line 9
    const-string p0, "/local/worlds/import"

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 12
    .line 13
    .line 14
    move-result p0

    .line 15
    if-nez p0, :cond_0

    .line 16
    .line 17
    const-string p0, "/local/worlds/save"

    .line 18
    .line 19
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result p0

    .line 23
    if-eqz p0, :cond_1

    .line 24
    .line 25
    :cond_0
    const/4 p0, 0x1

    .line 26
    goto :goto_0

    .line 27
    :cond_1
    const/4 p0, 0x0

    .line 28
    :goto_0
    return p0
.end method

.method private static q(Ljava/lang/String;)Z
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

.method private static s(Ljava/lang/String;)Z
    .locals 1

    .line 1
    if-eqz p0, :cond_0

    .line 2
    .line 3
    const-string v0, "[a-f0-9]{32}"

    .line 4
    .line 5
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 6
    .line 7
    .line 8
    move-result p0

    .line 9
    if-eqz p0, :cond_0

    .line 10
    .line 11
    const/4 p0, 0x1

    .line 12
    goto :goto_0

    .line 13
    :cond_0
    const/4 p0, 0x0

    .line 14
    :goto_0
    return p0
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
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/O0;->f:Z

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->e:Ljava/util/concurrent/ExecutorService;

    .line 6
    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 10
    .line 11
    .line 12
    goto :goto_0

    .line 13
    :catchall_0
    move-exception v0

    .line 14
    goto :goto_1

    .line 15
    :cond_0
    :goto_0
    monitor-exit p0

    .line 16
    return-void

    .line 17
    :goto_1
    monitor-exit p0

    .line 18
    throw v0
.end method

.method d(IILandroid/content/Intent;)Z
    .locals 5

    .line 1
    const/16 v0, 0x3eb

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eq p1, v0, :cond_0

    .line 5
    .line 6
    const/16 v0, 0x3ec

    .line 7
    .line 8
    if-eq p1, v0, :cond_0

    .line 9
    .line 10
    return v1

    .line 11
    :cond_0
    iget-object p1, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 14
    .line 15
    const-string v2, ""

    .line 16
    .line 17
    iput-object v2, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 18
    .line 19
    iput-object v2, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 20
    .line 21
    invoke-static {p1}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    const/4 v4, 0x1

    .line 26
    if-nez v3, :cond_1

    .line 27
    .line 28
    return v4

    .line 29
    :cond_1
    if-nez p3, :cond_2

    .line 30
    .line 31
    const/4 p3, 0x0

    .line 32
    goto :goto_0

    .line 33
    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 34
    .line 35
    .line 36
    move-result-object p3

    .line 37
    :goto_0
    const/4 v3, -0x1

    .line 38
    if-ne p2, v3, :cond_4

    .line 39
    .line 40
    if-nez p3, :cond_3

    .line 41
    .line 42
    goto :goto_1

    .line 43
    :cond_3
    new-instance p2, Lcom/lituty/megacraftpe/L0;

    .line 44
    .line 45
    invoke-direct {p2, p0, v0, p1, p3}, Lcom/lituty/megacraftpe/L0;-><init>(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Landroid/net/Uri;)V

    .line 46
    .line 47
    .line 48
    invoke-direct {p0, p2, p1}, Lcom/lituty/megacraftpe/O0;->h(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    return v4

    .line 52
    :cond_4
    :goto_1
    invoke-direct {p0, p1, v1, v4, v2}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V

    .line 53
    .line 54
    .line 55
    return v4
.end method

.method m(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    .line 4
    .line 5
    invoke-direct {v1, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    const-string v2, "id"

    .line 9
    .line 10
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-static {v0}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 15
    .line 16
    .line 17
    move-result v2

    .line 18
    if-eqz v2, :cond_0

    .line 19
    .line 20
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    .line 21
    .line 22
    .line 23
    move-result p2

    .line 24
    const/16 v2, 0x1000

    .line 25
    .line 26
    if-gt p2, v2, :cond_0

    .line 27
    .line 28
    iget-object p2, p0, Lcom/lituty/megacraftpe/O0;->a:Landroid/app/Activity;

    .line 29
    .line 30
    new-instance v2, Lcom/lituty/megacraftpe/M0;

    .line 31
    .line 32
    invoke-direct {v2, p0, v0, p1, v1}, Lcom/lituty/megacraftpe/M0;-><init>(Lcom/lituty/megacraftpe/O0;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 33
    .line 34
    .line 35
    invoke-virtual {p2, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 36
    .line 37
    .line 38
    goto :goto_1

    .line 39
    :catch_0
    nop

    .line 40
    goto :goto_0

    .line 41
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 42
    .line 43
    const-string p2, "invalid_request"

    .line 44
    .line 45
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 49
    :goto_0
    invoke-static {v0}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 50
    .line 51
    .line 52
    move-result p1

    .line 53
    if-eqz p1, :cond_1

    .line 54
    .line 55
    const-string p1, "\u041d\u0435\u043a\u043e\u0440\u0440\u0435\u043a\u0442\u043d\u044b\u0439 \u0437\u0430\u043f\u0440\u043e\u0441 \u0430\u0440\u0445\u0438\u0432\u0430"

    .line 56
    .line 57
    const/4 p2, 0x0

    .line 58
    invoke-direct {p0, v0, p2, p2, p1}, Lcom/lituty/megacraftpe/O0;->o(Ljava/lang/String;ZZLjava/lang/String;)V

    .line 59
    .line 60
    .line 61
    :cond_1
    :goto_1
    return-void
.end method

.method n(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    const-string v0, "megacraft.worldFileId"

    .line 2
    .line 3
    const-string v1, ""

    .line 4
    .line 5
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object v0

    .line 9
    invoke-static {v0}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    if-eqz v2, :cond_0

    .line 14
    .line 15
    iput-object v0, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 16
    .line 17
    const-string v0, "megacraft.worldFileOperation"

    .line 18
    .line 19
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    iput-object p1, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 24
    .line 25
    :cond_0
    return-void
.end method

.method r(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/lituty/megacraftpe/O0;->s(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    if-eqz v0, :cond_0

    .line 8
    .line 9
    const-string v0, "megacraft.worldFileId"

    .line 10
    .line 11
    iget-object v1, p0, Lcom/lituty/megacraftpe/O0;->c:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v0, "megacraft.worldFileOperation"

    .line 17
    .line 18
    iget-object v1, p0, Lcom/lituty/megacraftpe/O0;->d:Ljava/lang/String;

    .line 19
    .line 20
    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 21
    .line 22
    .line 23
    :cond_0
    return-void
.end method
