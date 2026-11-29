.class abstract Lcom/lituty/megacraftpe/Z;
.super Ljava/lang/Object;
.source "Source"


# direct methods
.method static a([B)[B
    .locals 14

    .line 1
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    .line 2
    .line 3
    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 4
    .line 5
    .line 6
    const/4 v1, 0x1

    .line 7
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 8
    .line 9
    array-length v1, p0

    .line 10
    const/4 v2, 0x0

    .line 11
    invoke-static {p0, v2, v1, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 12
    .line 13
    .line 14
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 15
    .line 16
    const-string v3, "skin_dimensions"

    .line 17
    .line 18
    const/16 v4, 0x40

    .line 19
    .line 20
    if-ne v1, v4, :cond_5

    .line 21
    .line 22
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 23
    .line 24
    const/16 v1, 0x20

    .line 25
    .line 26
    if-eq v0, v1, :cond_0

    .line 27
    .line 28
    if-ne v0, v4, :cond_5

    .line 29
    .line 30
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    .line 31
    .line 32
    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 33
    .line 34
    .line 35
    iput-boolean v2, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 36
    .line 37
    sget-object v5, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 38
    .line 39
    iput-object v5, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 40
    .line 41
    array-length v5, p0

    .line 42
    invoke-static {p0, v2, v5, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 43
    .line 44
    .line 45
    move-result-object p0

    .line 46
    if-eqz p0, :cond_4

    .line 47
    .line 48
    :try_start_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    .line 49
    .line 50
    .line 51
    move-result v0

    .line 52
    if-ne v0, v4, :cond_3

    .line 53
    .line 54
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 55
    .line 56
    .line 57
    move-result v0

    .line 58
    if-eq v0, v1, :cond_1

    .line 59
    .line 60
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 61
    .line 62
    .line 63
    move-result v0

    .line 64
    if-ne v0, v4, :cond_3

    .line 65
    .line 66
    goto :goto_0

    .line 67
    :catchall_0
    move-exception v0

    .line 68
    goto :goto_2

    .line 69
    :cond_1
    :goto_0
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 70
    .line 71
    .line 72
    move-result v0

    .line 73
    mul-int/lit8 v1, v0, 0x40

    .line 74
    .line 75
    new-array v3, v1, [I

    .line 76
    .line 77
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    .line 78
    .line 79
    .line 80
    move-result v13

    .line 81
    const/4 v8, 0x0

    .line 82
    const/16 v9, 0x40

    .line 83
    .line 84
    const/4 v10, 0x0

    .line 85
    const/4 v11, 0x0

    .line 86
    const/16 v12, 0x40

    .line 87
    .line 88
    move-object v6, p0

    .line 89
    move-object v7, v3

    .line 90
    invoke-virtual/range {v6 .. v13}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    .line 91
    .line 92
    .line 93
    mul-int/lit16 v0, v0, 0x100

    .line 94
    .line 95
    new-array v0, v0, [B

    .line 96
    .line 97
    :goto_1
    if-ge v2, v1, :cond_2

    .line 98
    .line 99
    aget v4, v3, v2

    .line 100
    .line 101
    mul-int/lit8 v5, v2, 0x4

    .line 102
    .line 103
    shr-int/lit8 v6, v4, 0x10

    .line 104
    .line 105
    int-to-byte v6, v6

    .line 106
    aput-byte v6, v0, v5

    .line 107
    .line 108
    add-int/lit8 v6, v5, 0x1

    .line 109
    .line 110
    shr-int/lit8 v7, v4, 0x8

    .line 111
    .line 112
    int-to-byte v7, v7

    .line 113
    aput-byte v7, v0, v6

    .line 114
    .line 115
    add-int/lit8 v6, v5, 0x2

    .line 116
    .line 117
    int-to-byte v7, v4

    .line 118
    aput-byte v7, v0, v6

    .line 119
    .line 120
    add-int/lit8 v5, v5, 0x3

    .line 121
    .line 122
    shr-int/lit8 v4, v4, 0x18

    .line 123
    .line 124
    int-to-byte v4, v4

    .line 125
    aput-byte v4, v0, v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 126
    .line 127
    add-int/lit8 v2, v2, 0x1

    .line 128
    .line 129
    goto :goto_1

    .line 130
    :cond_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 131
    .line 132
    .line 133
    return-object v0

    .line 134
    :cond_3
    :try_start_1
    new-instance v0, Ljava/io/IOException;

    .line 135
    .line 136
    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 137
    .line 138
    .line 139
    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 140
    :goto_2
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->recycle()V

    .line 141
    .line 142
    .line 143
    throw v0

    .line 144
    :cond_4
    new-instance p0, Ljava/io/IOException;

    .line 145
    .line 146
    const-string v0, "skin_png"

    .line 147
    .line 148
    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 149
    .line 150
    .line 151
    throw p0

    .line 152
    :cond_5
    new-instance p0, Ljava/io/IOException;

    .line 153
    .line 154
    invoke-direct {p0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 155
    .line 156
    .line 157
    goto :goto_4

    .line 158
    :goto_3
    throw p0

    .line 159
    :goto_4
    goto :goto_3
.end method
