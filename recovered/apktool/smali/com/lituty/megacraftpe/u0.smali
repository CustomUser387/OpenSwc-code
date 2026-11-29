.class final Lcom/lituty/megacraftpe/u0;
.super Ljava/lang/Object;
.source "Source"


# static fields
.field private static final g:Ljava/lang/String;


# instance fields
.field private final a:Landroid/app/Activity;

.field private final b:Ljava/io/File;

.field private c:Lcom/lituty/megacraftpe/t0;

.field private d:Z

.field private e:Z

.field private f:Z


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    sget-object v1, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    .line 7
    .line 8
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 9
    .line 10
    .line 11
    const-string v1, "/MegaCraft/"

    .line 12
    .line 13
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 14
    .line 15
    .line 16
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v0

    .line 20
    sput-object v0, Lcom/lituty/megacraftpe/u0;->g:Ljava/lang/String;

    .line 21
    .line 22
    return-void
.end method

.method constructor <init>(Landroid/app/Activity;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-object p1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 5
    .line 6
    new-instance v0, Ljava/io/File;

    .line 7
    .line 8
    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    .line 9
    .line 10
    .line 11
    move-result-object p1

    .line 12
    const-string v1, "mod-file-exchange"

    .line 13
    .line 14
    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 15
    .line 16
    .line 17
    iput-object v0, p0, Lcom/lituty/megacraftpe/u0;->b:Ljava/io/File;

    .line 18
    .line 19
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/u0;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/u0;->l()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method public static synthetic b(Lcom/lituty/megacraftpe/u0;Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/u0;->m(Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method static synthetic c(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1
    invoke-static {p0}, Lcom/lituty/megacraftpe/u0;->e(Ljava/lang/String;)Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    return-object p0
.end method

.method private static e(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const-string v0, "[\\p{C}/\\\\:*?\"<>|]"

    .line 2
    .line 3
    const-string v1, "_"

    .line 4
    .line 5
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 6
    .line 7
    .line 8
    move-result-object p0

    .line 9
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object p0

    .line 13
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    .line 14
    .line 15
    .line 16
    move-result v0

    .line 17
    if-nez v0, :cond_2

    .line 18
    .line 19
    const-string v0, "."

    .line 20
    .line 21
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v0

    .line 25
    if-nez v0, :cond_2

    .line 26
    .line 27
    const-string v0, ".."

    .line 28
    .line 29
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 30
    .line 31
    .line 32
    move-result v0

    .line 33
    if-eqz v0, :cond_0

    .line 34
    .line 35
    goto :goto_0

    .line 36
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 37
    .line 38
    .line 39
    move-result v0

    .line 40
    const/4 v1, 0x0

    .line 41
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->codePointCount(II)I

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    const/16 v2, 0xf0

    .line 46
    .line 47
    if-le v0, v2, :cond_1

    .line 48
    .line 49
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->offsetByCodePoints(II)I

    .line 50
    .line 51
    .line 52
    move-result v0

    .line 53
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 54
    .line 55
    .line 56
    move-result-object p0

    .line 57
    :cond_1
    return-object p0

    .line 58
    :cond_2
    :goto_0
    const-string p0, "file"

    .line 59
    .line 60
    return-object p0
.end method

.method private static g(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 1
    :try_start_0
    const-string v0, "_display_name"

    .line 2
    .line 3
    filled-new-array {v0}, [Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v3

    .line 7
    const/4 v5, 0x0

    .line 8
    const/4 v6, 0x0

    .line 9
    const/4 v4, 0x0

    .line 10
    move-object v1, p0

    .line 11
    move-object v2, p1

    .line 12
    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    .line 13
    .line 14
    .line 15
    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 16
    if-eqz p0, :cond_0

    .line 17
    .line 18
    :try_start_1
    invoke-interface {p0}, Landroid/database/Cursor;->moveToFirst()Z

    .line 19
    .line 20
    .line 21
    move-result p1

    .line 22
    if-eqz p1, :cond_0

    .line 23
    .line 24
    const/4 p1, 0x0

    .line 25
    invoke-interface {p0, p1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p1

    .line 29
    if-eqz p1, :cond_0

    .line 30
    .line 31
    invoke-static {p1}, Lcom/lituty/megacraftpe/u0;->e(Ljava/lang/String;)Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 35
    :try_start_2
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 36
    .line 37
    .line 38
    return-object p1

    .line 39
    :catchall_0
    move-exception p1

    .line 40
    :try_start_3
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 41
    .line 42
    .line 43
    goto :goto_0

    .line 44
    :catchall_1
    move-exception p0

    .line 45
    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 46
    .line 47
    .line 48
    :goto_0
    throw p1

    .line 49
    :cond_0
    if-eqz p0, :cond_1

    .line 50
    .line 51
    invoke-interface {p0}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    .line 52
    .line 53
    .line 54
    :catch_0
    :cond_1
    return-object p2
.end method

.method private h(Lcom/lituty/megacraftpe/t0;Landroid/net/Uri;)V
    .locals 7

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/u0;->d:Z

    .line 3
    .line 4
    iget-object v1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 5
    .line 6
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 7
    .line 8
    .line 9
    move-result-object v1

    .line 10
    new-instance v2, Ljava/lang/Thread;

    .line 11
    .line 12
    new-instance v3, Lcom/lituty/megacraftpe/r0;

    .line 13
    .line 14
    invoke-direct {v3, p0, p1, v1, p2}, Lcom/lituty/megacraftpe/r0;-><init>(Lcom/lituty/megacraftpe/u0;Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 15
    .line 16
    .line 17
    const-string p2, "MegaCraft-ModFileTransfer"

    .line 18
    .line 19
    invoke-direct {v2, v3, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 20
    .line 21
    .line 22
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 23
    .line 24
    .line 25
    :try_start_0
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 26
    .line 27
    .line 28
    goto :goto_0

    .line 29
    :catch_0
    const/4 p2, 0x0

    .line 30
    iput-boolean p2, p0, Lcom/lituty/megacraftpe/u0;->d:Z

    .line 31
    .line 32
    iget-object v1, p1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 33
    .line 34
    const-string v5, ""

    .line 35
    .line 36
    const-string v6, "files.worker_unavailable"

    .line 37
    .line 38
    const/4 v2, 0x0

    .line 39
    const/4 v3, 0x0

    .line 40
    const-string v4, ""

    .line 41
    .line 42
    move-object v0, p0

    .line 43
    invoke-direct/range {v0 .. v6}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 44
    .line 45
    .line 46
    :goto_0
    return-void
.end method

.method private static i(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;J)V
    .locals 4

    .line 1
    new-instance v0, Ljava/io/FileInputStream;

    .line 2
    .line 3
    new-instance v1, Ljava/io/File;

    .line 4
    .line 5
    const-string v2, "payload"

    .line 6
    .line 7
    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 8
    .line 9
    .line 10
    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 11
    .line 12
    .line 13
    :try_start_0
    const-string p2, "wt"

    .line 14
    .line 15
    invoke-virtual {p0, p1, p2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;Ljava/lang/String;)Ljava/io/OutputStream;

    .line 16
    .line 17
    .line 18
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 19
    if-eqz p0, :cond_2

    .line 20
    .line 21
    const/high16 p1, 0x10000

    .line 22
    .line 23
    :try_start_1
    new-array p2, p1, [B

    .line 24
    .line 25
    :goto_0
    const-wide/16 v1, 0x0

    .line 26
    .line 27
    cmp-long v3, p3, v1

    .line 28
    .line 29
    if-lez v3, :cond_1

    .line 30
    .line 31
    int-to-long v1, p1

    .line 32
    invoke-static {p3, p4, v1, v2}, Ljava/lang/Math;->min(JJ)J

    .line 33
    .line 34
    .line 35
    move-result-wide v1

    .line 36
    long-to-int v2, v1

    .line 37
    const/4 v1, 0x0

    .line 38
    invoke-virtual {v0, p2, v1, v2}, Ljava/io/InputStream;->read([BII)I

    .line 39
    .line 40
    .line 41
    move-result v2

    .line 42
    if-lez v2, :cond_0

    .line 43
    .line 44
    invoke-virtual {p0, p2, v1, v2}, Ljava/io/OutputStream;->write([BII)V

    .line 45
    .line 46
    .line 47
    int-to-long v1, v2

    .line 48
    sub-long/2addr p3, v1

    .line 49
    goto :goto_0

    .line 50
    :catchall_0
    move-exception p1

    .line 51
    goto :goto_1

    .line 52
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 53
    .line 54
    const-string p2, "files.export_changed"

    .line 55
    .line 56
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 57
    .line 58
    .line 59
    throw p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 60
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 61
    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 64
    .line 65
    .line 66
    return-void

    .line 67
    :catchall_1
    move-exception p0

    .line 68
    goto :goto_3

    .line 69
    :cond_2
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    .line 70
    .line 71
    const-string p2, "files.android_io"

    .line 72
    .line 73
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 74
    .line 75
    .line 76
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 77
    :goto_1
    if-eqz p0, :cond_3

    .line 78
    .line 79
    :try_start_4
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 80
    .line 81
    .line 82
    goto :goto_2

    .line 83
    :catchall_2
    move-exception p0

    .line 84
    :try_start_5
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 85
    .line 86
    .line 87
    :cond_3
    :goto_2
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 88
    :goto_3
    :try_start_6
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 89
    .line 90
    .line 91
    goto :goto_4

    .line 92
    :catchall_3
    move-exception p1

    .line 93
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 94
    .line 95
    .line 96
    :goto_4
    goto :goto_6

    .line 97
    :goto_5
    throw p0

    .line 98
    :goto_6
    goto :goto_5
.end method

.method private static j(Landroid/content/ContentResolver;Ljava/io/File;Lcom/lituty/megacraftpe/t0;)Ljava/lang/String;
    .locals 9

    .line 1
    new-instance v0, Landroid/content/ContentValues;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 4
    .line 5
    .line 6
    iget-object v1, p2, Lcom/lituty/megacraftpe/t0;->c:Ljava/lang/String;

    .line 7
    .line 8
    const-string v2, "_display_name"

    .line 9
    .line 10
    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const-string v1, "mime_type"

    .line 14
    .line 15
    iget-object v2, p2, Lcom/lituty/megacraftpe/t0;->d:Ljava/lang/String;

    .line 16
    .line 17
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 18
    .line 19
    .line 20
    const-string v1, "relative_path"

    .line 21
    .line 22
    sget-object v2, Lcom/lituty/megacraftpe/u0;->g:Ljava/lang/String;

    .line 23
    .line 24
    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 25
    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 29
    .line 30
    .line 31
    move-result-object v2

    .line 32
    const-string v3, "is_pending"

    .line 33
    .line 34
    invoke-virtual {v0, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 35
    .line 36
    .line 37
    const-string v2, "external_primary"

    .line 38
    .line 39
    invoke-static {v2}, La/u0;->a(Ljava/lang/String;)Landroid/net/Uri;

    .line 40
    .line 41
    .line 42
    move-result-object v2

    .line 43
    invoke-virtual {p0, v2, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    .line 44
    .line 45
    .line 46
    move-result-object v2

    .line 47
    const-string v4, "files.android_io"

    .line 48
    .line 49
    if-eqz v2, :cond_5

    .line 50
    .line 51
    const/4 v5, 0x0

    .line 52
    const/4 v6, 0x0

    .line 53
    :try_start_0
    iget-wide v7, p2, Lcom/lituty/megacraftpe/t0;->g:J

    .line 54
    .line 55
    invoke-static {p0, v2, p1, v7, v8}, Lcom/lituty/megacraftpe/u0;->i(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;J)V

    .line 56
    .line 57
    .line 58
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    .line 59
    .line 60
    .line 61
    move-result p1

    .line 62
    if-eqz p1, :cond_3

    .line 63
    .line 64
    invoke-virtual {v0}, Landroid/content/ContentValues;->clear()V

    .line 65
    .line 66
    .line 67
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 68
    .line 69
    .line 70
    move-result-object p1

    .line 71
    invoke-virtual {v0, v3, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 72
    .line 73
    .line 74
    invoke-virtual {p0, v2, v0, v6, v6}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 75
    .line 76
    .line 77
    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 78
    if-ne p1, v1, :cond_0

    .line 79
    .line 80
    goto :goto_0

    .line 81
    :cond_0
    const/4 v1, 0x0

    .line 82
    :goto_0
    if-eqz v1, :cond_2

    .line 83
    .line 84
    :try_start_1
    iget-object p1, p2, Lcom/lituty/megacraftpe/t0;->c:Ljava/lang/String;

    .line 85
    .line 86
    invoke-static {p0, v2, p1}, Lcom/lituty/megacraftpe/u0;->g(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    .line 87
    .line 88
    .line 89
    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 90
    if-nez v1, :cond_1

    .line 91
    .line 92
    :try_start_2
    invoke-virtual {p0, v2, v6, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 93
    .line 94
    .line 95
    :catch_0
    :cond_1
    return-object p1

    .line 96
    :catchall_0
    move-exception p1

    .line 97
    move v5, v1

    .line 98
    goto :goto_1

    .line 99
    :cond_2
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    .line 100
    .line 101
    invoke-direct {p1, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 102
    .line 103
    .line 104
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 105
    :catchall_1
    move-exception p1

    .line 106
    goto :goto_1

    .line 107
    :cond_3
    :try_start_4
    new-instance p1, Ljava/io/IOException;

    .line 108
    .line 109
    const-string p2, "files.exchange_closed"

    .line 110
    .line 111
    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 112
    .line 113
    .line 114
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 115
    :goto_1
    if-nez v5, :cond_4

    .line 116
    .line 117
    :try_start_5
    invoke-virtual {p0, v2, v6, v6}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1

    .line 118
    .line 119
    .line 120
    :catch_1
    :cond_4
    throw p1

    .line 121
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 122
    .line 123
    invoke-direct {p0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 124
    .line 125
    .line 126
    throw p0
.end method

.method private static k(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V
    .locals 9

    .line 1
    new-instance v0, Ljava/io/File;

    .line 2
    .line 3
    const-string v1, "payload.part"

    .line 4
    .line 5
    invoke-direct {v0, p2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 6
    .line 7
    .line 8
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    .line 9
    .line 10
    .line 11
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 12
    :try_start_1
    new-instance p1, Ljava/io/FileOutputStream;

    .line 13
    .line 14
    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 15
    .line 16
    .line 17
    const-string v1, "files.android_io"

    .line 18
    .line 19
    if-eqz p0, :cond_3

    .line 20
    .line 21
    const/high16 v2, 0x10000

    .line 22
    .line 23
    :try_start_2
    new-array v2, v2, [B

    .line 24
    .line 25
    const-wide/16 v3, 0x0

    .line 26
    .line 27
    :goto_0
    invoke-virtual {p0, v2}, Ljava/io/InputStream;->read([B)I

    .line 28
    .line 29
    .line 30
    move-result v5

    .line 31
    const/4 v6, -0x1

    .line 32
    if-eq v5, v6, :cond_1

    .line 33
    .line 34
    int-to-long v6, v5

    .line 35
    add-long/2addr v3, v6

    .line 36
    const-wide/32 v6, 0x20000000

    .line 37
    .line 38
    .line 39
    cmp-long v8, v3, v6

    .line 40
    .line 41
    if-gtz v8, :cond_0

    .line 42
    .line 43
    const/4 v6, 0x0

    .line 44
    invoke-virtual {p1, v2, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V

    .line 45
    .line 46
    .line 47
    goto :goto_0

    .line 48
    :catchall_0
    move-exception p2

    .line 49
    goto :goto_1

    .line 50
    :cond_0
    new-instance p2, Ljava/io/IOException;

    .line 51
    .line 52
    const-string v1, "files.storage_limit"

    .line 53
    .line 54
    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 55
    .line 56
    .line 57
    throw p2

    .line 58
    :cond_1
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    .line 59
    .line 60
    .line 61
    move-result-object v2

    .line 62
    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 63
    .line 64
    .line 65
    :try_start_3
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 66
    .line 67
    .line 68
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 69
    .line 70
    .line 71
    new-instance p0, Ljava/io/File;

    .line 72
    .line 73
    const-string p1, "payload"

    .line 74
    .line 75
    invoke-direct {p0, p2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 76
    .line 77
    .line 78
    invoke-virtual {v0, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 79
    .line 80
    .line 81
    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 82
    if-eqz p0, :cond_2

    .line 83
    .line 84
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 85
    .line 86
    .line 87
    return-void

    .line 88
    :cond_2
    :try_start_5
    new-instance p0, Ljava/io/IOException;

    .line 89
    .line 90
    invoke-direct {p0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 91
    .line 92
    .line 93
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 94
    :catchall_1
    move-exception p0

    .line 95
    goto :goto_5

    .line 96
    :catchall_2
    move-exception p1

    .line 97
    goto :goto_3

    .line 98
    :cond_3
    :try_start_6
    new-instance p2, Ljava/io/IOException;

    .line 99
    .line 100
    invoke-direct {p2, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 101
    .line 102
    .line 103
    throw p2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 104
    :goto_1
    :try_start_7
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .line 105
    .line 106
    .line 107
    goto :goto_2

    .line 108
    :catchall_3
    move-exception p1

    .line 109
    :try_start_8
    invoke-virtual {p2, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 110
    .line 111
    .line 112
    :goto_2
    throw p2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    .line 113
    :goto_3
    if-eqz p0, :cond_4

    .line 114
    .line 115
    :try_start_9
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    .line 116
    .line 117
    .line 118
    goto :goto_4

    .line 119
    :catchall_4
    move-exception p0

    .line 120
    :try_start_a
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 121
    .line 122
    .line 123
    :cond_4
    :goto_4
    throw p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 124
    :goto_5
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 125
    .line 126
    .line 127
    goto :goto_7

    .line 128
    :goto_6
    throw p0

    .line 129
    :goto_7
    goto :goto_6
.end method

.method private synthetic l()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/u0;->d:Z

    .line 3
    .line 4
    return-void
.end method

.method private synthetic m(Lcom/lituty/megacraftpe/t0;Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 9

    .line 1
    :try_start_0
    iget-object v0, p1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 2
    .line 3
    invoke-direct {p0, v0}, Lcom/lituty/megacraftpe/u0;->t(Ljava/lang/String;)Ljava/io/File;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    .line 8
    .line 9
    .line 10
    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 11
    if-nez v1, :cond_0

    .line 12
    .line 13
    iget-object p1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 14
    .line 15
    new-instance p2, Lcom/lituty/megacraftpe/s0;

    .line 16
    .line 17
    invoke-direct {p2, p0}, Lcom/lituty/megacraftpe/s0;-><init>(Lcom/lituty/megacraftpe/u0;)V

    .line 18
    .line 19
    .line 20
    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 21
    .line 22
    .line 23
    return-void

    .line 24
    :cond_0
    :try_start_1
    iget-boolean v1, p1, Lcom/lituty/megacraftpe/t0;->e:Z

    .line 25
    .line 26
    if-eqz v1, :cond_1

    .line 27
    .line 28
    iget-object v1, p1, Lcom/lituty/megacraftpe/t0;->c:Ljava/lang/String;

    .line 29
    .line 30
    invoke-static {p2, p3, v1}, Lcom/lituty/megacraftpe/u0;->g(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    .line 31
    .line 32
    .line 33
    move-result-object v1

    .line 34
    invoke-static {p2, p3, v0}, Lcom/lituty/megacraftpe/u0;->k(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;)V

    .line 35
    .line 36
    .line 37
    const-string p2, "private"

    .line 38
    .line 39
    :goto_0
    move-object v7, p2

    .line 40
    move-object v6, v1

    .line 41
    goto :goto_1

    .line 42
    :catchall_0
    move-exception p1

    .line 43
    goto :goto_5

    .line 44
    :catch_0
    move-exception p2

    .line 45
    goto :goto_3

    .line 46
    :cond_1
    if-eqz p3, :cond_2

    .line 47
    .line 48
    iget-wide v1, p1, Lcom/lituty/megacraftpe/t0;->g:J

    .line 49
    .line 50
    invoke-static {p2, p3, v0, v1, v2}, Lcom/lituty/megacraftpe/u0;->i(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/io/File;J)V

    .line 51
    .line 52
    .line 53
    iget-object v0, p1, Lcom/lituty/megacraftpe/t0;->c:Ljava/lang/String;

    .line 54
    .line 55
    invoke-static {p2, p3, v0}, Lcom/lituty/megacraftpe/u0;->g(Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v1

    .line 59
    const-string p2, "document"

    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_2
    invoke-static {p2, v0, p1}, Lcom/lituty/megacraftpe/u0;->j(Landroid/content/ContentResolver;Ljava/io/File;Lcom/lituty/megacraftpe/t0;)Ljava/lang/String;

    .line 63
    .line 64
    .line 65
    move-result-object v1

    .line 66
    const-string p2, "downloads"

    .line 67
    .line 68
    goto :goto_0

    .line 69
    :goto_1
    iget-object v3, p1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 70
    .line 71
    const-string v8, ""

    .line 72
    .line 73
    const/4 v4, 0x1

    .line 74
    const/4 v5, 0x0

    .line 75
    move-object v2, p0

    .line 76
    invoke-direct/range {v2 .. v8}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 77
    .line 78
    .line 79
    iget-object p1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 80
    .line 81
    new-instance p2, Lcom/lituty/megacraftpe/s0;

    .line 82
    .line 83
    invoke-direct {p2, p0}, Lcom/lituty/megacraftpe/s0;-><init>(Lcom/lituty/megacraftpe/u0;)V

    .line 84
    .line 85
    .line 86
    :goto_2
    invoke-virtual {p1, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 87
    .line 88
    .line 89
    goto :goto_4

    .line 90
    :goto_3
    :try_start_2
    iget-object v1, p1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 91
    .line 92
    const-string v4, ""

    .line 93
    .line 94
    const-string v5, ""

    .line 95
    .line 96
    invoke-static {p2}, Lcom/lituty/megacraftpe/u0;->n(Ljava/lang/Exception;)Ljava/lang/String;

    .line 97
    .line 98
    .line 99
    move-result-object v6

    .line 100
    const/4 v2, 0x0

    .line 101
    const/4 v3, 0x0

    .line 102
    move-object v0, p0

    .line 103
    invoke-direct/range {v0 .. v6}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 104
    .line 105
    .line 106
    iget-object p1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 107
    .line 108
    new-instance p2, Lcom/lituty/megacraftpe/s0;

    .line 109
    .line 110
    invoke-direct {p2, p0}, Lcom/lituty/megacraftpe/s0;-><init>(Lcom/lituty/megacraftpe/u0;)V

    .line 111
    .line 112
    .line 113
    goto :goto_2

    .line 114
    :goto_4
    return-void

    .line 115
    :goto_5
    iget-object p2, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 116
    .line 117
    new-instance p3, Lcom/lituty/megacraftpe/s0;

    .line 118
    .line 119
    invoke-direct {p3, p0}, Lcom/lituty/megacraftpe/s0;-><init>(Lcom/lituty/megacraftpe/u0;)V

    .line 120
    .line 121
    .line 122
    invoke-virtual {p2, p3}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 123
    .line 124
    .line 125
    goto :goto_7

    .line 126
    :goto_6
    throw p1

    .line 127
    :goto_7
    goto :goto_6
.end method

.method private static n(Ljava/lang/Exception;)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    .line 2
    .line 3
    .line 4
    move-result-object p0

    .line 5
    if-eqz p0, :cond_0

    .line 6
    .line 7
    const-string v0, "files\\.[a-z_]+"

    .line 8
    .line 9
    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 10
    .line 11
    .line 12
    move-result v0

    .line 13
    if-eqz v0, :cond_0

    .line 14
    .line 15
    goto :goto_0

    .line 16
    :cond_0
    const-string p0, "files.android_io"

    .line 17
    .line 18
    :goto_0
    return-object p0
.end method

.method private q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 1
    :try_start_0
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/u0;->t(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 2
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 3
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "result.part"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 4
    :try_start_1
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "ok"

    invoke-virtual {v1, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "cancelled"

    invoke-virtual {p2, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string p3, "name"

    invoke-virtual {p2, p3, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p3, "location"

    .line 5
    invoke-virtual {p2, p3, p5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string p3, "error"

    invoke-virtual {p2, p3, p6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual {p2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p2

    sget-object p3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 6
    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 7
    :try_start_2
    invoke-virtual {p3, p2}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 8
    :try_start_3
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    .line 9
    new-instance p2, Ljava/io/File;

    const-string p3, "result.json"

    invoke-direct {p2, p1, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz p1, :cond_1

    .line 10
    :try_start_4
    invoke-virtual {v0}, Ljava/io/File;->delete()Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_2

    .line 11
    :cond_1
    :try_start_5
    new-instance p1, Ljava/io/IOException;

    const-string p2, "files.report_failed"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p1

    .line 12
    :try_start_6
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p2

    :try_start_7
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 13
    :goto_1
    :try_start_8
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 14
    throw p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 15
    :catch_0
    const-string p1, "MegaCraft"

    const-string p2, "Unable to publish mod file transfer result"

    invoke-static {p1, p2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method static r(Ljava/lang/String;Ljava/lang/String;)Z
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
    if-eqz p0, :cond_0

    .line 8
    .line 9
    const-string p0, "/local/mod-files"

    .line 10
    .line 11
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method private t(Ljava/lang/String;)Ljava/io/File;
    .locals 5

    .line 1
    const-string v0, "[a-f0-9]{32}"

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 4
    .line 5
    .line 6
    move-result v0

    .line 7
    const-string v1, "files.invalid_request"

    .line 8
    .line 9
    if-eqz v0, :cond_1

    .line 10
    .line 11
    new-instance v0, Ljava/io/File;

    .line 12
    .line 13
    iget-object v2, p0, Lcom/lituty/megacraftpe/u0;->b:Ljava/io/File;

    .line 14
    .line 15
    invoke-direct {v0, v2, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    invoke-virtual {v0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    new-instance v3, Ljava/io/File;

    .line 23
    .line 24
    iget-object v4, p0, Lcom/lituty/megacraftpe/u0;->b:Ljava/io/File;

    .line 25
    .line 26
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    .line 27
    .line 28
    .line 29
    move-result-object v4

    .line 30
    invoke-direct {v3, v4, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    .line 34
    .line 35
    .line 36
    move-result p1

    .line 37
    if-eqz p1, :cond_0

    .line 38
    .line 39
    return-object v0

    .line 40
    :cond_0
    new-instance p1, Ljava/io/IOException;

    .line 41
    .line 42
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 43
    .line 44
    .line 45
    throw p1

    .line 46
    :cond_1
    new-instance p1, Ljava/io/IOException;

    .line 47
    .line 48
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 49
    .line 50
    .line 51
    throw p1
.end method


# virtual methods
.method d(IILandroid/content/Intent;)Z
    .locals 9

    .line 1
    const/16 v0, 0x3ee

    .line 2
    .line 3
    const/4 v1, 0x0

    .line 4
    if-eq p1, v0, :cond_0

    .line 5
    .line 6
    return v1

    .line 7
    :cond_0
    iget-object p1, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 8
    .line 9
    const/4 v0, 0x0

    .line 10
    iput-object v0, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 11
    .line 12
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/u0;->f:Z

    .line 13
    .line 14
    const/4 v1, 0x1

    .line 15
    if-eqz p1, :cond_5

    .line 16
    .line 17
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/u0;->e:Z

    .line 18
    .line 19
    if-eqz v2, :cond_1

    .line 20
    .line 21
    goto :goto_2

    .line 22
    :cond_1
    if-nez p3, :cond_2

    .line 23
    .line 24
    goto :goto_0

    .line 25
    :cond_2
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    .line 26
    .line 27
    .line 28
    move-result-object v0

    .line 29
    :goto_0
    const/4 p3, -0x1

    .line 30
    if-ne p2, p3, :cond_4

    .line 31
    .line 32
    if-nez v0, :cond_3

    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_3
    invoke-direct {p0, p1, v0}, Lcom/lituty/megacraftpe/u0;->h(Lcom/lituty/megacraftpe/t0;Landroid/net/Uri;)V

    .line 36
    .line 37
    .line 38
    goto :goto_2

    .line 39
    :cond_4
    :goto_1
    iget-object v3, p1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 40
    .line 41
    const-string v7, ""

    .line 42
    .line 43
    const-string v8, ""

    .line 44
    .line 45
    const/4 v4, 0x0

    .line 46
    const/4 v5, 0x1

    .line 47
    const-string v6, ""

    .line 48
    .line 49
    move-object v2, p0

    .line 50
    invoke-direct/range {v2 .. v8}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 51
    .line 52
    .line 53
    :cond_5
    :goto_2
    return v1
.end method

.method f()V
    .locals 9

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/u0;->e:Z

    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 5
    .line 6
    if-eqz v0, :cond_0

    .line 7
    .line 8
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/u0;->f:Z

    .line 9
    .line 10
    if-nez v1, :cond_0

    .line 11
    .line 12
    iget-object v3, v0, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 13
    .line 14
    const-string v7, ""

    .line 15
    .line 16
    const-string v8, ""

    .line 17
    .line 18
    const/4 v4, 0x0

    .line 19
    const/4 v5, 0x1

    .line 20
    const-string v6, ""

    .line 21
    .line 22
    move-object v2, p0

    .line 23
    invoke-direct/range {v2 .. v8}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 24
    .line 25
    .line 26
    :cond_0
    const/4 v0, 0x0

    .line 27
    iput-object v0, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 28
    .line 29
    return-void
.end method

.method o(Ljava/lang/String;)V
    .locals 7

    .line 1
    const-string v0, ""

    .line 2
    .line 3
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    .line 4
    .line 5
    .line 6
    move-result v1

    .line 7
    const/16 v2, 0x2000

    .line 8
    .line 9
    if-gt v1, v2, :cond_0

    .line 10
    .line 11
    new-instance v1, Lorg/json/JSONObject;

    .line 12
    .line 13
    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    const-string v2, "id"

    .line 17
    .line 18
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    .line 19
    .line 20
    .line 21
    move-result-object v0

    .line 22
    goto :goto_0

    .line 23
    :catch_0
    move-exception p1

    .line 24
    move-object v1, v0

    .line 25
    goto/16 :goto_3

    .line 26
    .line 27
    :cond_0
    :goto_0
    new-instance v1, Lcom/lituty/megacraftpe/t0;

    .line 28
    .line 29
    invoke-direct {v1, p1}, Lcom/lituty/megacraftpe/t0;-><init>(Ljava/lang/String;)V

    .line 30
    .line 31
    .line 32
    iget-object p1, v1, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 33
    .line 34
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/u0;->t(Ljava/lang/String;)Ljava/io/File;

    .line 35
    .line 36
    .line 37
    move-result-object p1

    .line 38
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    .line 39
    .line 40
    .line 41
    move-result p1

    .line 42
    if-nez p1, :cond_1

    .line 43
    .line 44
    return-void

    .line 45
    :cond_1
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/u0;->e:Z

    .line 46
    .line 47
    if-nez p1, :cond_6

    .line 48
    .line 49
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/u0;->d:Z

    .line 50
    .line 51
    if-nez p1, :cond_6

    .line 52
    .line 53
    iget-object p1, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 54
    .line 55
    if-nez p1, :cond_6

    .line 56
    .line 57
    iget-boolean p1, v1, Lcom/lituty/megacraftpe/t0;->f:Z

    .line 58
    .line 59
    const/4 v2, 0x0

    .line 60
    if-eqz p1, :cond_2

    .line 61
    .line 62
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 63
    .line 64
    const/16 v3, 0x1d

    .line 65
    .line 66
    if-lt p1, v3, :cond_2

    .line 67
    .line 68
    invoke-direct {p0, v1, v2}, Lcom/lituty/megacraftpe/u0;->h(Lcom/lituty/megacraftpe/t0;Landroid/net/Uri;)V

    .line 69
    .line 70
    .line 71
    return-void

    .line 72
    :cond_2
    new-instance p1, Landroid/content/Intent;

    .line 73
    .line 74
    iget-boolean v3, v1, Lcom/lituty/megacraftpe/t0;->e:Z

    .line 75
    .line 76
    if-eqz v3, :cond_3

    .line 77
    .line 78
    const-string v3, "android.intent.action.OPEN_DOCUMENT"

    .line 79
    .line 80
    goto :goto_1

    .line 81
    :cond_3
    const-string v3, "android.intent.action.CREATE_DOCUMENT"

    .line 82
    .line 83
    :goto_1
    invoke-direct {p1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 84
    .line 85
    .line 86
    const-string v3, "android.intent.category.OPENABLE"

    .line 87
    .line 88
    invoke-virtual {p1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 89
    .line 90
    .line 91
    iget-object v3, v1, Lcom/lituty/megacraftpe/t0;->d:Ljava/lang/String;

    .line 92
    .line 93
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 94
    .line 95
    .line 96
    iget-boolean v3, v1, Lcom/lituty/megacraftpe/t0;->e:Z

    .line 97
    .line 98
    if-eqz v3, :cond_4

    .line 99
    .line 100
    const/4 v3, 0x1

    .line 101
    goto :goto_2

    .line 102
    :cond_4
    const/4 v3, 0x2

    .line 103
    :goto_2
    invoke-virtual {p1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 104
    .line 105
    .line 106
    iget-boolean v3, v1, Lcom/lituty/megacraftpe/t0;->e:Z

    .line 107
    .line 108
    if-nez v3, :cond_5

    .line 109
    .line 110
    const-string v3, "android.intent.extra.TITLE"

    .line 111
    .line 112
    iget-object v4, v1, Lcom/lituty/megacraftpe/t0;->c:Ljava/lang/String;

    .line 113
    .line 114
    invoke-virtual {p1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 115
    .line 116
    .line 117
    :cond_5
    iput-object v1, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 118
    .line 119
    const/4 v1, 0x0

    .line 120
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/u0;->f:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 121
    .line 122
    :try_start_1
    iget-object v1, p0, Lcom/lituty/megacraftpe/u0;->a:Landroid/app/Activity;

    .line 123
    .line 124
    const/16 v3, 0x3ee

    .line 125
    .line 126
    invoke-virtual {v1, p1, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 127
    .line 128
    .line 129
    goto :goto_4

    .line 130
    :catch_1
    move-exception p1

    .line 131
    :try_start_2
    iput-object v2, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 132
    .line 133
    new-instance v1, Ljava/io/IOException;

    .line 134
    .line 135
    const-string v2, "files.picker_unavailable"

    .line 136
    .line 137
    invoke-direct {v1, v2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 138
    .line 139
    .line 140
    throw v1

    .line 141
    :cond_6
    new-instance p1, Ljava/io/IOException;

    .line 142
    .line 143
    const-string v1, "files.busy"

    .line 144
    .line 145
    invoke-direct {p1, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 146
    .line 147
    .line 148
    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 149
    :goto_3
    const-string v5, ""

    .line 150
    .line 151
    invoke-static {p1}, Lcom/lituty/megacraftpe/u0;->n(Ljava/lang/Exception;)Ljava/lang/String;

    .line 152
    .line 153
    .line 154
    move-result-object v6

    .line 155
    const/4 v2, 0x0

    .line 156
    const/4 v3, 0x0

    .line 157
    const-string v4, ""

    .line 158
    .line 159
    move-object v0, p0

    .line 160
    invoke-direct/range {v0 .. v6}, Lcom/lituty/megacraftpe/u0;->q(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 161
    .line 162
    .line 163
    :goto_4
    return-void
.end method

.method p(Landroid/os/Bundle;)V
    .locals 3

    .line 1
    :try_start_0
    new-instance v0, Lcom/lituty/megacraftpe/t0;

    .line 2
    .line 3
    const-string v1, "megacraft.fileTransfer"

    .line 4
    .line 5
    const-string v2, ""

    .line 6
    .line 7
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object p1

    .line 11
    invoke-direct {v0, p1}, Lcom/lituty/megacraftpe/t0;-><init>(Ljava/lang/String;)V

    .line 12
    .line 13
    .line 14
    iget-object p1, v0, Lcom/lituty/megacraftpe/t0;->a:Ljava/lang/String;

    .line 15
    .line 16
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/u0;->t(Ljava/lang/String;)Ljava/io/File;

    .line 17
    .line 18
    .line 19
    move-result-object p1

    .line 20
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    .line 21
    .line 22
    .line 23
    move-result p1

    .line 24
    if-eqz p1, :cond_0

    .line 25
    .line 26
    iput-object v0, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 27
    .line 28
    :catch_0
    :cond_0
    return-void
.end method

.method s(Landroid/os/Bundle;)V
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/u0;->c:Lcom/lituty/megacraftpe/t0;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v1, 0x1

    .line 7
    iput-boolean v1, p0, Lcom/lituty/megacraftpe/u0;->f:Z

    .line 8
    .line 9
    const-string v1, "megacraft.fileTransfer"

    .line 10
    .line 11
    iget-object v0, v0, Lcom/lituty/megacraftpe/t0;->b:Ljava/lang/String;

    .line 12
    .line 13
    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    return-void
.end method
