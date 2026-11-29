.class final Lcom/lituty/megacraftpe/b0;
.super Ljava/lang/Object;
.source "Source"


# static fields
.field private static final c:Ljava/lang/ThreadLocal;


# instance fields
.field private final a:Lcom/lituty/megacraftpe/G0;

.field private final b:Lcom/lituty/megacraftpe/G0;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Ljava/lang/ThreadLocal;

    .line 2
    .line 3
    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/lituty/megacraftpe/b0;->c:Ljava/lang/ThreadLocal;

    .line 7
    .line 8
    return-void
.end method

.method constructor <init>([BZ)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    const/16 v1, 0x10

    .line 6
    .line 7
    if-ne v0, v1, :cond_0

    .line 8
    .line 9
    new-instance v0, Lcom/lituty/megacraftpe/G0;

    .line 10
    .line 11
    const/4 v1, 0x1

    .line 12
    invoke-direct {v0, p1, v1, p2}, Lcom/lituty/megacraftpe/G0;-><init>([BZZ)V

    .line 13
    .line 14
    .line 15
    iput-object v0, p0, Lcom/lituty/megacraftpe/b0;->a:Lcom/lituty/megacraftpe/G0;

    .line 16
    .line 17
    new-instance v0, Lcom/lituty/megacraftpe/G0;

    .line 18
    .line 19
    const/4 v1, 0x0

    .line 20
    invoke-direct {v0, p1, v1, p2}, Lcom/lituty/megacraftpe/G0;-><init>([BZZ)V

    .line 21
    .line 22
    .line 23
    iput-object v0, p0, Lcom/lituty/megacraftpe/b0;->b:Lcom/lituty/megacraftpe/G0;

    .line 24
    .line 25
    return-void

    .line 26
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 27
    .line 28
    const-string p2, "legacy AES key"

    .line 29
    .line 30
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 31
    .line 32
    .line 33
    throw p1
.end method

.method static a(I[B)[B
    .locals 6

    .line 1
    if-eqz p1, :cond_7

    .line 2
    .line 3
    array-length v0, p1

    .line 4
    const/high16 v1, 0x200000

    .line 5
    .line 6
    if-gt v0, v1, :cond_7

    .line 7
    .line 8
    const/4 v0, 0x0

    .line 9
    if-nez p0, :cond_1

    .line 10
    .line 11
    sget-object p0, Lcom/lituty/megacraftpe/b0;->c:Ljava/lang/ThreadLocal;

    .line 12
    .line 13
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 14
    .line 15
    .line 16
    move-result-object p1

    .line 17
    check-cast p1, Lcom/lituty/megacraftpe/b0;

    .line 18
    .line 19
    if-eqz p1, :cond_0

    .line 20
    .line 21
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/b0;->b()V

    .line 22
    .line 23
    .line 24
    :cond_0
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 25
    .line 26
    .line 27
    new-array p0, v0, [B

    .line 28
    .line 29
    return-object p0

    .line 30
    :cond_1
    const/4 v1, 0x1

    .line 31
    if-ne p0, v1, :cond_5

    .line 32
    .line 33
    sget-object p0, Lcom/lituty/megacraftpe/b0;->c:Ljava/lang/ThreadLocal;

    .line 34
    .line 35
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 36
    .line 37
    .line 38
    move-result-object v2

    .line 39
    check-cast v2, Lcom/lituty/megacraftpe/b0;

    .line 40
    .line 41
    if-eqz v2, :cond_2

    .line 42
    .line 43
    invoke-virtual {v2}, Lcom/lituty/megacraftpe/b0;->b()V

    .line 44
    .line 45
    .line 46
    :cond_2
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 47
    .line 48
    .line 49
    new-instance v2, Ljava/io/DataInputStream;

    .line 50
    .line 51
    new-instance v3, Ljava/io/ByteArrayInputStream;

    .line 52
    .line 53
    invoke-direct {v3, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 54
    .line 55
    .line 56
    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 57
    .line 58
    .line 59
    const/16 p1, 0x400

    .line 60
    .line 61
    invoke-static {v2, p1}, Lcom/lituty/megacraftpe/b0;->c(Ljava/io/DataInputStream;I)[B

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    const/16 v3, 0x100

    .line 66
    .line 67
    invoke-static {v2, v3}, Lcom/lituty/megacraftpe/b0;->c(Ljava/io/DataInputStream;I)[B

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    .line 72
    .line 73
    .line 74
    move-result v2

    .line 75
    if-nez v2, :cond_4

    .line 76
    .line 77
    const-string v2, "RSA"

    .line 78
    .line 79
    invoke-static {v2}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 80
    .line 81
    .line 82
    move-result-object v2

    .line 83
    new-instance v4, Ljava/security/spec/X509EncodedKeySpec;

    .line 84
    .line 85
    invoke-direct {v4, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 86
    .line 87
    .line 88
    invoke-virtual {v2, v4}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 89
    .line 90
    .line 91
    move-result-object p1

    .line 92
    check-cast p1, Ljava/security/interfaces/RSAPublicKey;

    .line 93
    .line 94
    invoke-interface {p1}, Ljava/security/interfaces/RSAKey;->getModulus()Ljava/math/BigInteger;

    .line 95
    .line 96
    .line 97
    move-result-object v2

    .line 98
    invoke-virtual {v2}, Ljava/math/BigInteger;->bitLength()I

    .line 99
    .line 100
    .line 101
    move-result v2

    .line 102
    const/16 v4, 0x200

    .line 103
    .line 104
    if-lt v2, v4, :cond_3

    .line 105
    .line 106
    const/16 v4, 0x1000

    .line 107
    .line 108
    if-gt v2, v4, :cond_3

    .line 109
    .line 110
    const/16 v2, 0x10

    .line 111
    .line 112
    new-array v2, v2, [B

    .line 113
    .line 114
    new-instance v4, Ljava/security/SecureRandom;

    .line 115
    .line 116
    invoke-direct {v4}, Ljava/security/SecureRandom;-><init>()V

    .line 117
    .line 118
    .line 119
    invoke-virtual {v4, v2}, Ljava/security/SecureRandom;->nextBytes([B)V

    .line 120
    .line 121
    .line 122
    :try_start_0
    const-string v4, "RSA/ECB/PKCS1Padding"

    .line 123
    .line 124
    invoke-static {v4}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 125
    .line 126
    .line 127
    move-result-object v4

    .line 128
    invoke-virtual {v4, v1, p1}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 129
    .line 130
    .line 131
    invoke-virtual {v4, v2}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 132
    .line 133
    .line 134
    move-result-object p1

    .line 135
    invoke-virtual {v4, v3}, Ljavax/crypto/Cipher;->doFinal([B)[B

    .line 136
    .line 137
    .line 138
    move-result-object v1

    .line 139
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    .line 140
    .line 141
    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 142
    .line 143
    .line 144
    new-instance v4, Ljava/io/DataOutputStream;

    .line 145
    .line 146
    invoke-direct {v4, v3}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 147
    .line 148
    .line 149
    array-length v5, p1

    .line 150
    invoke-virtual {v4, v5}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 151
    .line 152
    .line 153
    invoke-virtual {v4, p1}, Ljava/io/OutputStream;->write([B)V

    .line 154
    .line 155
    .line 156
    array-length p1, v1

    .line 157
    invoke-virtual {v4, p1}, Ljava/io/DataOutputStream;->writeShort(I)V

    .line 158
    .line 159
    .line 160
    invoke-virtual {v4, v1}, Ljava/io/OutputStream;->write([B)V

    .line 161
    .line 162
    .line 163
    new-instance p1, Lcom/lituty/megacraftpe/b0;

    .line 164
    .line 165
    invoke-direct {p1, v2, v0}, Lcom/lituty/megacraftpe/b0;-><init>([BZ)V

    .line 166
    .line 167
    .line 168
    invoke-virtual {p0, p1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 169
    .line 170
    .line 171
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    .line 172
    .line 173
    .line 174
    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 175
    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 176
    .line 177
    .line 178
    return-object p0

    .line 179
    :catchall_0
    move-exception p0

    .line 180
    invoke-static {v2, v0}, Ljava/util/Arrays;->fill([BB)V

    .line 181
    .line 182
    .line 183
    throw p0

    .line 184
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 185
    .line 186
    const-string p1, "legacy RSA size"

    .line 187
    .line 188
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 189
    .line 190
    .line 191
    throw p0

    .line 192
    :cond_4
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 193
    .line 194
    const-string p1, "legacy crypto tail"

    .line 195
    .line 196
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 197
    .line 198
    .line 199
    throw p0

    .line 200
    :cond_5
    sget-object v0, Lcom/lituty/megacraftpe/b0;->c:Ljava/lang/ThreadLocal;

    .line 201
    .line 202
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 203
    .line 204
    .line 205
    move-result-object v0

    .line 206
    check-cast v0, Lcom/lituty/megacraftpe/b0;

    .line 207
    .line 208
    if-eqz v0, :cond_6

    .line 209
    .line 210
    invoke-virtual {v0, p0, p1}, Lcom/lituty/megacraftpe/b0;->d(I[B)[B

    .line 211
    .line 212
    .line 213
    move-result-object p0

    .line 214
    return-object p0

    .line 215
    :cond_6
    new-instance p0, Ljava/lang/IllegalStateException;

    .line 216
    .line 217
    const-string p1, "legacy cipher not initialized"

    .line 218
    .line 219
    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    .line 220
    .line 221
    .line 222
    throw p0

    .line 223
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 224
    .line 225
    const-string p1, "legacy crypto size"

    .line 226
    .line 227
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 228
    .line 229
    .line 230
    throw p0
.end method

.method private static c(Ljava/io/DataInputStream;I)[B
    .locals 2

    .line 1
    invoke-virtual {p0}, Ljava/io/DataInputStream;->readUnsignedShort()I

    .line 2
    .line 3
    .line 4
    move-result v0

    .line 5
    const/4 v1, 0x1

    .line 6
    if-lt v0, v1, :cond_0

    .line 7
    .line 8
    if-gt v0, p1, :cond_0

    .line 9
    .line 10
    invoke-virtual {p0}, Ljava/io/InputStream;->available()I

    .line 11
    .line 12
    .line 13
    move-result p1

    .line 14
    if-gt v0, p1, :cond_0

    .line 15
    .line 16
    new-array p1, v0, [B

    .line 17
    .line 18
    invoke-virtual {p0, p1}, Ljava/io/DataInputStream;->readFully([B)V

    .line 19
    .line 20
    .line 21
    return-object p1

    .line 22
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    .line 23
    .line 24
    const-string p1, "legacy crypto field"

    .line 25
    .line 26
    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 27
    .line 28
    .line 29
    throw p0
.end method


# virtual methods
.method b()V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/b0;->a:Lcom/lituty/megacraftpe/G0;

    .line 2
    .line 3
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/G0;->a()V

    .line 4
    .line 5
    .line 6
    iget-object v0, p0, Lcom/lituty/megacraftpe/b0;->b:Lcom/lituty/megacraftpe/G0;

    .line 7
    .line 8
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/G0;->a()V

    .line 9
    .line 10
    .line 11
    return-void
.end method

.method d(I[B)[B
    .locals 2

    .line 1
    const/4 v0, 0x2

    .line 2
    if-eq p1, v0, :cond_1

    .line 3
    .line 4
    const/4 v1, 0x3

    .line 5
    if-ne p1, v1, :cond_0

    .line 6
    .line 7
    goto :goto_0

    .line 8
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    .line 9
    .line 10
    const-string p2, "legacy crypto operation"

    .line 11
    .line 12
    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    .line 13
    .line 14
    .line 15
    throw p1

    .line 16
    :cond_1
    :goto_0
    array-length v1, p2

    .line 17
    if-nez v1, :cond_2

    .line 18
    .line 19
    const/4 p1, 0x0

    .line 20
    new-array p1, p1, [B

    .line 21
    .line 22
    return-object p1

    .line 23
    :cond_2
    if-ne p1, v0, :cond_3

    .line 24
    .line 25
    iget-object p1, p0, Lcom/lituty/megacraftpe/b0;->a:Lcom/lituty/megacraftpe/G0;

    .line 26
    .line 27
    goto :goto_1

    .line 28
    :cond_3
    iget-object p1, p0, Lcom/lituty/megacraftpe/b0;->b:Lcom/lituty/megacraftpe/G0;

    .line 29
    .line 30
    :goto_1
    invoke-virtual {p1, p2}, Lcom/lituty/megacraftpe/G0;->b([B)[B

    .line 31
    .line 32
    .line 33
    move-result-object p1

    .line 34
    return-object p1
.end method
