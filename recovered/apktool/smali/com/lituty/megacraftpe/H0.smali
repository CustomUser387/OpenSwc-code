.class public final Lcom/lituty/megacraftpe/H0;
.super Ljava/lang/Object;
.source "Source"


# static fields
.field private static final h:Ljava/lang/ThreadLocal;


# instance fields
.field private final a:[B

.field private final b:Lcom/lituty/megacraftpe/G0;

.field private final c:Lcom/lituty/megacraftpe/G0;

.field private final d:Ljava/security/MessageDigest;

.field private e:J

.field private f:J

.field private g:Z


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
    sput-object v0, Lcom/lituty/megacraftpe/H0;->h:Ljava/lang/ThreadLocal;

    .line 7
    .line 8
    return-void
.end method

.method constructor <init>([BZ)V
    .locals 6

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    array-length v0, p1

    .line 5
    const/16 v1, 0x800

    .line 6
    .line 7
    if-gt v0, v1, :cond_4

    .line 8
    .line 9
    new-instance v0, Ljava/io/ByteArrayInputStream;

    .line 10
    .line 11
    invoke-direct {v0, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 12
    .line 13
    .line 14
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 15
    .line 16
    .line 17
    move-result p1

    .line 18
    const/4 v1, 0x3

    .line 19
    if-ne p1, v1, :cond_3

    .line 20
    .line 21
    const/16 p1, 0x400

    .line 22
    .line 23
    invoke-static {v0, p1}, Lcom/lituty/megacraftpe/H0;->g(Ljava/io/ByteArrayInputStream;I)[B

    .line 24
    .line 25
    .line 26
    move-result-object p1

    .line 27
    invoke-static {p1}, Lcom/lituty/megacraftpe/H0;->a([B)[B

    .line 28
    .line 29
    .line 30
    move-result-object p1

    .line 31
    const/16 v1, 0x40

    .line 32
    .line 33
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/H0;->g(Ljava/io/ByteArrayInputStream;I)[B

    .line 34
    .line 35
    .line 36
    move-result-object v1

    .line 37
    invoke-virtual {v0}, Ljava/io/ByteArrayInputStream;->available()I

    .line 38
    .line 39
    .line 40
    move-result v0

    .line 41
    if-nez v0, :cond_2

    .line 42
    .line 43
    array-length v0, v1

    .line 44
    if-eqz v0, :cond_2

    .line 45
    .line 46
    invoke-static {}, Lcom/lituty/megacraftpe/F0;->i()Ljava/security/KeyPair;

    .line 47
    .line 48
    .line 49
    move-result-object v0

    .line 50
    const-string v2, "EC"

    .line 51
    .line 52
    invoke-static {v2}, Ljava/security/KeyFactory;->getInstance(Ljava/lang/String;)Ljava/security/KeyFactory;

    .line 53
    .line 54
    .line 55
    move-result-object v2

    .line 56
    new-instance v3, Ljava/security/spec/X509EncodedKeySpec;

    .line 57
    .line 58
    invoke-direct {v3, p1}, Ljava/security/spec/X509EncodedKeySpec;-><init>([B)V

    .line 59
    .line 60
    .line 61
    invoke-virtual {v2, v3}, Ljava/security/KeyFactory;->generatePublic(Ljava/security/spec/KeySpec;)Ljava/security/PublicKey;

    .line 62
    .line 63
    .line 64
    move-result-object p1

    .line 65
    check-cast p1, Ljava/security/interfaces/ECPublicKey;

    .line 66
    .line 67
    invoke-virtual {v0}, Ljava/security/KeyPair;->getPublic()Ljava/security/PublicKey;

    .line 68
    .line 69
    .line 70
    move-result-object v2

    .line 71
    check-cast v2, Ljava/security/interfaces/ECPublicKey;

    .line 72
    .line 73
    invoke-interface {v2}, Ljava/security/interfaces/ECKey;->getParams()Ljava/security/spec/ECParameterSpec;

    .line 74
    .line 75
    .line 76
    move-result-object v2

    .line 77
    invoke-interface {p1}, Ljava/security/interfaces/ECKey;->getParams()Ljava/security/spec/ECParameterSpec;

    .line 78
    .line 79
    .line 80
    move-result-object v3

    .line 81
    invoke-virtual {v2}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    .line 82
    .line 83
    .line 84
    move-result-object v4

    .line 85
    invoke-virtual {v3}, Ljava/security/spec/ECParameterSpec;->getCurve()Ljava/security/spec/EllipticCurve;

    .line 86
    .line 87
    .line 88
    move-result-object v5

    .line 89
    invoke-virtual {v4, v5}, Ljava/security/spec/EllipticCurve;->equals(Ljava/lang/Object;)Z

    .line 90
    .line 91
    .line 92
    move-result v4

    .line 93
    if-eqz v4, :cond_1

    .line 94
    .line 95
    invoke-virtual {v2}, Ljava/security/spec/ECParameterSpec;->getGenerator()Ljava/security/spec/ECPoint;

    .line 96
    .line 97
    .line 98
    move-result-object v4

    .line 99
    invoke-virtual {v3}, Ljava/security/spec/ECParameterSpec;->getGenerator()Ljava/security/spec/ECPoint;

    .line 100
    .line 101
    .line 102
    move-result-object v5

    .line 103
    invoke-virtual {v4, v5}, Ljava/security/spec/ECPoint;->equals(Ljava/lang/Object;)Z

    .line 104
    .line 105
    .line 106
    move-result v4

    .line 107
    if-eqz v4, :cond_1

    .line 108
    .line 109
    invoke-virtual {v2}, Ljava/security/spec/ECParameterSpec;->getOrder()Ljava/math/BigInteger;

    .line 110
    .line 111
    .line 112
    move-result-object v4

    .line 113
    invoke-virtual {v3}, Ljava/security/spec/ECParameterSpec;->getOrder()Ljava/math/BigInteger;

    .line 114
    .line 115
    .line 116
    move-result-object v5

    .line 117
    invoke-virtual {v4, v5}, Ljava/math/BigInteger;->equals(Ljava/lang/Object;)Z

    .line 118
    .line 119
    .line 120
    move-result v4

    .line 121
    if-eqz v4, :cond_1

    .line 122
    .line 123
    invoke-virtual {v2}, Ljava/security/spec/ECParameterSpec;->getCofactor()I

    .line 124
    .line 125
    .line 126
    move-result v2

    .line 127
    invoke-virtual {v3}, Ljava/security/spec/ECParameterSpec;->getCofactor()I

    .line 128
    .line 129
    .line 130
    move-result v3

    .line 131
    if-ne v2, v3, :cond_1

    .line 132
    .line 133
    const-string v2, "ECDH"

    .line 134
    .line 135
    invoke-static {v2}, Ljavax/crypto/KeyAgreement;->getInstance(Ljava/lang/String;)Ljavax/crypto/KeyAgreement;

    .line 136
    .line 137
    .line 138
    move-result-object v2

    .line 139
    invoke-virtual {v0}, Ljava/security/KeyPair;->getPrivate()Ljava/security/PrivateKey;

    .line 140
    .line 141
    .line 142
    move-result-object v0

    .line 143
    invoke-virtual {v2, v0}, Ljavax/crypto/KeyAgreement;->init(Ljava/security/Key;)V

    .line 144
    .line 145
    .line 146
    const/4 v0, 0x1

    .line 147
    invoke-virtual {v2, p1, v0}, Ljavax/crypto/KeyAgreement;->doPhase(Ljava/security/Key;Z)Ljava/security/Key;

    .line 148
    .line 149
    .line 150
    invoke-virtual {v2}, Ljavax/crypto/KeyAgreement;->generateSecret()[B

    .line 151
    .line 152
    .line 153
    move-result-object p1

    .line 154
    array-length v2, p1

    .line 155
    if-lt v2, v0, :cond_0

    .line 156
    .line 157
    array-length v2, p1

    .line 158
    const/16 v3, 0x30

    .line 159
    .line 160
    if-gt v2, v3, :cond_0

    .line 161
    .line 162
    new-array v2, v3, [B

    .line 163
    .line 164
    array-length v4, p1

    .line 165
    sub-int/2addr v3, v4

    .line 166
    array-length v4, p1

    .line 167
    const/4 v5, 0x0

    .line 168
    invoke-static {p1, v5, v2, v3, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 169
    .line 170
    .line 171
    const-string v3, "SHA-256"

    .line 172
    .line 173
    invoke-static {v3}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    .line 174
    .line 175
    .line 176
    move-result-object v3

    .line 177
    iput-object v3, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 178
    .line 179
    invoke-virtual {v3, v1}, Ljava/security/MessageDigest;->update([B)V

    .line 180
    .line 181
    .line 182
    invoke-virtual {v3, v2}, Ljava/security/MessageDigest;->digest([B)[B

    .line 183
    .line 184
    .line 185
    move-result-object v1

    .line 186
    iput-object v1, p0, Lcom/lituty/megacraftpe/H0;->a:[B

    .line 187
    .line 188
    invoke-static {p1, v5}, Ljava/util/Arrays;->fill([BB)V

    .line 189
    .line 190
    .line 191
    invoke-static {v2, v5}, Ljava/util/Arrays;->fill([BB)V

    .line 192
    .line 193
    .line 194
    new-instance p1, Lcom/lituty/megacraftpe/G0;

    .line 195
    .line 196
    invoke-direct {p1, v1, v0, p2}, Lcom/lituty/megacraftpe/G0;-><init>([BZZ)V

    .line 197
    .line 198
    .line 199
    iput-object p1, p0, Lcom/lituty/megacraftpe/H0;->b:Lcom/lituty/megacraftpe/G0;

    .line 200
    .line 201
    new-instance p1, Lcom/lituty/megacraftpe/G0;

    .line 202
    .line 203
    invoke-direct {p1, v1, v5, p2}, Lcom/lituty/megacraftpe/G0;-><init>([BZZ)V

    .line 204
    .line 205
    .line 206
    iput-object p1, p0, Lcom/lituty/megacraftpe/H0;->c:Lcom/lituty/megacraftpe/G0;

    .line 207
    .line 208
    return-void

    .line 209
    :cond_0
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 210
    .line 211
    const-string p2, "ECDH width"

    .line 212
    .line 213
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 214
    .line 215
    .line 216
    throw p1

    .line 217
    :cond_1
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 218
    .line 219
    const-string p2, "handshake curve"

    .line 220
    .line 221
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 222
    .line 223
    .line 224
    throw p1

    .line 225
    :cond_2
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 226
    .line 227
    const-string p2, "handshake salt"

    .line 228
    .line 229
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 230
    .line 231
    .line 232
    throw p1

    .line 233
    :cond_3
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 234
    .line 235
    const-string p2, "handshake ID"

    .line 236
    .line 237
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 238
    .line 239
    .line 240
    throw p1

    .line 241
    :cond_4
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 242
    .line 243
    const-string p2, "handshake size"

    .line 244
    .line 245
    invoke-direct {p1, p2}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 246
    .line 247
    .line 248
    throw p1
.end method

.method private static a([B)[B
    .locals 13

    .line 1
    array-length v0, p0

    .line 2
    and-int/lit8 v0, v0, 0x3

    .line 3
    .line 4
    const-string v1, "public key base64"

    .line 5
    .line 6
    if-nez v0, :cond_d

    .line 7
    .line 8
    array-length v0, p0

    .line 9
    div-int/lit8 v0, v0, 0x4

    .line 10
    .line 11
    mul-int/lit8 v0, v0, 0x3

    .line 12
    .line 13
    new-array v0, v0, [B

    .line 14
    .line 15
    const/4 v2, 0x0

    .line 16
    const/4 v3, 0x0

    .line 17
    :goto_0
    array-length v4, p0

    .line 18
    if-ge v2, v4, :cond_c

    .line 19
    .line 20
    aget-byte v4, p0, v2

    .line 21
    .line 22
    and-int/lit16 v4, v4, 0xff

    .line 23
    .line 24
    const-string v5, "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"

    .line 25
    .line 26
    invoke-virtual {v5, v4}, Ljava/lang/String;->indexOf(I)I

    .line 27
    .line 28
    .line 29
    move-result v4

    .line 30
    add-int/lit8 v6, v2, 0x1

    .line 31
    .line 32
    aget-byte v6, p0, v6

    .line 33
    .line 34
    and-int/lit16 v6, v6, 0xff

    .line 35
    .line 36
    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(I)I

    .line 37
    .line 38
    .line 39
    move-result v6

    .line 40
    add-int/lit8 v7, v2, 0x2

    .line 41
    .line 42
    aget-byte v8, p0, v7

    .line 43
    .line 44
    const/4 v9, -0x1

    .line 45
    const/16 v10, 0x3d

    .line 46
    .line 47
    if-ne v8, v10, :cond_0

    .line 48
    .line 49
    const/4 v8, -0x1

    .line 50
    goto :goto_1

    .line 51
    :cond_0
    and-int/lit16 v8, v8, 0xff

    .line 52
    .line 53
    invoke-virtual {v5, v8}, Ljava/lang/String;->indexOf(I)I

    .line 54
    .line 55
    .line 56
    move-result v8

    .line 57
    :goto_1
    add-int/lit8 v11, v2, 0x3

    .line 58
    .line 59
    aget-byte v12, p0, v11

    .line 60
    .line 61
    if-ne v12, v10, :cond_1

    .line 62
    .line 63
    goto :goto_2

    .line 64
    :cond_1
    and-int/lit16 v9, v12, 0xff

    .line 65
    .line 66
    invoke-virtual {v5, v9}, Ljava/lang/String;->indexOf(I)I

    .line 67
    .line 68
    .line 69
    move-result v9

    .line 70
    :goto_2
    if-ltz v4, :cond_b

    .line 71
    .line 72
    if-ltz v6, :cond_b

    .line 73
    .line 74
    if-gez v8, :cond_2

    .line 75
    .line 76
    aget-byte v5, p0, v7

    .line 77
    .line 78
    if-ne v5, v10, :cond_b

    .line 79
    .line 80
    :cond_2
    if-gez v9, :cond_3

    .line 81
    .line 82
    aget-byte v5, p0, v11

    .line 83
    .line 84
    if-ne v5, v10, :cond_b

    .line 85
    .line 86
    :cond_3
    if-gez v8, :cond_4

    .line 87
    .line 88
    if-gez v9, :cond_b

    .line 89
    .line 90
    :cond_4
    if-ltz v8, :cond_5

    .line 91
    .line 92
    if-gez v9, :cond_6

    .line 93
    .line 94
    :cond_5
    add-int/lit8 v5, v2, 0x4

    .line 95
    .line 96
    array-length v7, p0

    .line 97
    if-ne v5, v7, :cond_b

    .line 98
    .line 99
    :cond_6
    if-gez v8, :cond_7

    .line 100
    .line 101
    and-int/lit8 v5, v6, 0xf

    .line 102
    .line 103
    if-nez v5, :cond_b

    .line 104
    .line 105
    :cond_7
    if-ltz v8, :cond_8

    .line 106
    .line 107
    if-gez v9, :cond_8

    .line 108
    .line 109
    and-int/lit8 v5, v8, 0x3

    .line 110
    .line 111
    if-nez v5, :cond_b

    .line 112
    .line 113
    :cond_8
    add-int/lit8 v5, v3, 0x1

    .line 114
    .line 115
    shl-int/lit8 v4, v4, 0x2

    .line 116
    .line 117
    shr-int/lit8 v7, v6, 0x4

    .line 118
    .line 119
    or-int/2addr v4, v7

    .line 120
    int-to-byte v4, v4

    .line 121
    aput-byte v4, v0, v3

    .line 122
    .line 123
    if-ltz v8, :cond_9

    .line 124
    .line 125
    add-int/lit8 v3, v3, 0x2

    .line 126
    .line 127
    shl-int/lit8 v4, v6, 0x4

    .line 128
    .line 129
    shr-int/lit8 v6, v8, 0x2

    .line 130
    .line 131
    or-int/2addr v4, v6

    .line 132
    int-to-byte v4, v4

    .line 133
    aput-byte v4, v0, v5

    .line 134
    .line 135
    move v5, v3

    .line 136
    :cond_9
    if-ltz v9, :cond_a

    .line 137
    .line 138
    add-int/lit8 v3, v5, 0x1

    .line 139
    .line 140
    shl-int/lit8 v4, v8, 0x6

    .line 141
    .line 142
    or-int/2addr v4, v9

    .line 143
    int-to-byte v4, v4

    .line 144
    aput-byte v4, v0, v5

    .line 145
    .line 146
    goto :goto_3

    .line 147
    :cond_a
    move v3, v5

    .line 148
    :goto_3
    add-int/lit8 v2, v2, 0x4

    .line 149
    .line 150
    goto/16 :goto_0

    .line 151
    .line 152
    :cond_b
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 153
    .line 154
    invoke-direct {p0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    throw p0

    .line 158
    :cond_c
    invoke-static {v0, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 159
    .line 160
    .line 161
    move-result-object p0

    .line 162
    return-object p0

    .line 163
    :cond_d
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 164
    .line 165
    invoke-direct {p0, v1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 166
    .line 167
    .line 168
    goto :goto_5

    .line 169
    :goto_4
    throw p0

    .line 170
    :goto_5
    goto :goto_4
.end method

.method public static b(I[B)[B
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_1

    .line 3
    .line 4
    sget-object p0, Lcom/lituty/megacraftpe/H0;->h:Ljava/lang/ThreadLocal;

    .line 5
    .line 6
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 7
    .line 8
    .line 9
    move-result-object p1

    .line 10
    check-cast p1, Lcom/lituty/megacraftpe/H0;

    .line 11
    .line 12
    if-eqz p1, :cond_0

    .line 13
    .line 14
    invoke-virtual {p1}, Lcom/lituty/megacraftpe/H0;->d()V

    .line 15
    .line 16
    .line 17
    :cond_0
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->remove()V

    .line 18
    .line 19
    .line 20
    new-array p0, v0, [B

    .line 21
    .line 22
    return-object p0

    .line 23
    :cond_1
    if-eqz p1, :cond_7

    .line 24
    .line 25
    array-length v1, p1

    .line 26
    const v2, 0x200400

    .line 27
    .line 28
    .line 29
    if-gt v1, v2, :cond_7

    .line 30
    .line 31
    const/4 v1, 0x1

    .line 32
    if-ne p0, v1, :cond_3

    .line 33
    .line 34
    sget-object p0, Lcom/lituty/megacraftpe/H0;->h:Ljava/lang/ThreadLocal;

    .line 35
    .line 36
    invoke-virtual {p0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 37
    .line 38
    .line 39
    move-result-object v1

    .line 40
    if-nez v1, :cond_2

    .line 41
    .line 42
    new-instance v1, Lcom/lituty/megacraftpe/H0;

    .line 43
    .line 44
    invoke-direct {v1, p1, v0}, Lcom/lituty/megacraftpe/H0;-><init>([BZ)V

    .line 45
    .line 46
    .line 47
    invoke-virtual {p0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 48
    .line 49
    .line 50
    new-array p0, v0, [B

    .line 51
    .line 52
    return-object p0

    .line 53
    :cond_2
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 54
    .line 55
    const-string p1, "duplicate handshake"

    .line 56
    .line 57
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 58
    .line 59
    .line 60
    throw p0

    .line 61
    :cond_3
    sget-object v0, Lcom/lituty/megacraftpe/H0;->h:Ljava/lang/ThreadLocal;

    .line 62
    .line 63
    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    check-cast v0, Lcom/lituty/megacraftpe/H0;

    .line 68
    .line 69
    if-eqz v0, :cond_6

    .line 70
    .line 71
    iget-boolean v1, v0, Lcom/lituty/megacraftpe/H0;->g:Z

    .line 72
    .line 73
    if-nez v1, :cond_6

    .line 74
    .line 75
    const/4 v1, 0x2

    .line 76
    if-ne p0, v1, :cond_4

    .line 77
    .line 78
    :try_start_0
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/H0;->f([B)[B

    .line 79
    .line 80
    .line 81
    move-result-object p0

    .line 82
    return-object p0

    .line 83
    :catch_0
    move-exception p0

    .line 84
    goto :goto_0

    .line 85
    :cond_4
    const/4 v1, 0x3

    .line 86
    if-ne p0, v1, :cond_5

    .line 87
    .line 88
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/H0;->e([B)[B

    .line 89
    .line 90
    .line 91
    move-result-object p0

    .line 92
    return-object p0

    .line 93
    :cond_5
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 94
    .line 95
    const-string p1, "cipher operation"

    .line 96
    .line 97
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 98
    .line 99
    .line 100
    throw p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 101
    :goto_0
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/H0;->d()V

    .line 102
    .line 103
    .line 104
    throw p0

    .line 105
    :cond_6
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 106
    .line 107
    const-string p1, "cipher unavailable"

    .line 108
    .line 109
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 110
    .line 111
    .line 112
    throw p0

    .line 113
    :cond_7
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 114
    .line 115
    const-string p1, "cipher input"

    .line 116
    .line 117
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 118
    .line 119
    .line 120
    throw p0
.end method

.method private c(J[BI)[B
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 2
    .line 3
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 4
    .line 5
    .line 6
    const/4 v0, 0x0

    .line 7
    const/4 v1, 0x0

    .line 8
    :goto_0
    const/16 v2, 0x8

    .line 9
    .line 10
    if-ge v1, v2, :cond_0

    .line 11
    .line 12
    iget-object v2, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 13
    .line 14
    mul-int/lit8 v3, v1, 0x8

    .line 15
    .line 16
    ushr-long v3, p1, v3

    .line 17
    .line 18
    long-to-int v4, v3

    .line 19
    int-to-byte v3, v4

    .line 20
    invoke-virtual {v2, v3}, Ljava/security/MessageDigest;->update(B)V

    .line 21
    .line 22
    .line 23
    add-int/lit8 v1, v1, 0x1

    .line 24
    .line 25
    goto :goto_0

    .line 26
    :cond_0
    iget-object p1, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 27
    .line 28
    invoke-virtual {p1, p3, v0, p4}, Ljava/security/MessageDigest;->update([BII)V

    .line 29
    .line 30
    .line 31
    iget-object p1, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 32
    .line 33
    iget-object p2, p0, Lcom/lituty/megacraftpe/H0;->a:[B

    .line 34
    .line 35
    invoke-virtual {p1, p2}, Ljava/security/MessageDigest;->update([B)V

    .line 36
    .line 37
    .line 38
    iget-object p1, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 39
    .line 40
    invoke-virtual {p1}, Ljava/security/MessageDigest;->digest()[B

    .line 41
    .line 42
    .line 43
    move-result-object p1

    .line 44
    return-object p1
.end method

.method private static g(Ljava/io/ByteArrayInputStream;I)[B
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    const/4 v1, 0x0

    .line 3
    :goto_0
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->read()I

    .line 4
    .line 5
    .line 6
    move-result v2

    .line 7
    if-ltz v2, :cond_3

    .line 8
    .line 9
    const/16 v3, 0x15

    .line 10
    .line 11
    if-gt v0, v3, :cond_3

    .line 12
    .line 13
    and-int/lit8 v3, v2, 0x7f

    .line 14
    .line 15
    shl-int/2addr v3, v0

    .line 16
    or-int/2addr v1, v3

    .line 17
    and-int/lit16 v2, v2, 0x80

    .line 18
    .line 19
    if-nez v2, :cond_2

    .line 20
    .line 21
    const/4 v0, 0x1

    .line 22
    if-lt v1, v0, :cond_1

    .line 23
    .line 24
    if-gt v1, p1, :cond_1

    .line 25
    .line 26
    invoke-virtual {p0}, Ljava/io/ByteArrayInputStream;->available()I

    .line 27
    .line 28
    .line 29
    move-result p1

    .line 30
    if-gt v1, p1, :cond_1

    .line 31
    .line 32
    new-array p1, v1, [B

    .line 33
    .line 34
    invoke-virtual {p0, p1}, Ljava/io/InputStream;->read([B)I

    .line 35
    .line 36
    .line 37
    move-result p0

    .line 38
    if-ne p0, v1, :cond_0

    .line 39
    .line 40
    return-object p1

    .line 41
    :cond_0
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 42
    .line 43
    const-string p1, "handshake truncated"

    .line 44
    .line 45
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 46
    .line 47
    .line 48
    throw p0

    .line 49
    :cond_1
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 50
    .line 51
    const-string p1, "handshake field"

    .line 52
    .line 53
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 54
    .line 55
    .line 56
    throw p0

    .line 57
    :cond_2
    add-int/lit8 v0, v0, 0x7

    .line 58
    .line 59
    goto :goto_0

    .line 60
    :cond_3
    new-instance p0, Ljava/security/GeneralSecurityException;

    .line 61
    .line 62
    const-string p1, "handshake length"

    .line 63
    .line 64
    invoke-direct {p0, p1}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 65
    .line 66
    .line 67
    goto :goto_2

    .line 68
    :goto_1
    throw p0

    .line 69
    :goto_2
    goto :goto_1
.end method


# virtual methods
.method d()V
    .locals 2

    .line 1
    const/4 v0, 0x1

    .line 2
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/H0;->g:Z

    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->a:[B

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->b:Lcom/lituty/megacraftpe/G0;

    .line 11
    .line 12
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/G0;->a()V

    .line 13
    .line 14
    .line 15
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->c:Lcom/lituty/megacraftpe/G0;

    .line 16
    .line 17
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/G0;->a()V

    .line 18
    .line 19
    .line 20
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->d:Ljava/security/MessageDigest;

    .line 21
    .line 22
    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    .line 23
    .line 24
    .line 25
    return-void
.end method

.method e([B)[B
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H0;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    array-length v0, p1

    .line 6
    const/16 v1, 0x9

    .line 7
    .line 8
    if-lt v0, v1, :cond_2

    .line 9
    .line 10
    array-length v0, p1

    .line 11
    const v1, 0x200400

    .line 12
    .line 13
    .line 14
    if-gt v0, v1, :cond_2

    .line 15
    .line 16
    iget-wide v0, p0, Lcom/lituty/megacraftpe/H0;->f:J

    .line 17
    .line 18
    const-wide v2, 0x7fffffffffffffffL

    .line 19
    .line 20
    .line 21
    .line 22
    .line 23
    cmp-long v4, v0, v2

    .line 24
    .line 25
    if-eqz v4, :cond_2

    .line 26
    .line 27
    iget-object v0, p0, Lcom/lituty/megacraftpe/H0;->c:Lcom/lituty/megacraftpe/G0;

    .line 28
    .line 29
    invoke-virtual {v0, p1}, Lcom/lituty/megacraftpe/G0;->b([B)[B

    .line 30
    .line 31
    .line 32
    move-result-object p1

    .line 33
    array-length v0, p1

    .line 34
    const/16 v1, 0x8

    .line 35
    .line 36
    sub-int/2addr v0, v1

    .line 37
    iget-wide v2, p0, Lcom/lituty/megacraftpe/H0;->f:J

    .line 38
    .line 39
    const-wide/16 v4, 0x1

    .line 40
    .line 41
    add-long/2addr v4, v2

    .line 42
    iput-wide v4, p0, Lcom/lituty/megacraftpe/H0;->f:J

    .line 43
    .line 44
    invoke-direct {p0, v2, v3, p1, v0}, Lcom/lituty/megacraftpe/H0;->c(J[BI)[B

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    const/4 v3, 0x0

    .line 49
    const/4 v4, 0x0

    .line 50
    const/4 v5, 0x0

    .line 51
    :goto_0
    if-ge v4, v1, :cond_0

    .line 52
    .line 53
    add-int v6, v0, v4

    .line 54
    .line 55
    aget-byte v6, p1, v6

    .line 56
    .line 57
    aget-byte v7, v2, v4

    .line 58
    .line 59
    xor-int/2addr v6, v7

    .line 60
    or-int/2addr v5, v6

    .line 61
    add-int/lit8 v4, v4, 0x1

    .line 62
    .line 63
    goto :goto_0

    .line 64
    :cond_0
    if-nez v5, :cond_1

    .line 65
    .line 66
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 67
    .line 68
    .line 69
    move-result-object p1

    .line 70
    return-object p1

    .line 71
    :cond_1
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/H0;->d()V

    .line 72
    .line 73
    .line 74
    invoke-static {p1, v3}, Ljava/util/Arrays;->fill([BB)V

    .line 75
    .line 76
    .line 77
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 78
    .line 79
    const-string v0, "packet checksum"

    .line 80
    .line 81
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 82
    .line 83
    .line 84
    throw p1

    .line 85
    :cond_2
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 86
    .line 87
    const-string v0, "decrypt size/state"

    .line 88
    .line 89
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 90
    .line 91
    .line 92
    goto :goto_2

    .line 93
    :goto_1
    throw p1

    .line 94
    :goto_2
    goto :goto_1
.end method

.method f([B)[B
    .locals 6

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/H0;->g:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    array-length v0, p1

    .line 6
    const/4 v1, 0x1

    .line 7
    if-lt v0, v1, :cond_0

    .line 8
    .line 9
    array-length v0, p1

    .line 10
    const v1, 0x2003f8

    .line 11
    .line 12
    .line 13
    if-gt v0, v1, :cond_0

    .line 14
    .line 15
    iget-wide v0, p0, Lcom/lituty/megacraftpe/H0;->e:J

    .line 16
    .line 17
    const-wide v2, 0x7fffffffffffffffL

    .line 18
    .line 19
    .line 20
    .line 21
    .line 22
    cmp-long v4, v0, v2

    .line 23
    .line 24
    if-eqz v4, :cond_0

    .line 25
    .line 26
    array-length v0, p1

    .line 27
    const/16 v1, 0x8

    .line 28
    .line 29
    add-int/2addr v0, v1

    .line 30
    invoke-static {p1, v0}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 31
    .line 32
    .line 33
    move-result-object v0

    .line 34
    iget-wide v2, p0, Lcom/lituty/megacraftpe/H0;->e:J

    .line 35
    .line 36
    const-wide/16 v4, 0x1

    .line 37
    .line 38
    add-long/2addr v4, v2

    .line 39
    iput-wide v4, p0, Lcom/lituty/megacraftpe/H0;->e:J

    .line 40
    .line 41
    array-length v4, p1

    .line 42
    invoke-direct {p0, v2, v3, p1, v4}, Lcom/lituty/megacraftpe/H0;->c(J[BI)[B

    .line 43
    .line 44
    .line 45
    move-result-object v2

    .line 46
    const/4 v3, 0x0

    .line 47
    array-length p1, p1

    .line 48
    invoke-static {v2, v3, v0, p1, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 49
    .line 50
    .line 51
    iget-object p1, p0, Lcom/lituty/megacraftpe/H0;->b:Lcom/lituty/megacraftpe/G0;

    .line 52
    .line 53
    invoke-virtual {p1, v0}, Lcom/lituty/megacraftpe/G0;->b([B)[B

    .line 54
    .line 55
    .line 56
    move-result-object p1

    .line 57
    return-object p1

    .line 58
    :cond_0
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 59
    .line 60
    const-string v0, "encrypt size/state"

    .line 61
    .line 62
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 63
    .line 64
    .line 65
    throw p1
.end method
