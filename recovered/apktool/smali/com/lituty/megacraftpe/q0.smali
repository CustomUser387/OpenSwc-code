.class final Lcom/lituty/megacraftpe/q0;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/AutoCloseable;


# instance fields
.field private final a:Ljava/util/Map;

.field private final b:Ljava/security/SecureRandom;

.field private c:Ljava/net/ServerSocket;

.field private d:I

.field private e:Z


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Ljava/util/LinkedHashMap;

    .line 5
    .line 6
    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 10
    .line 11
    new-instance v0, Ljava/security/SecureRandom;

    .line 12
    .line 13
    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    .line 14
    .line 15
    .line 16
    iput-object v0, p0, Lcom/lituty/megacraftpe/q0;->b:Ljava/security/SecureRandom;

    .line 17
    .line 18
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/q0;Ljava/net/ServerSocket;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/q0;->d(Ljava/net/ServerSocket;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private b(Ljava/net/ServerSocket;)V
    .locals 2

    .line 1
    :cond_0
    :goto_0
    invoke-virtual {p1}, Ljava/net/ServerSocket;->isClosed()Z

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    if-nez v0, :cond_2

    .line 6
    .line 7
    :try_start_0
    invoke-virtual {p1}, Ljava/net/ServerSocket;->accept()Ljava/net/Socket;

    .line 8
    .line 9
    .line 10
    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 11
    :try_start_1
    invoke-virtual {p1}, Ljava/net/ServerSocket;->getLocalPort()I

    .line 12
    .line 13
    .line 14
    move-result v1

    .line 15
    invoke-direct {p0, v0, v1}, Lcom/lituty/megacraftpe/q0;->i(Ljava/net/Socket;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 16
    .line 17
    .line 18
    if-eqz v0, :cond_0

    .line 19
    .line 20
    :try_start_2
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 21
    .line 22
    .line 23
    goto :goto_0

    .line 24
    :catch_0
    nop

    .line 25
    goto :goto_0

    .line 26
    :catchall_0
    move-exception v1

    .line 27
    if-eqz v0, :cond_1

    .line 28
    .line 29
    :try_start_3
    invoke-virtual {v0}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 30
    .line 31
    .line 32
    goto :goto_1

    .line 33
    :catchall_1
    move-exception v0

    .line 34
    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    .line 35
    .line 36
    .line 37
    :cond_1
    :goto_1
    throw v1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 38
    :cond_2
    return-void
.end method

.method static c(Ljava/lang/String;)Z
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-eqz p0, :cond_1

    .line 3
    .line 4
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    .line 5
    .line 6
    .line 7
    move-result v1

    .line 8
    const/16 v2, 0x100

    .line 9
    .line 10
    if-le v1, v2, :cond_0

    .line 11
    .line 12
    goto :goto_0

    .line 13
    :cond_0
    :try_start_0
    new-instance v1, Ljava/net/URI;

    .line 14
    .line 15
    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 16
    .line 17
    .line 18
    const-string p0, "http"

    .line 19
    .line 20
    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    .line 21
    .line 22
    .line 23
    move-result-object v2

    .line 24
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 25
    .line 26
    .line 27
    move-result p0

    .line 28
    if-eqz p0, :cond_1

    .line 29
    .line 30
    const-string p0, "127.0.0.1"

    .line 31
    .line 32
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    .line 33
    .line 34
    .line 35
    move-result-object v2

    .line 36
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 37
    .line 38
    .line 39
    move-result p0

    .line 40
    if-eqz p0, :cond_1

    .line 41
    .line 42
    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    .line 43
    .line 44
    .line 45
    move-result p0

    .line 46
    if-lez p0, :cond_1

    .line 47
    .line 48
    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    .line 49
    .line 50
    .line 51
    move-result p0

    .line 52
    const v2, 0xffff

    .line 53
    .line 54
    .line 55
    if-gt p0, v2, :cond_1

    .line 56
    .line 57
    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    .line 58
    .line 59
    .line 60
    move-result-object p0

    .line 61
    if-nez p0, :cond_1

    .line 62
    .line 63
    invoke-virtual {v1}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object p0

    .line 67
    if-nez p0, :cond_1

    .line 68
    .line 69
    invoke-virtual {v1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    .line 70
    .line 71
    .line 72
    move-result-object p0

    .line 73
    if-nez p0, :cond_1

    .line 74
    .line 75
    invoke-virtual {v1}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    .line 76
    .line 77
    .line 78
    move-result-object p0

    .line 79
    const-string v1, "/megacraft/mod-error/[0-9a-f]{32}\\.txt"

    .line 80
    .line 81
    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    .line 82
    .line 83
    .line 84
    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 85
    if-eqz p0, :cond_1

    .line 86
    .line 87
    const/4 v0, 0x1

    .line 88
    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method private synthetic d(Ljava/net/ServerSocket;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1}, Lcom/lituty/megacraftpe/q0;->b(Ljava/net/ServerSocket;)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static e(Ljava/io/BufferedInputStream;[I)Ljava/lang/String;
    .locals 4

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    :goto_0
    const/4 v1, 0x0

    .line 7
    aget v2, p1, v1

    .line 8
    .line 9
    add-int/lit8 v3, v2, -0x1

    .line 10
    .line 11
    aput v3, p1, v1

    .line 12
    .line 13
    if-lez v2, :cond_5

    .line 14
    .line 15
    invoke-virtual {p0}, Ljava/io/BufferedInputStream;->read()I

    .line 16
    .line 17
    .line 18
    move-result v1

    .line 19
    if-gez v1, :cond_0

    .line 20
    .line 21
    const/4 p0, 0x0

    .line 22
    return-object p0

    .line 23
    :cond_0
    const/16 v2, 0xa

    .line 24
    .line 25
    if-ne v1, v2, :cond_1

    .line 26
    .line 27
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 28
    .line 29
    .line 30
    move-result-object p0

    .line 31
    return-object p0

    .line 32
    :cond_1
    const/16 v2, 0xd

    .line 33
    .line 34
    if-ne v1, v2, :cond_2

    .line 35
    .line 36
    goto :goto_0

    .line 37
    :cond_2
    const/16 v2, 0x20

    .line 38
    .line 39
    if-ge v1, v2, :cond_3

    .line 40
    .line 41
    const/16 v2, 0x9

    .line 42
    .line 43
    if-ne v1, v2, :cond_4

    .line 44
    .line 45
    :cond_3
    const/16 v2, 0x7e

    .line 46
    .line 47
    if-gt v1, v2, :cond_4

    .line 48
    .line 49
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    .line 50
    .line 51
    .line 52
    move-result v2

    .line 53
    const/16 v3, 0x800

    .line 54
    .line 55
    if-ge v2, v3, :cond_4

    .line 56
    .line 57
    int-to-char v1, v1

    .line 58
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    goto :goto_0

    .line 62
    :cond_4
    new-instance p0, Ljava/io/IOException;

    .line 63
    .line 64
    const-string p1, "invalid HTTP header"

    .line 65
    .line 66
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 67
    .line 68
    .line 69
    throw p0

    .line 70
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 71
    .line 72
    const-string p1, "HTTP headers too large"

    .line 73
    .line 74
    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 75
    .line 76
    .line 77
    goto :goto_2

    .line 78
    :goto_1
    throw p0

    .line 79
    :goto_2
    goto :goto_1
.end method

.method private static g(Ljava/net/Socket;ILjava/lang/String;Z)V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/StringBuilder;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 4
    .line 5
    .line 6
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 7
    .line 8
    .line 9
    const-string p2, "\n"

    .line 10
    .line 11
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 15
    .line 16
    .line 17
    move-result-object p2

    .line 18
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    .line 19
    .line 20
    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 21
    .line 22
    .line 23
    move-result-object p2

    .line 24
    invoke-static {p0, p1, p2, p3}, Lcom/lituty/megacraftpe/q0;->h(Ljava/net/Socket;I[BZ)V

    .line 25
    .line 26
    .line 27
    return-void
.end method

.method private static h(Ljava/net/Socket;I[BZ)V
    .locals 3

    .line 1
    const/16 v0, 0xc8

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    const-string v0, "OK"

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    const/16 v0, 0x190

    .line 9
    .line 10
    if-ne p1, v0, :cond_1

    .line 11
    .line 12
    const-string v0, "Bad Request"

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const/16 v0, 0x193

    .line 16
    .line 17
    if-ne p1, v0, :cond_2

    .line 18
    .line 19
    const-string v0, "Forbidden"

    .line 20
    .line 21
    goto :goto_0

    .line 22
    :cond_2
    const/16 v0, 0x194

    .line 23
    .line 24
    if-ne p1, v0, :cond_3

    .line 25
    .line 26
    const-string v0, "Not Found"

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_3
    const-string v0, "Method Not Allowed"

    .line 30
    .line 31
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    .line 32
    .line 33
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 34
    .line 35
    .line 36
    const-string v2, "HTTP/1.1 "

    .line 37
    .line 38
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    .line 40
    .line 41
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 42
    .line 43
    .line 44
    const-string p1, " "

    .line 45
    .line 46
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 47
    .line 48
    .line 49
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 50
    .line 51
    .line 52
    const-string p1, "\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Length: "

    .line 53
    .line 54
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 55
    .line 56
    .line 57
    array-length p1, p2

    .line 58
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 59
    .line 60
    .line 61
    const-string p1, "\r\nCache-Control: no-store\r\nX-Content-Type-Options: nosniff\r\nContent-Security-Policy: default-src \'none\'\r\nConnection: close\r\n\r\n"

    .line 62
    .line 63
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 64
    .line 65
    .line 66
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    invoke-virtual {p0}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    .line 71
    .line 72
    .line 73
    move-result-object p0

    .line 74
    sget-object v0, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    .line 75
    .line 76
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    .line 77
    .line 78
    .line 79
    move-result-object p1

    .line 80
    invoke-virtual {p0, p1}, Ljava/io/OutputStream;->write([B)V

    .line 81
    .line 82
    .line 83
    if-nez p3, :cond_4

    .line 84
    .line 85
    invoke-virtual {p0, p2}, Ljava/io/OutputStream;->write([B)V

    .line 86
    .line 87
    .line 88
    :cond_4
    invoke-virtual {p0}, Ljava/io/OutputStream;->flush()V

    .line 89
    .line 90
    .line 91
    return-void
.end method

.method private i(Ljava/net/Socket;I)V
    .locals 11

    .line 1
    const/16 v0, 0x5dc

    .line 2
    .line 3
    invoke-virtual {p1, v0}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 4
    .line 5
    .line 6
    new-instance v0, Ljava/io/BufferedInputStream;

    .line 7
    .line 8
    invoke-virtual {p1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    .line 9
    .line 10
    .line 11
    move-result-object v1

    .line 12
    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 13
    .line 14
    .line 15
    const/16 v1, 0x2000

    .line 16
    .line 17
    filled-new-array {v1}, [I

    .line 18
    .line 19
    .line 20
    move-result-object v1

    .line 21
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/q0;->e(Ljava/io/BufferedInputStream;[I)Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v2

    .line 25
    if-nez v2, :cond_0

    .line 26
    .line 27
    return-void

    .line 28
    :cond_0
    const-string v3, " "

    .line 29
    .line 30
    const/4 v4, -0x1

    .line 31
    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    .line 32
    .line 33
    .line 34
    move-result-object v2

    .line 35
    array-length v3, v2

    .line 36
    const/4 v4, 0x3

    .line 37
    const/16 v5, 0x190

    .line 38
    .line 39
    const/4 v6, 0x0

    .line 40
    if-ne v3, v4, :cond_a

    .line 41
    .line 42
    const/4 v3, 0x2

    .line 43
    aget-object v4, v2, v3

    .line 44
    .line 45
    const-string v7, "HTTP/1.1"

    .line 46
    .line 47
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v4

    .line 51
    if-nez v4, :cond_1

    .line 52
    .line 53
    aget-object v3, v2, v3

    .line 54
    .line 55
    const-string v4, "HTTP/1.0"

    .line 56
    .line 57
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    if-nez v3, :cond_1

    .line 62
    .line 63
    goto/16 :goto_1

    .line 64
    .line 65
    :cond_1
    aget-object v3, v2, v6

    .line 66
    .line 67
    const-string v4, "HEAD"

    .line 68
    .line 69
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v3

    .line 73
    aget-object v4, v2, v6

    .line 74
    .line 75
    const-string v7, "GET"

    .line 76
    .line 77
    invoke-virtual {v4, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 78
    .line 79
    .line 80
    move-result v4

    .line 81
    if-nez v4, :cond_2

    .line 82
    .line 83
    if-nez v3, :cond_2

    .line 84
    .line 85
    const/16 p2, 0x195

    .line 86
    .line 87
    const-string v0, "GET or HEAD required"

    .line 88
    .line 89
    invoke-static {p1, p2, v0, v6}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 90
    .line 91
    .line 92
    return-void

    .line 93
    :cond_2
    const/4 v4, 0x0

    .line 94
    :cond_3
    :goto_0
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/q0;->e(Ljava/io/BufferedInputStream;[I)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v7

    .line 98
    if-nez v7, :cond_4

    .line 99
    .line 100
    return-void

    .line 101
    :cond_4
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 102
    .line 103
    .line 104
    move-result v8

    .line 105
    if-eqz v8, :cond_7

    .line 106
    .line 107
    new-instance v0, Ljava/lang/StringBuilder;

    .line 108
    .line 109
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 110
    .line 111
    .line 112
    const-string v1, "127.0.0.1:"

    .line 113
    .line 114
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 115
    .line 116
    .line 117
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 118
    .line 119
    .line 120
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 121
    .line 122
    .line 123
    move-result-object p2

    .line 124
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 125
    .line 126
    .line 127
    move-result p2

    .line 128
    if-nez p2, :cond_5

    .line 129
    .line 130
    const/16 p2, 0x193

    .line 131
    .line 132
    const-string v0, "Local report host required"

    .line 133
    .line 134
    invoke-static {p1, p2, v0, v3}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 135
    .line 136
    .line 137
    return-void

    .line 138
    :cond_5
    monitor-enter p0

    .line 139
    :try_start_0
    iget-object p2, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 140
    .line 141
    const/4 v0, 0x1

    .line 142
    aget-object v0, v2, v0

    .line 143
    .line 144
    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    .line 146
    .line 147
    move-result-object p2

    .line 148
    check-cast p2, [B

    .line 149
    .line 150
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    if-nez p2, :cond_6

    .line 152
    .line 153
    const/16 p2, 0x194

    .line 154
    .line 155
    const-string v0, "Report is no longer available"

    .line 156
    .line 157
    invoke-static {p1, p2, v0, v3}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 158
    .line 159
    .line 160
    return-void

    .line 161
    :cond_6
    const/16 v0, 0xc8

    .line 162
    .line 163
    invoke-static {p1, v0, p2, v3}, Lcom/lituty/megacraftpe/q0;->h(Ljava/net/Socket;I[BZ)V

    .line 164
    .line 165
    .line 166
    return-void

    .line 167
    :catchall_0
    move-exception p1

    .line 168
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 169
    throw p1

    .line 170
    :cond_7
    const/16 v8, 0x3a

    .line 171
    .line 172
    invoke-virtual {v7, v8}, Ljava/lang/String;->indexOf(I)I

    .line 173
    .line 174
    .line 175
    move-result v8

    .line 176
    if-gtz v8, :cond_8

    .line 177
    .line 178
    const-string p2, "Bad header"

    .line 179
    .line 180
    invoke-static {p1, v5, p2, v3}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 181
    .line 182
    .line 183
    return-void

    .line 184
    :cond_8
    invoke-virtual {v7, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 185
    .line 186
    .line 187
    move-result-object v9

    .line 188
    const-string v10, "Host"

    .line 189
    .line 190
    invoke-virtual {v9, v10}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 191
    .line 192
    .line 193
    move-result v9

    .line 194
    if-eqz v9, :cond_3

    .line 195
    .line 196
    if-eqz v4, :cond_9

    .line 197
    .line 198
    const-string p2, "Duplicate host"

    .line 199
    .line 200
    invoke-static {p1, v5, p2, v3}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 201
    .line 202
    .line 203
    return-void

    .line 204
    :cond_9
    add-int/lit8 v8, v8, 0x1

    .line 205
    .line 206
    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 207
    .line 208
    .line 209
    move-result-object v4

    .line 210
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 211
    .line 212
    .line 213
    move-result-object v4

    .line 214
    goto :goto_0

    .line 215
    :cond_a
    :goto_1
    const-string p2, "Bad request"

    .line 216
    .line 217
    invoke-static {p1, v5, p2, v6}, Lcom/lituty/megacraftpe/q0;->g(Ljava/net/Socket;ILjava/lang/String;Z)V

    .line 218
    .line 219
    .line 220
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
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/q0;->e:Z

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 6
    .line 7
    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x0

    .line 11
    iput v0, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/q0;->c:Ljava/net/ServerSocket;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 14
    .line 15
    if-eqz v0, :cond_0

    .line 16
    .line 17
    :try_start_1
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 18
    .line 19
    .line 20
    goto :goto_0

    .line 21
    :catchall_0
    move-exception v0

    .line 22
    goto :goto_1

    .line 23
    :catch_0
    :cond_0
    :goto_0
    const/4 v0, 0x0

    .line 24
    :try_start_2
    iput-object v0, p0, Lcom/lituty/megacraftpe/q0;->c:Ljava/net/ServerSocket;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 25
    .line 26
    monitor-exit p0

    .line 27
    return-void

    .line 28
    :goto_1
    monitor-exit p0

    .line 29
    throw v0
.end method

.method declared-synchronized f([B)Ljava/lang/String;
    .locals 7

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/q0;->e:Z

    .line 3
    .line 4
    if-nez v0, :cond_5

    .line 5
    .line 6
    if-eqz p1, :cond_4

    .line 7
    .line 8
    array-length v0, p1

    .line 9
    if-eqz v0, :cond_4

    .line 10
    .line 11
    array-length v0, p1

    .line 12
    const/high16 v1, 0x10000

    .line 13
    .line 14
    if-gt v0, v1, :cond_4

    .line 15
    .line 16
    iget-object v0, p0, Lcom/lituty/megacraftpe/q0;->c:Ljava/net/ServerSocket;

    .line 17
    .line 18
    const/4 v1, 0x0

    .line 19
    if-nez v0, :cond_0

    .line 20
    .line 21
    new-instance v0, Ljava/net/ServerSocket;

    .line 22
    .line 23
    invoke-direct {v0}, Ljava/net/ServerSocket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 24
    .line 25
    .line 26
    :try_start_1
    new-instance v2, Ljava/net/InetSocketAddress;

    .line 27
    .line 28
    const-string v3, "127.0.0.1"

    .line 29
    .line 30
    invoke-static {v3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    .line 31
    .line 32
    .line 33
    move-result-object v3

    .line 34
    invoke-direct {v2, v3, v1}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    .line 35
    .line 36
    .line 37
    const/16 v3, 0x8

    .line 38
    .line 39
    invoke-virtual {v0, v2, v3}, Ljava/net/ServerSocket;->bind(Ljava/net/SocketAddress;I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 40
    .line 41
    .line 42
    :try_start_2
    iput-object v0, p0, Lcom/lituty/megacraftpe/q0;->c:Ljava/net/ServerSocket;

    .line 43
    .line 44
    new-instance v2, Ljava/lang/Thread;

    .line 45
    .line 46
    new-instance v3, Lcom/lituty/megacraftpe/p0;

    .line 47
    .line 48
    invoke-direct {v3, p0, v0}, Lcom/lituty/megacraftpe/p0;-><init>(Lcom/lituty/megacraftpe/q0;Ljava/net/ServerSocket;)V

    .line 49
    .line 50
    .line 51
    const-string v0, "MegaCraft mod reports"

    .line 52
    .line 53
    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    const/4 v0, 0x1

    .line 57
    invoke-virtual {v2, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 58
    .line 59
    .line 60
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 61
    .line 62
    .line 63
    goto :goto_0

    .line 64
    :catchall_0
    move-exception p1

    .line 65
    goto/16 :goto_3

    .line 66
    .line 67
    :catch_0
    move-exception p1

    .line 68
    invoke-virtual {v0}, Ljava/net/ServerSocket;->close()V

    .line 69
    .line 70
    .line 71
    throw p1

    .line 72
    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 73
    .line 74
    invoke-interface {v0}, Ljava/util/Map;->size()I

    .line 75
    .line 76
    .line 77
    move-result v0

    .line 78
    const/16 v2, 0x20

    .line 79
    .line 80
    if-ge v0, v2, :cond_3

    .line 81
    .line 82
    iget v0, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 83
    .line 84
    array-length v2, p1

    .line 85
    add-int/2addr v0, v2

    .line 86
    const/high16 v2, 0x100000

    .line 87
    .line 88
    if-le v0, v2, :cond_1

    .line 89
    .line 90
    goto :goto_2

    .line 91
    :cond_1
    const/16 v0, 0x10

    .line 92
    .line 93
    new-array v2, v0, [B

    .line 94
    .line 95
    iget-object v3, p0, Lcom/lituty/megacraftpe/q0;->b:Ljava/security/SecureRandom;

    .line 96
    .line 97
    invoke-virtual {v3, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 98
    .line 99
    .line 100
    new-instance v3, Ljava/lang/StringBuilder;

    .line 101
    .line 102
    const-string v4, "/megacraft/mod-error/"

    .line 103
    .line 104
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 105
    .line 106
    .line 107
    const-string v4, "0123456789abcdef"

    .line 108
    .line 109
    invoke-virtual {v4}, Ljava/lang/String;->toCharArray()[C

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    :goto_1
    if-ge v1, v0, :cond_2

    .line 114
    .line 115
    aget-byte v5, v2, v1

    .line 116
    .line 117
    and-int/lit16 v6, v5, 0xff

    .line 118
    .line 119
    ushr-int/lit8 v6, v6, 0x4

    .line 120
    .line 121
    aget-char v6, v4, v6

    .line 122
    .line 123
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 124
    .line 125
    .line 126
    and-int/lit8 v5, v5, 0xf

    .line 127
    .line 128
    aget-char v5, v4, v5

    .line 129
    .line 130
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 131
    .line 132
    .line 133
    add-int/lit8 v1, v1, 0x1

    .line 134
    .line 135
    goto :goto_1

    .line 136
    :cond_2
    const-string v0, ".txt"

    .line 137
    .line 138
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 139
    .line 140
    .line 141
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 142
    .line 143
    .line 144
    move-result-object v0

    .line 145
    array-length v1, p1

    .line 146
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 147
    .line 148
    .line 149
    move-result-object p1

    .line 150
    iget-object v1, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 151
    .line 152
    invoke-interface {v1, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 153
    .line 154
    .line 155
    iget v1, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 156
    .line 157
    array-length p1, p1

    .line 158
    add-int/2addr v1, p1

    .line 159
    iput v1, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 160
    .line 161
    new-instance p1, Ljava/lang/StringBuilder;

    .line 162
    .line 163
    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 164
    .line 165
    .line 166
    const-string v1, "http://127.0.0.1:"

    .line 167
    .line 168
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    .line 170
    .line 171
    iget-object v1, p0, Lcom/lituty/megacraftpe/q0;->c:Ljava/net/ServerSocket;

    .line 172
    .line 173
    invoke-virtual {v1}, Ljava/net/ServerSocket;->getLocalPort()I

    .line 174
    .line 175
    .line 176
    move-result v1

    .line 177
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 178
    .line 179
    .line 180
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 181
    .line 182
    .line 183
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 184
    .line 185
    .line 186
    move-result-object p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 187
    monitor-exit p0

    .line 188
    return-object p1

    .line 189
    :cond_3
    :goto_2
    :try_start_3
    iget-object v0, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 190
    .line 191
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    .line 192
    .line 193
    .line 194
    move-result-object v0

    .line 195
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    .line 196
    .line 197
    .line 198
    move-result-object v0

    .line 199
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 200
    .line 201
    .line 202
    move-result-object v0

    .line 203
    check-cast v0, Ljava/lang/String;

    .line 204
    .line 205
    iget v2, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 206
    .line 207
    iget-object v3, p0, Lcom/lituty/megacraftpe/q0;->a:Ljava/util/Map;

    .line 208
    .line 209
    invoke-interface {v3, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 210
    .line 211
    .line 212
    move-result-object v0

    .line 213
    check-cast v0, [B

    .line 214
    .line 215
    array-length v0, v0

    .line 216
    sub-int/2addr v2, v0

    .line 217
    iput v2, p0, Lcom/lituty/megacraftpe/q0;->d:I

    .line 218
    .line 219
    goto/16 :goto_0

    .line 220
    .line 221
    :cond_4
    new-instance p1, Ljava/io/IOException;

    .line 222
    .line 223
    const-string v0, "invalid report size"

    .line 224
    .line 225
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 226
    .line 227
    .line 228
    throw p1

    .line 229
    :cond_5
    new-instance p1, Ljava/io/IOException;

    .line 230
    .line 231
    const-string v0, "report viewer closed"

    .line 232
    .line 233
    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 234
    .line 235
    .line 236
    throw p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 237
    :goto_3
    monitor-exit p0

    .line 238
    goto :goto_5

    .line 239
    :goto_4
    throw p1

    .line 240
    :goto_5
    goto :goto_4
.end method
