.class final Lcom/lituty/megacraftpe/K0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Ljava/io/File;

.field private final b:Ljava/io/File;

.field private final c:Lcom/lituty/megacraftpe/d0;

.field private final d:Ljava/util/concurrent/ThreadPoolExecutor;

.field private final e:Ljava/util/concurrent/ArrayBlockingQueue;

.field private volatile f:J

.field private volatile g:Z

.field private h:J

.field private i:J

.field private j:J

.field private k:J

.field private l:J

.field private m:Ljava/lang/String;

.field private n:Ljava/lang/String;

.field private o:Ljava/io/FileOutputStream;

.field private p:Ljava/security/MessageDigest;

.field private q:Z

.field private r:Z

.field private s:Z


# direct methods
.method constructor <init>(Ljava/io/File;)V
    .locals 11

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 5
    .line 6
    const/16 v1, 0x40

    .line 7
    .line 8
    invoke-direct {v0, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 9
    .line 10
    .line 11
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 12
    .line 13
    const-wide/16 v2, -0x1

    .line 14
    .line 15
    iput-wide v2, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 16
    .line 17
    iput-wide v2, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 18
    .line 19
    const-string v0, ""

    .line 20
    .line 21
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 22
    .line 23
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 24
    .line 25
    new-instance v0, Ljava/io/File;

    .line 26
    .line 27
    const-string v2, "server-mods"

    .line 28
    .line 29
    invoke-direct {v0, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->a:Ljava/io/File;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 35
    .line 36
    .line 37
    new-instance p1, Ljava/io/File;

    .line 38
    .line 39
    const-string v2, "download.part"

    .line 40
    .line 41
    invoke-direct {p1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 42
    .line 43
    .line 44
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 45
    .line 46
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 47
    .line 48
    .line 49
    new-instance p1, Lcom/lituty/megacraftpe/d0;

    .line 50
    .line 51
    invoke-direct {p1, v0}, Lcom/lituty/megacraftpe/d0;-><init>(Ljava/io/File;)V

    .line 52
    .line 53
    .line 54
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->c:Lcom/lituty/megacraftpe/d0;

    .line 55
    .line 56
    new-instance p1, Ljava/util/concurrent/ThreadPoolExecutor;

    .line 57
    .line 58
    sget-object v7, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 59
    .line 60
    new-instance v8, Ljava/util/concurrent/ArrayBlockingQueue;

    .line 61
    .line 62
    invoke-direct {v8, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    .line 63
    .line 64
    .line 65
    new-instance v9, Lcom/lituty/megacraftpe/I0;

    .line 66
    .line 67
    invoke-direct {v9}, Lcom/lituty/megacraftpe/I0;-><init>()V

    .line 68
    .line 69
    .line 70
    new-instance v10, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;

    .line 71
    .line 72
    invoke-direct {v10}, Ljava/util/concurrent/ThreadPoolExecutor$AbortPolicy;-><init>()V

    .line 73
    .line 74
    .line 75
    const/4 v3, 0x1

    .line 76
    const/4 v4, 0x1

    .line 77
    const-wide/16 v5, 0x0

    .line 78
    .line 79
    move-object v2, p1

    .line 80
    invoke-direct/range {v2 .. v10}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;Ljava/util/concurrent/RejectedExecutionHandler;)V

    .line 81
    .line 82
    .line 83
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 84
    .line 85
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/K0;JLjava/lang/String;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/K0;->i(JLjava/lang/String;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/K0;->h(Ljava/lang/Runnable;)Ljava/lang/Thread;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method static c(Ljava/lang/String;)[B
    .locals 9

    .line 1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_d

    .line 6
    .line 7
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 8
    .line 9
    .line 10
    move-result v0

    .line 11
    const/16 v1, 0x4004

    .line 12
    .line 13
    if-gt v0, v1, :cond_d

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 16
    .line 17
    .line 18
    move-result v0

    .line 19
    rem-int/lit8 v0, v0, 0x4

    .line 20
    .line 21
    if-nez v0, :cond_d

    .line 22
    .line 23
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    .line 24
    .line 25
    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 26
    .line 27
    .line 28
    const/4 v1, 0x0

    .line 29
    const/4 v2, 0x0

    .line 30
    const/4 v3, 0x0

    .line 31
    const/4 v4, 0x0

    .line 32
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 33
    .line 34
    .line 35
    move-result v5

    .line 36
    const-string v6, "base64_padding"

    .line 37
    .line 38
    const/4 v7, 0x2

    .line 39
    if-ge v1, v5, :cond_a

    .line 40
    .line 41
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    .line 42
    .line 43
    .line 44
    move-result v5

    .line 45
    const/16 v8, 0x3d

    .line 46
    .line 47
    if-ne v5, v8, :cond_1

    .line 48
    .line 49
    add-int/lit8 v3, v3, 0x1

    .line 50
    .line 51
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 52
    .line 53
    .line 54
    move-result v5

    .line 55
    sub-int/2addr v5, v7

    .line 56
    if-lt v1, v5, :cond_0

    .line 57
    .line 58
    if-gt v3, v7, :cond_0

    .line 59
    .line 60
    goto :goto_2

    .line 61
    :cond_0
    new-instance p0, Ljava/io/IOException;

    .line 62
    .line 63
    invoke-direct {p0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 64
    .line 65
    .line 66
    throw p0

    .line 67
    :cond_1
    if-gtz v3, :cond_9

    .line 68
    .line 69
    const/16 v6, 0x41

    .line 70
    .line 71
    if-lt v5, v6, :cond_2

    .line 72
    .line 73
    const/16 v6, 0x5a

    .line 74
    .line 75
    if-gt v5, v6, :cond_2

    .line 76
    .line 77
    add-int/lit8 v5, v5, -0x41

    .line 78
    .line 79
    goto :goto_1

    .line 80
    :cond_2
    const/16 v6, 0x61

    .line 81
    .line 82
    if-lt v5, v6, :cond_3

    .line 83
    .line 84
    const/16 v6, 0x7a

    .line 85
    .line 86
    if-gt v5, v6, :cond_3

    .line 87
    .line 88
    add-int/lit8 v5, v5, -0x47

    .line 89
    .line 90
    goto :goto_1

    .line 91
    :cond_3
    const/16 v6, 0x30

    .line 92
    .line 93
    if-lt v5, v6, :cond_4

    .line 94
    .line 95
    const/16 v6, 0x39

    .line 96
    .line 97
    if-gt v5, v6, :cond_4

    .line 98
    .line 99
    add-int/lit8 v5, v5, 0x4

    .line 100
    .line 101
    goto :goto_1

    .line 102
    :cond_4
    const/16 v6, 0x2b

    .line 103
    .line 104
    if-ne v5, v6, :cond_5

    .line 105
    .line 106
    const/16 v5, 0x3e

    .line 107
    .line 108
    goto :goto_1

    .line 109
    :cond_5
    const/16 v6, 0x2f

    .line 110
    .line 111
    if-ne v5, v6, :cond_6

    .line 112
    .line 113
    const/16 v5, 0x3f

    .line 114
    .line 115
    goto :goto_1

    .line 116
    :cond_6
    const/4 v5, -0x1

    .line 117
    :goto_1
    if-ltz v5, :cond_8

    .line 118
    .line 119
    shl-int/lit8 v4, v4, 0x6

    .line 120
    .line 121
    or-int/2addr v4, v5

    .line 122
    add-int/lit8 v5, v2, 0x6

    .line 123
    .line 124
    const/16 v6, 0x8

    .line 125
    .line 126
    if-lt v5, v6, :cond_7

    .line 127
    .line 128
    add-int/lit8 v2, v2, -0x2

    .line 129
    .line 130
    shr-int v5, v4, v2

    .line 131
    .line 132
    and-int/lit16 v5, v5, 0xff

    .line 133
    .line 134
    invoke-virtual {v0, v5}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 135
    .line 136
    .line 137
    goto :goto_2

    .line 138
    :cond_7
    move v2, v5

    .line 139
    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 140
    .line 141
    goto :goto_0

    .line 142
    :cond_8
    new-instance p0, Ljava/io/IOException;

    .line 143
    .line 144
    const-string v0, "base64_character"

    .line 145
    .line 146
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 147
    .line 148
    .line 149
    throw p0

    .line 150
    :cond_9
    new-instance p0, Ljava/io/IOException;

    .line 151
    .line 152
    invoke-direct {p0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 153
    .line 154
    .line 155
    throw p0

    .line 156
    :cond_a
    mul-int/lit8 v3, v3, 0x2

    .line 157
    .line 158
    if-ne v2, v3, :cond_c

    .line 159
    .line 160
    if-lez v2, :cond_b

    .line 161
    .line 162
    const/4 p0, 0x1

    .line 163
    shl-int v1, p0, v2

    .line 164
    .line 165
    sub-int/2addr v1, p0

    .line 166
    and-int p0, v4, v1

    .line 167
    .line 168
    if-nez p0, :cond_c

    .line 169
    .line 170
    :cond_b
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 171
    .line 172
    .line 173
    move-result-object p0

    .line 174
    return-object p0

    .line 175
    :cond_c
    new-instance p0, Ljava/io/IOException;

    .line 176
    .line 177
    invoke-direct {p0, v6}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 178
    .line 179
    .line 180
    throw p0

    .line 181
    :cond_d
    new-instance p0, Ljava/io/IOException;

    .line 182
    .line 183
    const-string v0, "base64_size"

    .line 184
    .line 185
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 186
    .line 187
    .line 188
    goto :goto_4

    .line 189
    :goto_3
    throw p0

    .line 190
    :goto_4
    goto :goto_3
.end method

.method private d(Lorg/json/JSONObject;)V
    .locals 5

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 6
    .line 7
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 8
    .line 9
    cmp-long v4, v0, v2

    .line 10
    .line 11
    if-nez v4, :cond_1

    .line 12
    .line 13
    const-string v0, "epoch"

    .line 14
    .line 15
    iget-wide v1, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 16
    .line 17
    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 21
    .line 22
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    .line 23
    .line 24
    .line 25
    move-result-object p1

    .line 26
    invoke-virtual {v0, p1}, Ljava/util/concurrent/ArrayBlockingQueue;->offer(Ljava/lang/Object;)Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-eqz p1, :cond_0

    .line 31
    .line 32
    goto :goto_0

    .line 33
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 34
    .line 35
    const-string v0, "response_queue_full"

    .line 36
    .line 37
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 38
    .line 39
    .line 40
    throw p1

    .line 41
    :cond_1
    :goto_0
    return-void
.end method

.method private e(Ljava/lang/String;)V
    .locals 8

    .line 1
    const-string v0, "message"

    .line 2
    .line 3
    const-string v1, "error"

    .line 4
    .line 5
    const-string v2, "kind"

    .line 6
    .line 7
    iget-boolean v3, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 8
    .line 9
    if-nez v3, :cond_2

    .line 10
    .line 11
    iget-boolean v3, p0, Lcom/lituty/megacraftpe/K0;->g:Z

    .line 12
    .line 13
    if-nez v3, :cond_2

    .line 14
    .line 15
    iget-wide v3, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 16
    .line 17
    iget-wide v5, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 18
    .line 19
    cmp-long v7, v3, v5

    .line 20
    .line 21
    if-eqz v7, :cond_0

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :cond_0
    const/4 v3, 0x1

    .line 25
    iput-boolean v3, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 26
    .line 27
    :try_start_0
    iget-object v4, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 28
    .line 29
    if-eqz v4, :cond_1

    .line 30
    .line 31
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 32
    .line 33
    .line 34
    :catch_0
    :cond_1
    const/4 v4, 0x0

    .line 35
    iput-object v4, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 36
    .line 37
    iget-object v4, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 38
    .line 39
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 40
    .line 41
    .line 42
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    .line 43
    .line 44
    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v4, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 48
    .line 49
    .line 50
    move-result-object v4

    .line 51
    invoke-virtual {v4, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 52
    .line 53
    .line 54
    move-result-object p1

    .line 55
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V

    .line 56
    .line 57
    .line 58
    new-instance p1, Lorg/json/JSONObject;

    .line 59
    .line 60
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 61
    .line 62
    .line 63
    const-string v4, "v"

    .line 64
    .line 65
    invoke-virtual {p1, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 66
    .line 67
    .line 68
    move-result-object p1

    .line 69
    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 70
    .line 71
    .line 72
    move-result-object p1

    .line 73
    const-string v1, "nonce"

    .line 74
    .line 75
    iget-object v3, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 76
    .line 77
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const-string v1, "code"

    .line 82
    .line 83
    const-string v3, "client_mod_failed"

    .line 84
    .line 85
    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 86
    .line 87
    .line 88
    move-result-object p1

    .line 89
    new-instance v1, Lorg/json/JSONObject;

    .line 90
    .line 91
    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 92
    .line 93
    .line 94
    const-string v3, "send"

    .line 95
    .line 96
    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 97
    .line 98
    .line 99
    move-result-object v1

    .line 100
    invoke-virtual {v1, v0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 101
    .line 102
    .line 103
    move-result-object p1

    .line 104
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    .line 105
    .line 106
    .line 107
    :catch_1
    :cond_2
    :goto_0
    return-void
.end method

.method private static f(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    .line 1
    const-string v0, "SHA-256"

    .line 2
    .line 3
    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    new-instance v1, Ljava/io/FileInputStream;

    .line 8
    .line 9
    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 10
    .line 11
    .line 12
    const p0, 0x8000

    .line 13
    .line 14
    .line 15
    :try_start_0
    new-array p0, p0, [B

    .line 16
    .line 17
    :goto_0
    invoke-virtual {v1, p0}, Ljava/io/InputStream;->read([B)I

    .line 18
    .line 19
    .line 20
    move-result v2

    .line 21
    const/4 v3, -0x1

    .line 22
    if-eq v2, v3, :cond_0

    .line 23
    .line 24
    const/4 v3, 0x0

    .line 25
    invoke-virtual {v0, p0, v3, v2}, Ljava/security/MessageDigest;->update([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    goto :goto_1

    .line 31
    :cond_0
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 32
    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    .line 35
    .line 36
    .line 37
    move-result-object p0

    .line 38
    invoke-static {p0}, Lcom/lituty/megacraftpe/K0;->p([B)Ljava/lang/String;

    .line 39
    .line 40
    .line 41
    move-result-object p0

    .line 42
    return-object p0

    .line 43
    :goto_1
    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 44
    .line 45
    .line 46
    goto :goto_2

    .line 47
    :catchall_1
    move-exception v0

    .line 48
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 49
    .line 50
    .line 51
    :goto_2
    goto :goto_4

    .line 52
    :goto_3
    throw p0

    .line 53
    :goto_4
    goto :goto_3
.end method

.method private g(Lorg/json/JSONObject;)V
    .locals 10

    .line 1
    const-string v0, "v"

    .line 2
    .line 3
    const/4 v1, 0x1

    .line 4
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    .line 5
    .line 6
    .line 7
    move-result v0

    .line 8
    if-eq v0, v1, :cond_0

    .line 9
    .line 10
    return-void

    .line 11
    :cond_0
    const-string v0, "kind"

    .line 12
    .line 13
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    const-string v2, "cancel"

    .line 18
    .line 19
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 20
    .line 21
    .line 22
    move-result v2

    .line 23
    if-eqz v2, :cond_1

    .line 24
    .line 25
    const-string p1, "download_cancelled"

    .line 26
    .line 27
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->e(Ljava/lang/String;)V

    .line 28
    .line 29
    .line 30
    return-void

    .line 31
    :cond_1
    const-string v2, "probe"

    .line 32
    .line 33
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result v2

    .line 37
    const-string v3, "[a-f0-9]{32}"

    .line 38
    .line 39
    const-string v4, "nonce"

    .line 40
    .line 41
    if-eqz v2, :cond_3

    .line 42
    .line 43
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object p1

    .line 47
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 48
    .line 49
    if-nez v0, :cond_2

    .line 50
    .line 51
    invoke-virtual {p1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 52
    .line 53
    .line 54
    move-result v0

    .line 55
    if-eqz v0, :cond_2

    .line 56
    .line 57
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 58
    .line 59
    const-string p1, "hello"

    .line 60
    .line 61
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 62
    .line 63
    .line 64
    :cond_2
    return-void

    .line 65
    :cond_3
    const-string v2, "tick"

    .line 66
    .line 67
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 68
    .line 69
    .line 70
    move-result v2

    .line 71
    const-string v5, "get"

    .line 72
    .line 73
    if-eqz v2, :cond_6

    .line 74
    .line 75
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 76
    .line 77
    if-eqz p1, :cond_5

    .line 78
    .line 79
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 80
    .line 81
    if-nez p1, :cond_5

    .line 82
    .line 83
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 84
    .line 85
    if-nez p1, :cond_5

    .line 86
    .line 87
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 88
    .line 89
    if-eqz p1, :cond_5

    .line 90
    .line 91
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 92
    .line 93
    .line 94
    move-result-wide v0

    .line 95
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->k:J

    .line 96
    .line 97
    sub-long v2, v0, v2

    .line 98
    .line 99
    const-wide v6, 0x45d964b800L

    .line 100
    .line 101
    .line 102
    .line 103
    .line 104
    cmp-long p1, v2, v6

    .line 105
    .line 106
    if-gtz p1, :cond_4

    .line 107
    .line 108
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->l:J

    .line 109
    .line 110
    sub-long/2addr v0, v2

    .line 111
    const-wide v2, 0xb2d05e00L

    .line 112
    .line 113
    .line 114
    .line 115
    .line 116
    cmp-long p1, v0, v2

    .line 117
    .line 118
    if-lez p1, :cond_5

    .line 119
    .line 120
    invoke-direct {p0, v5}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 121
    .line 122
    .line 123
    goto :goto_0

    .line 124
    :cond_4
    new-instance p1, Ljava/io/IOException;

    .line 125
    .line 126
    const-string v0, "download_timeout"

    .line 127
    .line 128
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 129
    .line 130
    .line 131
    throw p1

    .line 132
    :cond_5
    :goto_0
    return-void

    .line 133
    :cond_6
    const-string v2, "offer"

    .line 134
    .line 135
    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 136
    .line 137
    .line 138
    move-result v2

    .line 139
    const-wide/16 v6, -0x1

    .line 140
    .line 141
    const-wide/16 v8, 0x0

    .line 142
    .line 143
    if-eqz v2, :cond_d

    .line 144
    .line 145
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    const-string v2, "sha256"

    .line 150
    .line 151
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v2

    .line 155
    const-string v4, "size"

    .line 156
    .line 157
    invoke-virtual {p1, v4, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 158
    .line 159
    .line 160
    move-result-wide v6

    .line 161
    invoke-virtual {v0, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 162
    .line 163
    .line 164
    move-result p1

    .line 165
    if-eqz p1, :cond_c

    .line 166
    .line 167
    const-string p1, "[a-f0-9]{64}"

    .line 168
    .line 169
    invoke-virtual {v2, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 170
    .line 171
    .line 172
    move-result p1

    .line 173
    if-eqz p1, :cond_c

    .line 174
    .line 175
    const-wide/16 v3, 0x1

    .line 176
    .line 177
    cmp-long p1, v6, v3

    .line 178
    .line 179
    if-ltz p1, :cond_c

    .line 180
    .line 181
    const-wide/32 v3, 0x4000000

    .line 182
    .line 183
    .line 184
    cmp-long p1, v6, v3

    .line 185
    .line 186
    if-gtz p1, :cond_c

    .line 187
    .line 188
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 189
    .line 190
    if-eqz p1, :cond_9

    .line 191
    .line 192
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 193
    .line 194
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 195
    .line 196
    .line 197
    move-result p1

    .line 198
    if-eqz p1, :cond_8

    .line 199
    .line 200
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 201
    .line 202
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 203
    .line 204
    .line 205
    move-result p1

    .line 206
    if-eqz p1, :cond_8

    .line 207
    .line 208
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 209
    .line 210
    cmp-long p1, v6, v0

    .line 211
    .line 212
    if-nez p1, :cond_8

    .line 213
    .line 214
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 215
    .line 216
    if-nez p1, :cond_8

    .line 217
    .line 218
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 219
    .line 220
    if-nez p1, :cond_7

    .line 221
    .line 222
    invoke-direct {p0, v5}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 223
    .line 224
    .line 225
    :cond_7
    return-void

    .line 226
    :cond_8
    new-instance p1, Ljava/io/IOException;

    .line 227
    .line 228
    const-string v0, "one_mod_per_session"

    .line 229
    .line 230
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 231
    .line 232
    .line 233
    throw p1

    .line 234
    :cond_9
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 235
    .line 236
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 237
    .line 238
    iput-object v2, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 239
    .line 240
    iput-wide v6, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 241
    .line 242
    iput-wide v8, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 243
    .line 244
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 245
    .line 246
    .line 247
    move-result-wide v0

    .line 248
    iput-wide v0, p0, Lcom/lituty/megacraftpe/K0;->k:J

    .line 249
    .line 250
    const-string p1, "checking"

    .line 251
    .line 252
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->q(Ljava/lang/String;)V

    .line 253
    .line 254
    .line 255
    new-instance p1, Ljava/io/File;

    .line 256
    .line 257
    new-instance v0, Ljava/io/File;

    .line 258
    .line 259
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->a:Ljava/io/File;

    .line 260
    .line 261
    const-string v2, "community-mods"

    .line 262
    .line 263
    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 264
    .line 265
    .line 266
    new-instance v1, Ljava/lang/StringBuilder;

    .line 267
    .line 268
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 269
    .line 270
    .line 271
    iget-object v2, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 272
    .line 273
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 274
    .line 275
    .line 276
    const-string v2, ".zip"

    .line 277
    .line 278
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    .line 280
    .line 281
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v1

    .line 285
    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 286
    .line 287
    .line 288
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    .line 289
    .line 290
    .line 291
    move-result v0

    .line 292
    if-eqz v0, :cond_a

    .line 293
    .line 294
    invoke-virtual {p1}, Ljava/io/File;->length()J

    .line 295
    .line 296
    .line 297
    move-result-wide v0

    .line 298
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 299
    .line 300
    cmp-long v4, v0, v2

    .line 301
    .line 302
    if-nez v4, :cond_a

    .line 303
    .line 304
    invoke-static {p1}, Lcom/lituty/megacraftpe/K0;->f(Ljava/io/File;)Ljava/lang/String;

    .line 305
    .line 306
    .line 307
    move-result-object v0

    .line 308
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 309
    .line 310
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 311
    .line 312
    .line 313
    move-result v0

    .line 314
    if-eqz v0, :cond_a

    .line 315
    .line 316
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->c:Lcom/lituty/megacraftpe/d0;

    .line 317
    .line 318
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 319
    .line 320
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/d0;->j(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 321
    .line 322
    .line 323
    move-result-object p1

    .line 324
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->l(Lorg/json/JSONObject;)V

    .line 325
    .line 326
    .line 327
    return-void

    .line 328
    :cond_a
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    .line 329
    .line 330
    .line 331
    move-result p1

    .line 332
    if-eqz p1, :cond_b

    .line 333
    .line 334
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->c:Lcom/lituty/megacraftpe/d0;

    .line 335
    .line 336
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 337
    .line 338
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/d0;->v(Ljava/lang/String;)V

    .line 339
    .line 340
    .line 341
    :cond_b
    new-instance p1, Ljava/io/FileOutputStream;

    .line 342
    .line 343
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 344
    .line 345
    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 346
    .line 347
    .line 348
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 349
    .line 350
    const-string p1, "SHA-256"

    .line 351
    .line 352
    invoke-static {p1}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 353
    .line 354
    .line 355
    move-result-object p1

    .line 356
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->p:Ljava/security/MessageDigest;

    .line 357
    .line 358
    invoke-direct {p0}, Lcom/lituty/megacraftpe/K0;->k()V

    .line 359
    .line 360
    .line 361
    invoke-direct {p0, v5}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 362
    .line 363
    .line 364
    return-void

    .line 365
    :cond_c
    new-instance p1, Ljava/io/IOException;

    .line 366
    .line 367
    const-string v0, "invalid_offer"

    .line 368
    .line 369
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 370
    .line 371
    .line 372
    throw p1

    .line 373
    :cond_d
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 374
    .line 375
    if-eqz v1, :cond_1b

    .line 376
    .line 377
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 378
    .line 379
    if-nez v1, :cond_1b

    .line 380
    .line 381
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 382
    .line 383
    .line 384
    move-result-object v1

    .line 385
    iget-object v2, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 386
    .line 387
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 388
    .line 389
    .line 390
    move-result v1

    .line 391
    if-nez v1, :cond_e

    .line 392
    .line 393
    goto/16 :goto_5

    .line 394
    .line 395
    :cond_e
    const-string v1, "installed"

    .line 396
    .line 397
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 398
    .line 399
    .line 400
    move-result v1

    .line 401
    if-eqz v1, :cond_11

    .line 402
    .line 403
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 404
    .line 405
    if-nez v0, :cond_f

    .line 406
    .line 407
    return-void

    .line 408
    :cond_f
    const-string v0, "ok"

    .line 409
    .line 410
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 411
    .line 412
    .line 413
    move-result p1

    .line 414
    if-eqz p1, :cond_10

    .line 415
    .line 416
    const-string p1, "ready"

    .line 417
    .line 418
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 419
    .line 420
    .line 421
    goto :goto_1

    .line 422
    :cond_10
    const-string p1, "client_mod_failed"

    .line 423
    .line 424
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->e(Ljava/lang/String;)V

    .line 425
    .line 426
    .line 427
    :goto_1
    return-void

    .line 428
    :cond_11
    const-string v1, "chunk"

    .line 429
    .line 430
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 431
    .line 432
    .line 433
    move-result v0

    .line 434
    if-eqz v0, :cond_1b

    .line 435
    .line 436
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 437
    .line 438
    if-nez v0, :cond_1b

    .line 439
    .line 440
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 441
    .line 442
    if-nez v0, :cond_12

    .line 443
    .line 444
    goto/16 :goto_5

    .line 445
    .line 446
    :cond_12
    const-string v0, "offset"

    .line 447
    .line 448
    invoke-virtual {p1, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    .line 449
    .line 450
    .line 451
    move-result-wide v0

    .line 452
    cmp-long v2, v0, v8

    .line 453
    .line 454
    if-ltz v2, :cond_1a

    .line 455
    .line 456
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 457
    .line 458
    cmp-long v4, v0, v2

    .line 459
    .line 460
    if-gez v4, :cond_1a

    .line 461
    .line 462
    const-wide/16 v2, 0x3000

    .line 463
    .line 464
    rem-long v6, v0, v2

    .line 465
    .line 466
    cmp-long v4, v6, v8

    .line 467
    .line 468
    if-nez v4, :cond_1a

    .line 469
    .line 470
    const-string v4, "data"

    .line 471
    .line 472
    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 473
    .line 474
    .line 475
    move-result-object v4

    .line 476
    invoke-static {v4}, Lcom/lituty/megacraftpe/K0;->c(Ljava/lang/String;)[B

    .line 477
    .line 478
    .line 479
    move-result-object v4

    .line 480
    array-length v6, v4

    .line 481
    int-to-long v6, v6

    .line 482
    iget-wide v8, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 483
    .line 484
    sub-long/2addr v8, v0

    .line 485
    invoke-static {v2, v3, v8, v9}, Ljava/lang/Math;->min(JJ)J

    .line 486
    .line 487
    .line 488
    move-result-wide v2

    .line 489
    cmp-long v8, v6, v2

    .line 490
    .line 491
    if-nez v8, :cond_19

    .line 492
    .line 493
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 494
    .line 495
    cmp-long v6, v0, v2

    .line 496
    .line 497
    if-gez v6, :cond_13

    .line 498
    .line 499
    return-void

    .line 500
    :cond_13
    cmp-long v6, v0, v2

    .line 501
    .line 502
    if-lez v6, :cond_14

    .line 503
    .line 504
    invoke-direct {p0, v5}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 505
    .line 506
    .line 507
    return-void

    .line 508
    :cond_14
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 509
    .line 510
    invoke-virtual {v0, v4}, Ljava/io/FileOutputStream;->write([B)V

    .line 511
    .line 512
    .line 513
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->p:Ljava/security/MessageDigest;

    .line 514
    .line 515
    invoke-virtual {v0, v4}, Ljava/security/MessageDigest;->update([B)V

    .line 516
    .line 517
    .line 518
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 519
    .line 520
    array-length v2, v4

    .line 521
    int-to-long v2, v2

    .line 522
    add-long/2addr v0, v2

    .line 523
    iput-wide v0, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 524
    .line 525
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 526
    .line 527
    .line 528
    move-result-wide v0

    .line 529
    iput-wide v0, p0, Lcom/lituty/megacraftpe/K0;->k:J

    .line 530
    .line 531
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 532
    .line 533
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 534
    .line 535
    cmp-long v4, v0, v2

    .line 536
    .line 537
    if-nez v4, :cond_17

    .line 538
    .line 539
    const-string p1, "preparing"

    .line 540
    .line 541
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->q(Ljava/lang/String;)V

    .line 542
    .line 543
    .line 544
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 545
    .line 546
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 547
    .line 548
    .line 549
    move-result-object p1

    .line 550
    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V

    .line 551
    .line 552
    .line 553
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 554
    .line 555
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    .line 556
    .line 557
    .line 558
    const/4 p1, 0x0

    .line 559
    iput-object p1, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 560
    .line 561
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->p:Ljava/security/MessageDigest;

    .line 562
    .line 563
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    .line 564
    .line 565
    .line 566
    move-result-object p1

    .line 567
    invoke-static {p1}, Lcom/lituty/megacraftpe/K0;->p([B)Ljava/lang/String;

    .line 568
    .line 569
    .line 570
    move-result-object p1

    .line 571
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 572
    .line 573
    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 574
    .line 575
    .line 576
    move-result p1

    .line 577
    const-string v0, "sha256_mismatch"

    .line 578
    .line 579
    if-eqz p1, :cond_16

    .line 580
    .line 581
    :try_start_0
    new-instance p1, Ljava/io/FileInputStream;

    .line 582
    .line 583
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 584
    .line 585
    invoke-direct {p1, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 586
    .line 587
    .line 588
    :try_start_1
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->c:Lcom/lituty/megacraftpe/d0;

    .line 589
    .line 590
    const-string v2, "server-mod.zip"

    .line 591
    .line 592
    invoke-virtual {v1, p1, v2}, Lcom/lituty/megacraftpe/d0;->m(Ljava/io/InputStream;Ljava/lang/String;)Lorg/json/JSONObject;

    .line 593
    .line 594
    .line 595
    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 596
    :try_start_2
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 597
    .line 598
    .line 599
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 600
    .line 601
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 602
    .line 603
    .line 604
    iget-object p1, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 605
    .line 606
    const-string v2, "id"

    .line 607
    .line 608
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 609
    .line 610
    .line 611
    move-result-object v2

    .line 612
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 613
    .line 614
    .line 615
    move-result p1

    .line 616
    if-eqz p1, :cond_15

    .line 617
    .line 618
    invoke-direct {p0, v1}, Lcom/lituty/megacraftpe/K0;->l(Lorg/json/JSONObject;)V

    .line 619
    .line 620
    .line 621
    goto :goto_4

    .line 622
    :cond_15
    new-instance p1, Ljava/io/IOException;

    .line 623
    .line 624
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 625
    .line 626
    .line 627
    throw p1

    .line 628
    :catchall_0
    move-exception p1

    .line 629
    goto :goto_3

    .line 630
    :catchall_1
    move-exception v0

    .line 631
    :try_start_3
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 632
    .line 633
    .line 634
    goto :goto_2

    .line 635
    :catchall_2
    move-exception p1

    .line 636
    :try_start_4
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 637
    .line 638
    .line 639
    :goto_2
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 640
    :goto_3
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 641
    .line 642
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 643
    .line 644
    .line 645
    throw p1

    .line 646
    :cond_16
    new-instance p1, Ljava/io/IOException;

    .line 647
    .line 648
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 649
    .line 650
    .line 651
    throw p1

    .line 652
    :cond_17
    const-string v0, "batch_end"

    .line 653
    .line 654
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 655
    .line 656
    .line 657
    move-result p1

    .line 658
    if-eqz p1, :cond_18

    .line 659
    .line 660
    invoke-direct {p0}, Lcom/lituty/megacraftpe/K0;->k()V

    .line 661
    .line 662
    .line 663
    invoke-direct {p0, v5}, Lcom/lituty/megacraftpe/K0;->o(Ljava/lang/String;)V

    .line 664
    .line 665
    .line 666
    :cond_18
    :goto_4
    return-void

    .line 667
    :cond_19
    new-instance p1, Ljava/io/IOException;

    .line 668
    .line 669
    const-string v0, "chunk_size"

    .line 670
    .line 671
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 672
    .line 673
    .line 674
    throw p1

    .line 675
    :cond_1a
    new-instance p1, Ljava/io/IOException;

    .line 676
    .line 677
    const-string v0, "chunk_offset"

    .line 678
    .line 679
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 680
    .line 681
    .line 682
    throw p1

    .line 683
    :cond_1b
    :goto_5
    return-void
.end method

.method private static synthetic h(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/Thread;

    .line 2
    .line 3
    const-string v1, "MegaCraft-server-mod"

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

.method private synthetic i(JLjava/lang/String;)V
    .locals 3

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_3

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 6
    .line 7
    cmp-long v2, p1, v0

    .line 8
    .line 9
    if-eqz v2, :cond_0

    .line 10
    .line 11
    goto :goto_3

    .line 12
    :cond_0
    :try_start_0
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 13
    .line 14
    cmp-long v2, v0, p1

    .line 15
    .line 16
    if-eqz v2, :cond_1

    .line 17
    .line 18
    invoke-direct {p0}, Lcom/lituty/megacraftpe/K0;->n()V

    .line 19
    .line 20
    .line 21
    iput-wide p1, p0, Lcom/lituty/megacraftpe/K0;->h:J

    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catch_0
    move-exception p1

    .line 25
    goto :goto_1

    .line 26
    :cond_1
    :goto_0
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-nez p1, :cond_3

    .line 31
    .line 32
    new-instance p1, Lorg/json/JSONObject;

    .line 33
    .line 34
    invoke-direct {p1, p3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->g(Lorg/json/JSONObject;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 38
    .line 39
    .line 40
    goto :goto_3

    .line 41
    :goto_1
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 42
    .line 43
    .line 44
    move-result-object p2

    .line 45
    if-nez p2, :cond_2

    .line 46
    .line 47
    const-string p1, "invalid_zip"

    .line 48
    .line 49
    goto :goto_2

    .line 50
    :cond_2
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 51
    .line 52
    .line 53
    move-result-object p1

    .line 54
    :goto_2
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->e(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    :cond_3
    :goto_3
    return-void
.end method

.method private k()V
    .locals 4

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
    const-string v2, "progress"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    const-string v1, "received"

    .line 15
    .line 16
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 17
    .line 18
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    const-string v1, "total"

    .line 23
    .line 24
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 25
    .line 26
    invoke-virtual {v0, v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V

    .line 31
    .line 32
    .line 33
    return-void
.end method

.method private l(Lorg/json/JSONObject;)V
    .locals 2

    .line 1
    const-string v0, "runtime_available"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result p1

    .line 7
    if-eqz p1, :cond_0

    .line 8
    .line 9
    const/4 p1, 0x1

    .line 10
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 11
    .line 12
    new-instance p1, Lorg/json/JSONObject;

    .line 13
    .line 14
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 15
    .line 16
    .line 17
    const-string v0, "kind"

    .line 18
    .line 19
    const-string v1, "prepared"

    .line 20
    .line 21
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 22
    .line 23
    .line 24
    move-result-object p1

    .line 25
    const-string v0, "nonce"

    .line 26
    .line 27
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 28
    .line 29
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    const-string v0, "sha256"

    .line 34
    .line 35
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 36
    .line 37
    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 38
    .line 39
    .line 40
    move-result-object p1

    .line 41
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V

    .line 42
    .line 43
    .line 44
    return-void

    .line 45
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 46
    .line 47
    const-string v0, "unsupported_mod"

    .line 48
    .line 49
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 50
    .line 51
    .line 52
    throw p1
.end method

.method private n()V
    .locals 3

    .line 1
    :try_start_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6
    .line 7
    .line 8
    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 9
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->o:Ljava/io/FileOutputStream;

    .line 10
    .line 11
    iget-object v1, p0, Lcom/lituty/megacraftpe/K0;->b:Ljava/io/File;

    .line 12
    .line 13
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    .line 14
    .line 15
    .line 16
    const-string v1, ""

    .line 17
    .line 18
    iput-object v1, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 19
    .line 20
    iput-object v1, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 21
    .line 22
    const-wide/16 v1, 0x0

    .line 23
    .line 24
    iput-wide v1, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 25
    .line 26
    iput-wide v1, p0, Lcom/lituty/megacraftpe/K0;->i:J

    .line 27
    .line 28
    iput-object v0, p0, Lcom/lituty/megacraftpe/K0;->p:Ljava/security/MessageDigest;

    .line 29
    .line 30
    const/4 v0, 0x0

    .line 31
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->s:Z

    .line 32
    .line 33
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->r:Z

    .line 34
    .line 35
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->q:Z

    .line 36
    .line 37
    return-void
.end method

.method private o(Ljava/lang/String;)V
    .locals 5

    .line 1
    new-instance v0, Lorg/json/JSONObject;

    .line 2
    .line 3
    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 4
    .line 5
    .line 6
    const-string v1, "v"

    .line 7
    .line 8
    const/4 v2, 0x1

    .line 9
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "kind"

    .line 14
    .line 15
    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    const-string v2, "nonce"

    .line 20
    .line 21
    iget-object v3, p0, Lcom/lituty/megacraftpe/K0;->m:Ljava/lang/String;

    .line 22
    .line 23
    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    const-string v2, "get"

    .line 28
    .line 29
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v2

    .line 33
    if-eqz v2, :cond_0

    .line 34
    .line 35
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    .line 36
    .line 37
    .line 38
    move-result-wide v2

    .line 39
    iput-wide v2, p0, Lcom/lituty/megacraftpe/K0;->l:J

    .line 40
    .line 41
    const-string v2, "offset"

    .line 42
    .line 43
    iget-wide v3, p0, Lcom/lituty/megacraftpe/K0;->j:J

    .line 44
    .line 45
    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 46
    .line 47
    .line 48
    move-result-object v2

    .line 49
    const-string v3, "window"

    .line 50
    .line 51
    const/4 v4, 0x4

    .line 52
    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 53
    .line 54
    .line 55
    :cond_0
    const-string v2, "ready"

    .line 56
    .line 57
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result p1

    .line 61
    if-eqz p1, :cond_1

    .line 62
    .line 63
    const-string p1, "sha256"

    .line 64
    .line 65
    iget-object v2, p0, Lcom/lituty/megacraftpe/K0;->n:Ljava/lang/String;

    .line 66
    .line 67
    invoke-virtual {v0, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 68
    .line 69
    .line 70
    :cond_1
    new-instance p1, Lorg/json/JSONObject;

    .line 71
    .line 72
    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    .line 73
    .line 74
    .line 75
    const-string v2, "send"

    .line 76
    .line 77
    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 78
    .line 79
    .line 80
    move-result-object p1

    .line 81
    const-string v1, "message"

    .line 82
    .line 83
    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 84
    .line 85
    .line 86
    move-result-object p1

    .line 87
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V

    .line 88
    .line 89
    .line 90
    return-void
.end method

.method private static p([B)Ljava/lang/String;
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

.method private q(Ljava/lang/String;)V
    .locals 3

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
    const-string v2, "stage"

    .line 9
    .line 10
    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 11
    .line 12
    .line 13
    move-result-object v0

    .line 14
    invoke-virtual {v0, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 15
    .line 16
    .line 17
    move-result-object p1

    .line 18
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/K0;->d(Lorg/json/JSONObject;)V

    .line 19
    .line 20
    .line 21
    return-void
.end method


# virtual methods
.method public declared-synchronized close()V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    const/4 v0, 0x1

    .line 3
    :try_start_0
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->g:Z

    .line 4
    .line 5
    iget-wide v0, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 6
    .line 7
    const-wide/16 v2, 0x1

    .line 8
    .line 9
    add-long/2addr v0, v2

    .line 10
    iput-wide v0, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 11
    .line 12
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V

    .line 15
    .line 16
    .line 17
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 18
    .line 19
    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 20
    .line 21
    .line 22
    :try_start_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 23
    .line 24
    sget-object v1, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    .line 25
    .line 26
    const-wide/16 v2, 0x3

    .line 27
    .line 28
    invoke-virtual {v0, v2, v3, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->awaitTermination(JLjava/util/concurrent/TimeUnit;)Z
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v0

    .line 33
    goto :goto_1

    .line 34
    :catch_0
    :try_start_2
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    .line 35
    .line 36
    .line 37
    move-result-object v0

    .line 38
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 39
    .line 40
    .line 41
    :goto_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/K0;->n()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 42
    .line 43
    .line 44
    monitor-exit p0

    .line 45
    return-void

    .line 46
    :goto_1
    monitor-exit p0

    .line 47
    throw v0
.end method

.method j()[B
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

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

.method declared-synchronized m(JLjava/lang/String;)Z
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/K0;->g:Z

    .line 3
    .line 4
    const/4 v1, 0x0

    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    if-eqz p3, :cond_2

    .line 8
    .line 9
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    const/16 v2, 0x4e20

    .line 14
    .line 15
    if-gt v0, v2, :cond_2

    .line 16
    .line 17
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 18
    .line 19
    cmp-long v0, p1, v2

    .line 20
    .line 21
    if-gez v0, :cond_0

    .line 22
    .line 23
    goto :goto_1

    .line 24
    :cond_0
    iget-wide v2, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 25
    .line 26
    cmp-long v0, p1, v2

    .line 27
    .line 28
    if-lez v0, :cond_1

    .line 29
    .line 30
    iput-wide p1, p0, Lcom/lituty/megacraftpe/K0;->f:J

    .line 31
    .line 32
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->e:Ljava/util/concurrent/ArrayBlockingQueue;

    .line 33
    .line 34
    invoke-virtual {v0}, Ljava/util/concurrent/ArrayBlockingQueue;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 35
    .line 36
    .line 37
    goto :goto_0

    .line 38
    :catchall_0
    move-exception p1

    .line 39
    goto :goto_2

    .line 40
    :cond_1
    :goto_0
    :try_start_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/K0;->d:Ljava/util/concurrent/ThreadPoolExecutor;

    .line 41
    .line 42
    new-instance v2, Lcom/lituty/megacraftpe/J0;

    .line 43
    .line 44
    invoke-direct {v2, p0, p1, p2, p3}, Lcom/lituty/megacraftpe/J0;-><init>(Lcom/lituty/megacraftpe/K0;JLjava/lang/String;)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {v0, v2}, Ljava/util/concurrent/ThreadPoolExecutor;->execute(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    .line 49
    .line 50
    monitor-exit p0

    .line 51
    const/4 p1, 0x1

    .line 52
    return p1

    .line 53
    :catch_0
    monitor-exit p0

    .line 54
    return v1

    .line 55
    :cond_2
    :goto_1
    monitor-exit p0

    .line 56
    return v1

    .line 57
    :goto_2
    monitor-exit p0

    .line 58
    throw p1
.end method
