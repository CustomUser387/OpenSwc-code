.class final Lcom/lituty/megacraftpe/G0;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private a:Ljavax/crypto/Cipher;

.field private final b:Z

.field private final c:Z

.field private final d:[B

.field private e:[B

.field private f:[B


# direct methods
.method constructor <init>([BZZ)V
    .locals 5

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    iput-boolean p2, p0, Lcom/lituty/megacraftpe/G0;->b:Z

    .line 5
    .line 6
    new-instance v0, Ljavax/crypto/spec/SecretKeySpec;

    .line 7
    .line 8
    const-string v1, "AES"

    .line 9
    .line 10
    invoke-direct {v0, p1, v1}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    .line 11
    .line 12
    .line 13
    const/16 v1, 0x10

    .line 14
    .line 15
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    .line 16
    .line 17
    .line 18
    move-result-object p1

    .line 19
    iput-object p1, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 20
    .line 21
    const/4 v2, 0x1

    .line 22
    if-nez p3, :cond_1

    .line 23
    .line 24
    :try_start_0
    const-string p3, "AES/CFB8/NoPadding"

    .line 25
    .line 26
    invoke-static {p3}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 27
    .line 28
    .line 29
    move-result-object p3

    .line 30
    iput-object p3, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 31
    .line 32
    if-eqz p2, :cond_0

    .line 33
    .line 34
    const/4 v3, 0x1

    .line 35
    goto :goto_0

    .line 36
    :cond_0
    const/4 v3, 0x2

    .line 37
    :goto_0
    new-instance v4, Ljavax/crypto/spec/IvParameterSpec;

    .line 38
    .line 39
    invoke-direct {v4, p1}, Ljavax/crypto/spec/IvParameterSpec;-><init>([B)V

    .line 40
    .line 41
    .line 42
    invoke-virtual {p3, v3, v0, v4}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;Ljava/security/spec/AlgorithmParameterSpec;)V
    :try_end_0
    .catch Ljava/security/GeneralSecurityException; {:try_start_0 .. :try_end_0} :catch_0

    .line 43
    .line 44
    .line 45
    goto :goto_1

    .line 46
    :catch_0
    const/4 p1, 0x0

    .line 47
    iput-object p1, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 48
    .line 49
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 50
    .line 51
    if-nez p1, :cond_2

    .line 52
    .line 53
    const/4 p1, 0x1

    .line 54
    goto :goto_2

    .line 55
    :cond_2
    const/4 p1, 0x0

    .line 56
    :goto_2
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/G0;->c:Z

    .line 57
    .line 58
    if-eqz p1, :cond_4

    .line 59
    .line 60
    const-string p1, "AES/ECB/NoPadding"

    .line 61
    .line 62
    invoke-static {p1}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    .line 63
    .line 64
    .line 65
    move-result-object p1

    .line 66
    iput-object p1, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 67
    .line 68
    invoke-virtual {p1, v2, v0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    .line 69
    .line 70
    .line 71
    if-eqz p2, :cond_3

    .line 72
    .line 73
    goto :goto_3

    .line 74
    :cond_3
    const/16 v1, 0x1000

    .line 75
    .line 76
    :goto_3
    new-array p1, v1, [B

    .line 77
    .line 78
    iput-object p1, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 79
    .line 80
    array-length p1, p1

    .line 81
    new-array p1, p1, [B

    .line 82
    .line 83
    iput-object p1, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 84
    .line 85
    :cond_4
    return-void
.end method


# virtual methods
.method a()V
    .locals 2

    .line 1
    const/4 v0, 0x0

    .line 2
    iput-object v0, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 3
    .line 4
    iget-object v0, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 5
    .line 6
    const/4 v1, 0x0

    .line 7
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 8
    .line 9
    .line 10
    iget-object v0, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 11
    .line 12
    if-eqz v0, :cond_0

    .line 13
    .line 14
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 15
    .line 16
    .line 17
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 18
    .line 19
    if-eqz v0, :cond_1

    .line 20
    .line 21
    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 22
    .line 23
    .line 24
    :cond_1
    return-void
.end method

.method b([B)[B
    .locals 12

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/G0;->c:Z

    .line 2
    .line 3
    if-nez v0, :cond_1

    .line 4
    .line 5
    iget-object v0, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 6
    .line 7
    invoke-virtual {v0, p1}, Ljavax/crypto/Cipher;->update([B)[B

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    array-length v1, v0

    .line 14
    array-length p1, p1

    .line 15
    if-ne v1, p1, :cond_0

    .line 16
    .line 17
    return-object v0

    .line 18
    :cond_0
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 19
    .line 20
    const-string v0, "CFB8 buffering"

    .line 21
    .line 22
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 23
    .line 24
    .line 25
    throw p1

    .line 26
    :cond_1
    array-length v0, p1

    .line 27
    new-array v0, v0, [B

    .line 28
    .line 29
    iget-boolean v1, p0, Lcom/lituty/megacraftpe/G0;->b:Z

    .line 30
    .line 31
    const/4 v2, 0x0

    .line 32
    const/16 v3, 0x10

    .line 33
    .line 34
    if-eqz v1, :cond_3

    .line 35
    .line 36
    const/4 v1, 0x0

    .line 37
    :goto_0
    array-length v4, p1

    .line 38
    if-ge v1, v4, :cond_9

    .line 39
    .line 40
    iget-object v5, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 41
    .line 42
    iget-object v6, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 43
    .line 44
    iget-object v9, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 45
    .line 46
    const/4 v10, 0x0

    .line 47
    const/4 v7, 0x0

    .line 48
    const/16 v8, 0x10

    .line 49
    .line 50
    invoke-virtual/range {v5 .. v10}, Ljavax/crypto/Cipher;->update([BII[BI)I

    .line 51
    .line 52
    .line 53
    move-result v4

    .line 54
    if-ne v4, v3, :cond_2

    .line 55
    .line 56
    aget-byte v4, p1, v1

    .line 57
    .line 58
    iget-object v5, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 59
    .line 60
    aget-byte v5, v5, v2

    .line 61
    .line 62
    xor-int/2addr v4, v5

    .line 63
    int-to-byte v4, v4

    .line 64
    aput-byte v4, v0, v1

    .line 65
    .line 66
    iget-object v4, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 67
    .line 68
    const/4 v5, 0x1

    .line 69
    const/16 v6, 0xf

    .line 70
    .line 71
    invoke-static {v4, v5, v4, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 72
    .line 73
    .line 74
    iget-object v4, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 75
    .line 76
    aget-byte v5, v0, v1

    .line 77
    .line 78
    aput-byte v5, v4, v6

    .line 79
    .line 80
    add-int/lit8 v1, v1, 0x1

    .line 81
    .line 82
    goto :goto_0

    .line 83
    :cond_2
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 84
    .line 85
    const-string v0, "AES block"

    .line 86
    .line 87
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 88
    .line 89
    .line 90
    throw p1

    .line 91
    :cond_3
    const/4 v1, 0x0

    .line 92
    :goto_1
    array-length v4, p1

    .line 93
    if-ge v1, v4, :cond_9

    .line 94
    .line 95
    array-length v4, p1

    .line 96
    sub-int/2addr v4, v1

    .line 97
    const/16 v5, 0x100

    .line 98
    .line 99
    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    .line 100
    .line 101
    .line 102
    move-result v4

    .line 103
    const/4 v5, 0x0

    .line 104
    :goto_2
    if-ge v5, v4, :cond_5

    .line 105
    .line 106
    if-ge v5, v3, :cond_4

    .line 107
    .line 108
    iget-object v6, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 109
    .line 110
    iget-object v7, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 111
    .line 112
    mul-int/lit8 v8, v5, 0x10

    .line 113
    .line 114
    rsub-int/lit8 v9, v5, 0x10

    .line 115
    .line 116
    invoke-static {v6, v5, v7, v8, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 117
    .line 118
    .line 119
    iget-object v6, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 120
    .line 121
    add-int/2addr v8, v3

    .line 122
    sub-int/2addr v8, v5

    .line 123
    invoke-static {p1, v1, v6, v8, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 124
    .line 125
    .line 126
    goto :goto_3

    .line 127
    :cond_4
    add-int v6, v1, v5

    .line 128
    .line 129
    sub-int/2addr v6, v3

    .line 130
    iget-object v7, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 131
    .line 132
    mul-int/lit8 v8, v5, 0x10

    .line 133
    .line 134
    invoke-static {p1, v6, v7, v8, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 135
    .line 136
    .line 137
    :goto_3
    add-int/lit8 v5, v5, 0x1

    .line 138
    .line 139
    goto :goto_2

    .line 140
    :cond_5
    iget-object v6, p0, Lcom/lituty/megacraftpe/G0;->a:Ljavax/crypto/Cipher;

    .line 141
    .line 142
    iget-object v7, p0, Lcom/lituty/megacraftpe/G0;->e:[B

    .line 143
    .line 144
    mul-int/lit8 v5, v4, 0x10

    .line 145
    .line 146
    iget-object v10, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 147
    .line 148
    const/4 v11, 0x0

    .line 149
    const/4 v8, 0x0

    .line 150
    move v9, v5

    .line 151
    invoke-virtual/range {v6 .. v11}, Ljavax/crypto/Cipher;->update([BII[BI)I

    .line 152
    .line 153
    .line 154
    move-result v6

    .line 155
    if-ne v6, v5, :cond_8

    .line 156
    .line 157
    const/4 v5, 0x0

    .line 158
    :goto_4
    if-ge v5, v4, :cond_6

    .line 159
    .line 160
    add-int v6, v1, v5

    .line 161
    .line 162
    aget-byte v7, p1, v6

    .line 163
    .line 164
    iget-object v8, p0, Lcom/lituty/megacraftpe/G0;->f:[B

    .line 165
    .line 166
    mul-int/lit8 v9, v5, 0x10

    .line 167
    .line 168
    aget-byte v8, v8, v9

    .line 169
    .line 170
    xor-int/2addr v7, v8

    .line 171
    int-to-byte v7, v7

    .line 172
    aput-byte v7, v0, v6

    .line 173
    .line 174
    add-int/lit8 v5, v5, 0x1

    .line 175
    .line 176
    goto :goto_4

    .line 177
    :cond_6
    if-lt v4, v3, :cond_7

    .line 178
    .line 179
    add-int v5, v1, v4

    .line 180
    .line 181
    sub-int/2addr v5, v3

    .line 182
    iget-object v6, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 183
    .line 184
    invoke-static {p1, v5, v6, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 185
    .line 186
    .line 187
    goto :goto_5

    .line 188
    :cond_7
    iget-object v5, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 189
    .line 190
    rsub-int/lit8 v6, v4, 0x10

    .line 191
    .line 192
    invoke-static {v5, v4, v5, v2, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 193
    .line 194
    .line 195
    iget-object v5, p0, Lcom/lituty/megacraftpe/G0;->d:[B

    .line 196
    .line 197
    invoke-static {p1, v1, v5, v6, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 198
    .line 199
    .line 200
    :goto_5
    add-int/2addr v1, v4

    .line 201
    goto :goto_1

    .line 202
    :cond_8
    new-instance p1, Ljava/security/GeneralSecurityException;

    .line 203
    .line 204
    const-string v0, "AES blocks"

    .line 205
    .line 206
    invoke-direct {p1, v0}, Ljava/security/GeneralSecurityException;-><init>(Ljava/lang/String;)V

    .line 207
    .line 208
    .line 209
    throw p1

    .line 210
    :cond_9
    return-object v0
.end method
