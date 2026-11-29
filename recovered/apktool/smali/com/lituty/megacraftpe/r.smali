.class final Lcom/lituty/megacraftpe/r;
.super Ljava/lang/Object;
.source "Source"


# instance fields
.field private final a:Landroid/view/View;

.field private final b:Lcom/lituty/megacraftpe/q;

.field private final c:Lcom/lituty/megacraftpe/p;

.field private final d:Landroid/graphics/Rect;

.field private final e:[I

.field private final f:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

.field private g:I

.field private h:I

.field private i:Z

.field private j:Z

.field private k:I

.field private l:I

.field private m:Z


# direct methods
.method constructor <init>(Landroid/view/View;Lcom/lituty/megacraftpe/q;Lcom/lituty/megacraftpe/p;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    new-instance v0, Landroid/graphics/Rect;

    .line 5
    .line 6
    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 7
    .line 8
    .line 9
    iput-object v0, p0, Lcom/lituty/megacraftpe/r;->d:Landroid/graphics/Rect;

    .line 10
    .line 11
    const/4 v0, 0x2

    .line 12
    new-array v0, v0, [I

    .line 13
    .line 14
    iput-object v0, p0, Lcom/lituty/megacraftpe/r;->e:[I

    .line 15
    .line 16
    new-instance v0, Lcom/lituty/megacraftpe/n;

    .line 17
    .line 18
    invoke-direct {v0, p0}, Lcom/lituty/megacraftpe/n;-><init>(Lcom/lituty/megacraftpe/r;)V

    .line 19
    .line 20
    .line 21
    iput-object v0, p0, Lcom/lituty/megacraftpe/r;->f:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 22
    .line 23
    const/high16 v1, -0x80000000

    .line 24
    .line 25
    iput v1, p0, Lcom/lituty/megacraftpe/r;->k:I

    .line 26
    .line 27
    iput-object p1, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 28
    .line 29
    iput-object p2, p0, Lcom/lituty/megacraftpe/r;->b:Lcom/lituty/megacraftpe/q;

    .line 30
    .line 31
    iput-object p3, p0, Lcom/lituty/megacraftpe/r;->c:Lcom/lituty/megacraftpe/p;

    .line 32
    .line 33
    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    .line 34
    .line 35
    .line 36
    move-result p2

    .line 37
    iput p2, p0, Lcom/lituty/megacraftpe/r;->g:I

    .line 38
    .line 39
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    .line 40
    .line 41
    .line 42
    move-result p2

    .line 43
    iput p2, p0, Lcom/lituty/megacraftpe/r;->h:I

    .line 44
    .line 45
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 46
    .line 47
    .line 48
    move-result-object p2

    .line 49
    invoke-virtual {p2, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 50
    .line 51
    .line 52
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 53
    .line 54
    const/16 p3, 0x1e

    .line 55
    .line 56
    if-lt p2, p3, :cond_0

    .line 57
    .line 58
    new-instance p2, Lcom/lituty/megacraftpe/o;

    .line 59
    .line 60
    const/4 p3, 0x1

    .line 61
    invoke-direct {p2, p0, p3}, Lcom/lituty/megacraftpe/o;-><init>(Lcom/lituty/megacraftpe/r;I)V

    .line 62
    .line 63
    .line 64
    invoke-static {p1, p2}, La/l;->a(Landroid/view/View;Landroid/view/WindowInsetsAnimation$Callback;)V

    .line 65
    .line 66
    .line 67
    :cond_0
    return-void
.end method

.method public static synthetic a(Lcom/lituty/megacraftpe/r;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/lituty/megacraftpe/r;->c()V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private synthetic c()V
    .locals 1

    .line 1
    const/4 v0, 0x0

    .line 2
    invoke-virtual {p0, v0}, Lcom/lituty/megacraftpe/r;->f(Landroid/view/WindowInsets;)V

    .line 3
    .line 4
    .line 5
    return-void
.end method

.method private d(IIZ)V
    .locals 1

    .line 1
    iget v0, p0, Lcom/lituty/megacraftpe/r;->k:I

    .line 2
    .line 3
    if-ne p1, v0, :cond_0

    .line 4
    .line 5
    iget v0, p0, Lcom/lituty/megacraftpe/r;->l:I

    .line 6
    .line 7
    if-ne p2, v0, :cond_0

    .line 8
    .line 9
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/r;->m:Z

    .line 10
    .line 11
    if-ne p3, v0, :cond_0

    .line 12
    .line 13
    return-void

    .line 14
    :cond_0
    iput p1, p0, Lcom/lituty/megacraftpe/r;->k:I

    .line 15
    .line 16
    iput p2, p0, Lcom/lituty/megacraftpe/r;->l:I

    .line 17
    .line 18
    iput-boolean p3, p0, Lcom/lituty/megacraftpe/r;->m:Z

    .line 19
    .line 20
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->c:Lcom/lituty/megacraftpe/p;

    .line 21
    .line 22
    invoke-interface {v0, p1, p2, p3}, Lcom/lituty/megacraftpe/p;->a(IIZ)V

    .line 23
    .line 24
    .line 25
    return-void
.end method


# virtual methods
.method b()V
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/r;->j:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const/4 v0, 0x0

    .line 7
    invoke-virtual {p0, v0}, Lcom/lituty/megacraftpe/r;->e(Z)V

    .line 8
    .line 9
    .line 10
    const/4 v0, 0x1

    .line 11
    iput-boolean v0, p0, Lcom/lituty/megacraftpe/r;->j:Z

    .line 12
    .line 13
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 14
    .line 15
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    .line 20
    .line 21
    .line 22
    move-result v0

    .line 23
    if-eqz v0, :cond_1

    .line 24
    .line 25
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 26
    .line 27
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    iget-object v1, p0, Lcom/lituty/megacraftpe/r;->f:Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;

    .line 32
    .line 33
    invoke-virtual {v0, v1}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 34
    .line 35
    .line 36
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 37
    .line 38
    const/16 v1, 0x1e

    .line 39
    .line 40
    if-lt v0, v1, :cond_2

    .line 41
    .line 42
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 43
    .line 44
    const/4 v1, 0x0

    .line 45
    invoke-static {v0, v1}, La/l;->a(Landroid/view/View;Landroid/view/WindowInsetsAnimation$Callback;)V

    .line 46
    .line 47
    .line 48
    :cond_2
    return-void
.end method

.method e(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/r;->j:Z

    .line 2
    .line 3
    if-nez v0, :cond_2

    .line 4
    .line 5
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/r;->i:Z

    .line 6
    .line 7
    if-ne v0, p1, :cond_0

    .line 8
    .line 9
    goto :goto_0

    .line 10
    :cond_0
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/r;->i:Z

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 15
    .line 16
    const/16 v0, 0x14

    .line 17
    .line 18
    if-lt p1, v0, :cond_1

    .line 19
    .line 20
    iget-object p1, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 21
    .line 22
    invoke-static {p1}, La/m;->a(Landroid/view/View;)V

    .line 23
    .line 24
    .line 25
    :cond_1
    const/4 p1, 0x0

    .line 26
    invoke-virtual {p0, p1}, Lcom/lituty/megacraftpe/r;->f(Landroid/view/WindowInsets;)V

    .line 27
    .line 28
    .line 29
    :cond_2
    :goto_0
    return-void
.end method

.method f(Landroid/view/WindowInsets;)V
    .locals 10

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/r;->j:Z

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 7
    .line 8
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    .line 9
    .line 10
    .line 11
    move-result v1

    .line 12
    iget v2, p0, Lcom/lituty/megacraftpe/r;->g:I

    .line 13
    .line 14
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 15
    .line 16
    .line 17
    move-result v3

    .line 18
    if-eq v2, v3, :cond_1

    .line 19
    .line 20
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    iput v2, p0, Lcom/lituty/megacraftpe/r;->g:I

    .line 25
    .line 26
    iput v1, p0, Lcom/lituty/megacraftpe/r;->h:I

    .line 27
    .line 28
    goto :goto_0

    .line 29
    :cond_1
    iget v2, p0, Lcom/lituty/megacraftpe/r;->h:I

    .line 30
    .line 31
    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    .line 32
    .line 33
    .line 34
    move-result v2

    .line 35
    iput v2, p0, Lcom/lituty/megacraftpe/r;->h:I

    .line 36
    .line 37
    :goto_0
    iget-boolean v2, p0, Lcom/lituty/megacraftpe/r;->i:Z

    .line 38
    .line 39
    const/4 v3, 0x0

    .line 40
    if-eqz v2, :cond_b

    .line 41
    .line 42
    if-gtz v1, :cond_2

    .line 43
    .line 44
    goto/16 :goto_6

    .line 45
    .line 46
    :cond_2
    iget-object v2, p0, Lcom/lituty/megacraftpe/r;->e:[I

    .line 47
    .line 48
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 49
    .line 50
    .line 51
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->e:[I

    .line 52
    .line 53
    const/4 v2, 0x1

    .line 54
    aget v4, v0, v2

    .line 55
    .line 56
    iget-object v5, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 57
    .line 58
    invoke-virtual {v5, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    .line 59
    .line 60
    .line 61
    iget-object v0, p0, Lcom/lituty/megacraftpe/r;->e:[I

    .line 62
    .line 63
    aget v0, v0, v2

    .line 64
    .line 65
    iget-object v5, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 66
    .line 67
    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    .line 68
    .line 69
    .line 70
    move-result v5

    .line 71
    add-int/2addr v0, v5

    .line 72
    iget v5, p0, Lcom/lituty/megacraftpe/r;->h:I

    .line 73
    .line 74
    add-int/2addr v5, v4

    .line 75
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    .line 76
    .line 77
    .line 78
    move-result v0

    .line 79
    iget-object v5, p0, Lcom/lituty/megacraftpe/r;->b:Lcom/lituty/megacraftpe/q;

    .line 80
    .line 81
    invoke-interface {v5}, Lcom/lituty/megacraftpe/q;->a()I

    .line 82
    .line 83
    .line 84
    move-result v5

    .line 85
    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    .line 86
    .line 87
    .line 88
    move-result v0

    .line 89
    iget-object v5, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 90
    .line 91
    iget-object v6, p0, Lcom/lituty/megacraftpe/r;->d:Landroid/graphics/Rect;

    .line 92
    .line 93
    invoke-virtual {v5, v6}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 94
    .line 95
    .line 96
    iget-object v5, p0, Lcom/lituty/megacraftpe/r;->d:Landroid/graphics/Rect;

    .line 97
    .line 98
    iget v6, v5, Landroid/graphics/Rect;->bottom:I

    .line 99
    .line 100
    iget v5, v5, Landroid/graphics/Rect;->top:I

    .line 101
    .line 102
    if-le v6, v5, :cond_3

    .line 103
    .line 104
    goto :goto_1

    .line 105
    :cond_3
    move v6, v0

    .line 106
    :goto_1
    if-nez p1, :cond_4

    .line 107
    .line 108
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 109
    .line 110
    const/16 v7, 0x17

    .line 111
    .line 112
    if-lt v5, v7, :cond_4

    .line 113
    .line 114
    iget-object p1, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 115
    .line 116
    invoke-static {p1}, La/n;->a(Landroid/view/View;)Landroid/view/WindowInsets;

    .line 117
    .line 118
    .line 119
    move-result-object p1

    .line 120
    :cond_4
    if-eqz p1, :cond_5

    .line 121
    .line 122
    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 123
    .line 124
    const/16 v7, 0x15

    .line 125
    .line 126
    if-lt v5, v7, :cond_5

    .line 127
    .line 128
    invoke-static {p1}, La/o;->a(Landroid/view/WindowInsets;)I

    .line 129
    .line 130
    .line 131
    move-result v5

    .line 132
    goto :goto_2

    .line 133
    :cond_5
    const/4 v5, 0x0

    .line 134
    :goto_2
    iget-object v7, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 135
    .line 136
    invoke-virtual {v7}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    .line 137
    .line 138
    .line 139
    move-result-object v7

    .line 140
    invoke-virtual {v7}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    .line 141
    .line 142
    .line 143
    move-result-object v7

    .line 144
    iget v7, v7, Landroid/util/DisplayMetrics;->density:F

    .line 145
    .line 146
    const/high16 v8, 0x42400000    # 48.0f

    .line 147
    .line 148
    mul-float v7, v7, v8

    .line 149
    .line 150
    float-to-int v7, v7

    .line 151
    iget-object v8, p0, Lcom/lituty/megacraftpe/r;->a:Landroid/view/View;

    .line 152
    .line 153
    invoke-virtual {v8}, Landroid/view/View;->getHeight()I

    .line 154
    .line 155
    .line 156
    move-result v8

    .line 157
    div-int/lit8 v8, v8, 0xc

    .line 158
    .line 159
    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    .line 160
    .line 161
    .line 162
    move-result v7

    .line 163
    add-int v8, v4, v1

    .line 164
    .line 165
    invoke-static {v0, v8}, Ljava/lang/Math;->max(II)I

    .line 166
    .line 167
    .line 168
    move-result v9

    .line 169
    sub-int/2addr v9, v6

    .line 170
    add-int/2addr v5, v7

    .line 171
    if-le v9, v5, :cond_6

    .line 172
    .line 173
    const/4 v7, 0x1

    .line 174
    goto :goto_3

    .line 175
    :cond_6
    const/4 v7, 0x0

    .line 176
    :goto_3
    if-eqz v7, :cond_7

    .line 177
    .line 178
    goto :goto_4

    .line 179
    :cond_7
    move v6, v8

    .line 180
    :goto_4
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 181
    .line 182
    const/16 v9, 0x1e

    .line 183
    .line 184
    if-lt v8, v9, :cond_9

    .line 185
    .line 186
    if-eqz p1, :cond_9

    .line 187
    .line 188
    invoke-static {}, La/p;->a()I

    .line 189
    .line 190
    .line 191
    move-result v8

    .line 192
    invoke-static {p1, v8}, La/q;->a(Landroid/view/WindowInsets;I)Landroid/graphics/Insets;

    .line 193
    .line 194
    .line 195
    move-result-object v8

    .line 196
    invoke-static {v8}, La/r;->a(Landroid/graphics/Insets;)I

    .line 197
    .line 198
    .line 199
    move-result v8

    .line 200
    invoke-static {}, La/p;->a()I

    .line 201
    .line 202
    .line 203
    move-result v9

    .line 204
    invoke-static {p1, v9}, La/s;->a(Landroid/view/WindowInsets;I)Z

    .line 205
    .line 206
    .line 207
    move-result p1

    .line 208
    if-nez p1, :cond_8

    .line 209
    .line 210
    if-le v8, v5, :cond_9

    .line 211
    .line 212
    :cond_8
    if-lez v8, :cond_a

    .line 213
    .line 214
    sub-int/2addr v0, v8

    .line 215
    invoke-static {v6, v0}, Ljava/lang/Math;->min(II)I

    .line 216
    .line 217
    .line 218
    move-result v6

    .line 219
    goto :goto_5

    .line 220
    :cond_9
    move v2, v7

    .line 221
    :cond_a
    :goto_5
    sub-int/2addr v6, v4

    .line 222
    invoke-static {v1, v6}, Ljava/lang/Math;->min(II)I

    .line 223
    .line 224
    .line 225
    move-result p1

    .line 226
    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    .line 227
    .line 228
    .line 229
    move-result p1

    .line 230
    invoke-direct {p0, p1, v1, v2}, Lcom/lituty/megacraftpe/r;->d(IIZ)V

    .line 231
    .line 232
    .line 233
    return-void

    .line 234
    :cond_b
    :goto_6
    invoke-direct {p0, v3, v1, v3}, Lcom/lituty/megacraftpe/r;->d(IIZ)V

    .line 235
    .line 236
    .line 237
    return-void
.end method
