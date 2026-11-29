.class final Lcom/lituty/megacraftpe/m;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Landroid/hardware/display/DisplayManager$DisplayListener;


# instance fields
.field private final a:Landroid/view/Window;

.field private final b:Landroid/hardware/display/DisplayManager;

.field private final c:Lcom/lituty/megacraftpe/l;

.field private d:Landroid/view/Surface;

.field private e:I

.field private f:Z

.field private g:Landroid/view/Surface;

.field private h:F


# direct methods
.method constructor <init>(Landroid/view/Window;Landroid/hardware/display/DisplayManager;Lcom/lituty/megacraftpe/l;)V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const/16 v0, 0x78

    .line 5
    .line 6
    iput v0, p0, Lcom/lituty/megacraftpe/m;->e:I

    .line 7
    .line 8
    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 9
    .line 10
    iput v0, p0, Lcom/lituty/megacraftpe/m;->h:F

    .line 11
    .line 12
    iput-object p1, p0, Lcom/lituty/megacraftpe/m;->a:Landroid/view/Window;

    .line 13
    .line 14
    iput-object p2, p0, Lcom/lituty/megacraftpe/m;->b:Landroid/hardware/display/DisplayManager;

    .line 15
    .line 16
    iput-object p3, p0, Lcom/lituty/megacraftpe/m;->c:Lcom/lituty/megacraftpe/l;

    .line 17
    .line 18
    return-void
.end method

.method static b(Landroid/view/Display$Mode;[Landroid/view/Display$Mode;I)Landroid/view/Display$Mode;
    .locals 11

    .line 1
    array-length v0, p1

    .line 2
    const/4 v1, 0x0

    .line 3
    const/4 v2, 0x0

    .line 4
    const/4 v3, 0x0

    .line 5
    :goto_0
    if-ge v3, v0, :cond_8

    .line 6
    .line 7
    aget-object v4, p1, v3

    .line 8
    .line 9
    invoke-static {v4}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 10
    .line 11
    .line 12
    move-result v5

    .line 13
    invoke-static {v4}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 14
    .line 15
    .line 16
    move-result v6

    .line 17
    invoke-static {p0}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 18
    .line 19
    .line 20
    move-result v7

    .line 21
    if-ne v6, v7, :cond_7

    .line 22
    .line 23
    invoke-static {v4}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 24
    .line 25
    .line 26
    move-result v6

    .line 27
    invoke-static {p0}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 28
    .line 29
    .line 30
    move-result v7

    .line 31
    if-ne v6, v7, :cond_7

    .line 32
    .line 33
    invoke-static {v5}, Ljava/lang/Float;->isNaN(F)Z

    .line 34
    .line 35
    .line 36
    move-result v6

    .line 37
    if-nez v6, :cond_7

    .line 38
    .line 39
    invoke-static {v5}, Ljava/lang/Float;->isInfinite(F)Z

    .line 40
    .line 41
    .line 42
    move-result v6

    .line 43
    if-nez v6, :cond_7

    .line 44
    .line 45
    const/4 v6, 0x0

    .line 46
    cmpg-float v6, v5, v6

    .line 47
    .line 48
    if-gtz v6, :cond_0

    .line 49
    .line 50
    goto :goto_4

    .line 51
    :cond_0
    if-nez v1, :cond_1

    .line 52
    .line 53
    goto :goto_3

    .line 54
    :cond_1
    invoke-static {v1}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 55
    .line 56
    .line 57
    move-result v6

    .line 58
    const/high16 v7, 0x3f000000    # 0.5f

    .line 59
    .line 60
    add-float v8, v5, v7

    .line 61
    .line 62
    int-to-float v9, p2

    .line 63
    const/4 v10, 0x1

    .line 64
    cmpl-float v8, v8, v9

    .line 65
    .line 66
    if-ltz v8, :cond_2

    .line 67
    .line 68
    const/4 v8, 0x1

    .line 69
    goto :goto_1

    .line 70
    :cond_2
    const/4 v8, 0x0

    .line 71
    :goto_1
    add-float/2addr v7, v6

    .line 72
    cmpl-float v7, v7, v9

    .line 73
    .line 74
    if-ltz v7, :cond_3

    .line 75
    .line 76
    goto :goto_2

    .line 77
    :cond_3
    const/4 v10, 0x0

    .line 78
    :goto_2
    if-eqz v8, :cond_4

    .line 79
    .line 80
    if-eqz v10, :cond_6

    .line 81
    .line 82
    :cond_4
    if-ne v8, v10, :cond_7

    .line 83
    .line 84
    if-eqz v8, :cond_5

    .line 85
    .line 86
    cmpg-float v5, v5, v6

    .line 87
    .line 88
    if-gez v5, :cond_7

    .line 89
    .line 90
    goto :goto_3

    .line 91
    :cond_5
    cmpl-float v5, v5, v6

    .line 92
    .line 93
    if-lez v5, :cond_7

    .line 94
    .line 95
    :cond_6
    :goto_3
    move-object v1, v4

    .line 96
    :cond_7
    :goto_4
    add-int/lit8 v3, v3, 0x1

    .line 97
    .line 98
    goto :goto_0

    .line 99
    :cond_8
    return-object v1
.end method

.method private d()Landroid/view/Display;
    .locals 2

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->a:Landroid/view/Window;

    .line 2
    .line 3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    invoke-virtual {v0}, Landroid/view/View;->getDisplay()Landroid/view/Display;

    .line 8
    .line 9
    .line 10
    move-result-object v0

    .line 11
    if-eqz v0, :cond_0

    .line 12
    .line 13
    goto :goto_0

    .line 14
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->b:Landroid/hardware/display/DisplayManager;

    .line 15
    .line 16
    if-nez v0, :cond_1

    .line 17
    .line 18
    const/4 v0, 0x0

    .line 19
    goto :goto_0

    .line 20
    :cond_1
    const/4 v1, 0x0

    .line 21
    invoke-virtual {v0, v1}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    :goto_0
    return-object v0
.end method

.method private e()V
    .locals 11

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->c:Lcom/lituty/megacraftpe/l;

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->d()Landroid/view/Display;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    const-string v1, ""

    .line 11
    .line 12
    const/4 v2, 0x0

    .line 13
    if-nez v0, :cond_1

    .line 14
    .line 15
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->c:Lcom/lituty/megacraftpe/l;

    .line 16
    .line 17
    invoke-interface {v0, v2, v2, v1}, Lcom/lituty/megacraftpe/l;->a(FFLjava/lang/String;)V

    .line 18
    .line 19
    .line 20
    return-void

    .line 21
    :cond_1
    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    .line 22
    .line 23
    .line 24
    move-result v3

    .line 25
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 26
    .line 27
    const/16 v5, 0x17

    .line 28
    .line 29
    if-lt v4, v5, :cond_6

    .line 30
    .line 31
    invoke-static {v0}, La/a;->a(Landroid/view/Display;)Landroid/view/Display$Mode;

    .line 32
    .line 33
    .line 34
    move-result-object v1

    .line 35
    invoke-static {v1}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 36
    .line 37
    .line 38
    move-result v3

    .line 39
    new-instance v4, Ljava/util/TreeSet;

    .line 40
    .line 41
    invoke-direct {v4}, Ljava/util/TreeSet;-><init>()V

    .line 42
    .line 43
    .line 44
    invoke-static {v0}, La/c;->a(Landroid/view/Display;)[Landroid/view/Display$Mode;

    .line 45
    .line 46
    .line 47
    move-result-object v5

    .line 48
    array-length v6, v5

    .line 49
    const/4 v7, 0x0

    .line 50
    :goto_0
    if-ge v7, v6, :cond_3

    .line 51
    .line 52
    aget-object v8, v5, v7

    .line 53
    .line 54
    invoke-static {v8}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 55
    .line 56
    .line 57
    move-result v9

    .line 58
    invoke-static {v1}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 59
    .line 60
    .line 61
    move-result v10

    .line 62
    if-ne v9, v10, :cond_2

    .line 63
    .line 64
    invoke-static {v8}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 65
    .line 66
    .line 67
    move-result v9

    .line 68
    invoke-static {v1}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 69
    .line 70
    .line 71
    move-result v10

    .line 72
    if-ne v9, v10, :cond_2

    .line 73
    .line 74
    invoke-static {v8}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 75
    .line 76
    .line 77
    move-result v9

    .line 78
    invoke-static {v9}, Ljava/lang/Float;->isNaN(F)Z

    .line 79
    .line 80
    .line 81
    move-result v9

    .line 82
    if-nez v9, :cond_2

    .line 83
    .line 84
    invoke-static {v8}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 85
    .line 86
    .line 87
    move-result v9

    .line 88
    invoke-static {v9}, Ljava/lang/Float;->isInfinite(F)Z

    .line 89
    .line 90
    .line 91
    move-result v9

    .line 92
    if-nez v9, :cond_2

    .line 93
    .line 94
    invoke-static {v8}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 95
    .line 96
    .line 97
    move-result v9

    .line 98
    cmpl-float v9, v9, v2

    .line 99
    .line 100
    if-lez v9, :cond_2

    .line 101
    .line 102
    invoke-static {v8}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 103
    .line 104
    .line 105
    move-result v8

    .line 106
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 107
    .line 108
    .line 109
    move-result v8

    .line 110
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 111
    .line 112
    .line 113
    move-result-object v8

    .line 114
    invoke-virtual {v4, v8}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    .line 115
    .line 116
    .line 117
    :cond_2
    add-int/lit8 v7, v7, 0x1

    .line 118
    .line 119
    goto :goto_0

    .line 120
    :cond_3
    new-instance v1, Ljava/lang/StringBuilder;

    .line 121
    .line 122
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 123
    .line 124
    .line 125
    invoke-virtual {v4}, Ljava/util/TreeSet;->iterator()Ljava/util/Iterator;

    .line 126
    .line 127
    .line 128
    move-result-object v2

    .line 129
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    .line 130
    .line 131
    .line 132
    move-result v4

    .line 133
    if-eqz v4, :cond_5

    .line 134
    .line 135
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 136
    .line 137
    .line 138
    move-result-object v4

    .line 139
    check-cast v4, Ljava/lang/Integer;

    .line 140
    .line 141
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 142
    .line 143
    .line 144
    move-result v4

    .line 145
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    .line 146
    .line 147
    .line 148
    move-result v5

    .line 149
    if-lez v5, :cond_4

    .line 150
    .line 151
    const/16 v5, 0x2f

    .line 152
    .line 153
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 154
    .line 155
    .line 156
    :cond_4
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 157
    .line 158
    .line 159
    goto :goto_1

    .line 160
    :cond_5
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 161
    .line 162
    .line 163
    move-result-object v1

    .line 164
    :cond_6
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    .line 165
    .line 166
    .line 167
    move-result v2

    .line 168
    if-eqz v2, :cond_7

    .line 169
    .line 170
    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    .line 171
    .line 172
    .line 173
    move-result v1

    .line 174
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    .line 175
    .line 176
    .line 177
    move-result v1

    .line 178
    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    .line 179
    .line 180
    .line 181
    move-result-object v1

    .line 182
    :cond_7
    iget-object v2, p0, Lcom/lituty/megacraftpe/m;->c:Lcom/lituty/megacraftpe/l;

    .line 183
    .line 184
    invoke-virtual {v0}, Landroid/view/Display;->getRefreshRate()F

    .line 185
    .line 186
    .line 187
    move-result v0

    .line 188
    invoke-interface {v2, v0, v3, v1}, Lcom/lituty/megacraftpe/l;->a(FFLjava/lang/String;)V

    .line 189
    .line 190
    .line 191
    return-void
.end method


# virtual methods
.method a()V
    .locals 8

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 6
    .line 7
    .line 8
    return-void

    .line 9
    :cond_0
    iget v0, p0, Lcom/lituty/megacraftpe/m;->e:I

    .line 10
    .line 11
    int-to-float v0, v0

    .line 12
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->d()Landroid/view/Display;

    .line 13
    .line 14
    .line 15
    move-result-object v1

    .line 16
    iget-object v2, p0, Lcom/lituty/megacraftpe/m;->a:Landroid/view/Window;

    .line 17
    .line 18
    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    .line 19
    .line 20
    .line 21
    move-result-object v2

    .line 22
    iget-boolean v3, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 23
    .line 24
    const/16 v4, 0x17

    .line 25
    .line 26
    const/4 v5, 0x0

    .line 27
    if-eqz v3, :cond_1

    .line 28
    .line 29
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 30
    .line 31
    if-lt v3, v4, :cond_1

    .line 32
    .line 33
    if-eqz v1, :cond_1

    .line 34
    .line 35
    invoke-static {v1}, La/a;->a(Landroid/view/Display;)Landroid/view/Display$Mode;

    .line 36
    .line 37
    .line 38
    move-result-object v3

    .line 39
    invoke-static {v1}, La/c;->a(Landroid/view/Display;)[Landroid/view/Display$Mode;

    .line 40
    .line 41
    .line 42
    move-result-object v1

    .line 43
    iget v6, p0, Lcom/lituty/megacraftpe/m;->e:I

    .line 44
    .line 45
    invoke-static {v3, v1, v6}, Lcom/lituty/megacraftpe/m;->b(Landroid/view/Display$Mode;[Landroid/view/Display$Mode;I)Landroid/view/Display$Mode;

    .line 46
    .line 47
    .line 48
    move-result-object v1

    .line 49
    if-eqz v1, :cond_1

    .line 50
    .line 51
    invoke-static {v1}, La/g;->a(Landroid/view/Display$Mode;)I

    .line 52
    .line 53
    .line 54
    move-result v1

    .line 55
    goto :goto_0

    .line 56
    :cond_1
    const/4 v1, 0x0

    .line 57
    :goto_0
    invoke-static {v2}, La/h;->a(Landroid/view/WindowManager$LayoutParams;)F

    .line 58
    .line 59
    .line 60
    move-result v3

    .line 61
    const/4 v6, 0x1

    .line 62
    cmpl-float v3, v3, v0

    .line 63
    .line 64
    if-eqz v3, :cond_2

    .line 65
    .line 66
    const/4 v3, 0x1

    .line 67
    goto :goto_1

    .line 68
    :cond_2
    const/4 v3, 0x0

    .line 69
    :goto_1
    invoke-static {v2, v0}, La/i;->a(Landroid/view/WindowManager$LayoutParams;F)V

    .line 70
    .line 71
    .line 72
    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 73
    .line 74
    if-lt v7, v4, :cond_4

    .line 75
    .line 76
    invoke-static {v2}, La/j;->a(Landroid/view/WindowManager$LayoutParams;)I

    .line 77
    .line 78
    .line 79
    move-result v4

    .line 80
    if-eq v4, v1, :cond_3

    .line 81
    .line 82
    goto :goto_2

    .line 83
    :cond_3
    const/4 v6, 0x0

    .line 84
    :goto_2
    or-int/2addr v3, v6

    .line 85
    invoke-static {v2, v1}, La/k;->a(Landroid/view/WindowManager$LayoutParams;I)V

    .line 86
    .line 87
    .line 88
    :cond_4
    if-eqz v3, :cond_5

    .line 89
    .line 90
    iget-object v1, p0, Lcom/lituty/megacraftpe/m;->a:Landroid/view/Window;

    .line 91
    .line 92
    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 93
    .line 94
    .line 95
    :cond_5
    const/16 v1, 0x1e

    .line 96
    .line 97
    if-lt v7, v1, :cond_7

    .line 98
    .line 99
    iget-object v1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 100
    .line 101
    if-eqz v1, :cond_7

    .line 102
    .line 103
    invoke-virtual {v1}, Landroid/view/Surface;->isValid()Z

    .line 104
    .line 105
    .line 106
    move-result v1

    .line 107
    if-eqz v1, :cond_7

    .line 108
    .line 109
    iget-object v1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 110
    .line 111
    iget-object v2, p0, Lcom/lituty/megacraftpe/m;->g:Landroid/view/Surface;

    .line 112
    .line 113
    if-ne v1, v2, :cond_6

    .line 114
    .line 115
    iget v1, p0, Lcom/lituty/megacraftpe/m;->h:F

    .line 116
    .line 117
    invoke-static {v0, v1}, Ljava/lang/Float;->compare(FF)I

    .line 118
    .line 119
    .line 120
    move-result v1

    .line 121
    if-eqz v1, :cond_7

    .line 122
    .line 123
    :cond_6
    :try_start_0
    iget-object v1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 124
    .line 125
    invoke-static {v1, v0, v5}, La/b;->a(Landroid/view/Surface;FI)V

    .line 126
    .line 127
    .line 128
    iget-object v1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 129
    .line 130
    iput-object v1, p0, Lcom/lituty/megacraftpe/m;->g:Landroid/view/Surface;

    .line 131
    .line 132
    iput v0, p0, Lcom/lituty/megacraftpe/m;->h:F
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    .line 134
    :catch_0
    :cond_7
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 135
    .line 136
    .line 137
    return-void
.end method

.method c(Landroid/view/Surface;)V
    .locals 1

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    const/4 p1, 0x0

    .line 6
    iput-object p1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 7
    .line 8
    iput-object p1, p0, Lcom/lituty/megacraftpe/m;->g:Landroid/view/Surface;

    .line 9
    .line 10
    const/high16 p1, 0x7fc00000    # Float.NaN

    .line 11
    .line 12
    iput p1, p0, Lcom/lituty/megacraftpe/m;->h:F

    .line 13
    .line 14
    :cond_0
    return-void
.end method

.method f(Z)V
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 2
    .line 3
    if-ne v0, p1, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    iput-boolean p1, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 7
    .line 8
    iget-object v0, p0, Lcom/lituty/megacraftpe/m;->b:Landroid/hardware/display/DisplayManager;

    .line 9
    .line 10
    if-eqz v0, :cond_2

    .line 11
    .line 12
    if-eqz p1, :cond_1

    .line 13
    .line 14
    const/4 p1, 0x0

    .line 15
    invoke-virtual {v0, p0, p1}, Landroid/hardware/display/DisplayManager;->registerDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;Landroid/os/Handler;)V

    .line 16
    .line 17
    .line 18
    goto :goto_0

    .line 19
    :cond_1
    invoke-virtual {v0, p0}, Landroid/hardware/display/DisplayManager;->unregisterDisplayListener(Landroid/hardware/display/DisplayManager$DisplayListener;)V

    .line 20
    .line 21
    .line 22
    :cond_2
    :goto_0
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 23
    .line 24
    if-eqz p1, :cond_3

    .line 25
    .line 26
    iget p1, p0, Lcom/lituty/megacraftpe/m;->e:I

    .line 27
    .line 28
    invoke-virtual {p0, p1}, Lcom/lituty/megacraftpe/m;->h(I)V

    .line 29
    .line 30
    .line 31
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/m;->a()V

    .line 32
    .line 33
    .line 34
    goto :goto_1

    .line 35
    :cond_3
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 36
    .line 37
    .line 38
    :goto_1
    return-void
.end method

.method g(Landroid/view/Surface;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/m;->d:Landroid/view/Surface;

    .line 2
    .line 3
    invoke-virtual {p0}, Lcom/lituty/megacraftpe/m;->a()V

    .line 4
    .line 5
    .line 6
    return-void
.end method

.method h(I)V
    .locals 18

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    invoke-direct/range {p0 .. p0}, Lcom/lituty/megacraftpe/m;->d()Landroid/view/Display;

    .line 4
    .line 5
    .line 6
    move-result-object v1

    .line 7
    if-eqz v1, :cond_7

    .line 8
    .line 9
    invoke-virtual {v1}, Landroid/view/Display;->getRefreshRate()F

    .line 10
    .line 11
    .line 12
    move-result v2

    .line 13
    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    .line 14
    .line 15
    .line 16
    move-result v2

    .line 17
    const/16 v3, 0x14

    .line 18
    .line 19
    if-lt v2, v3, :cond_0

    .line 20
    .line 21
    const/16 v3, 0x1f4

    .line 22
    .line 23
    if-le v2, v3, :cond_1

    .line 24
    .line 25
    :cond_0
    const/16 v2, 0x3c

    .line 26
    .line 27
    :cond_1
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 28
    .line 29
    const/16 v4, 0x17

    .line 30
    .line 31
    if-lt v3, v4, :cond_8

    .line 32
    .line 33
    invoke-static {v1}, La/a;->a(Landroid/view/Display;)Landroid/view/Display$Mode;

    .line 34
    .line 35
    .line 36
    move-result-object v3

    .line 37
    invoke-static {v1}, La/c;->a(Landroid/view/Display;)[Landroid/view/Display$Mode;

    .line 38
    .line 39
    .line 40
    move-result-object v1

    .line 41
    array-length v4, v1

    .line 42
    const/4 v5, 0x0

    .line 43
    const/4 v6, 0x0

    .line 44
    :goto_0
    if-ge v5, v4, :cond_8

    .line 45
    .line 46
    aget-object v7, v1, v5

    .line 47
    .line 48
    invoke-static {v7}, La/d;->a(Landroid/view/Display$Mode;)F

    .line 49
    .line 50
    .line 51
    move-result v8

    .line 52
    invoke-static {v7}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 53
    .line 54
    .line 55
    move-result v9

    .line 56
    invoke-static {v3}, La/e;->a(Landroid/view/Display$Mode;)I

    .line 57
    .line 58
    .line 59
    move-result v10

    .line 60
    if-ne v9, v10, :cond_2

    .line 61
    .line 62
    invoke-static {v7}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 63
    .line 64
    .line 65
    move-result v7

    .line 66
    invoke-static {v3}, La/f;->a(Landroid/view/Display$Mode;)I

    .line 67
    .line 68
    .line 69
    move-result v9

    .line 70
    if-ne v7, v9, :cond_2

    .line 71
    .line 72
    invoke-static {v8}, Ljava/lang/Float;->isNaN(F)Z

    .line 73
    .line 74
    .line 75
    move-result v7

    .line 76
    if-nez v7, :cond_2

    .line 77
    .line 78
    invoke-static {v8}, Ljava/lang/Float;->isInfinite(F)Z

    .line 79
    .line 80
    .line 81
    move-result v7

    .line 82
    if-nez v7, :cond_2

    .line 83
    .line 84
    const/high16 v7, 0x41a00000    # 20.0f

    .line 85
    .line 86
    cmpg-float v7, v8, v7

    .line 87
    .line 88
    if-ltz v7, :cond_2

    .line 89
    .line 90
    const/high16 v7, 0x43fa0000    # 500.0f

    .line 91
    .line 92
    cmpl-float v7, v8, v7

    .line 93
    .line 94
    if-lez v7, :cond_3

    .line 95
    .line 96
    :cond_2
    move/from16 v8, p1

    .line 97
    .line 98
    move-object v15, v3

    .line 99
    move/from16 v16, v4

    .line 100
    .line 101
    goto :goto_2

    .line 102
    :cond_3
    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    .line 103
    .line 104
    .line 105
    move-result v7

    .line 106
    move/from16 v8, p1

    .line 107
    .line 108
    if-eqz v6, :cond_4

    .line 109
    .line 110
    int-to-long v9, v8

    .line 111
    int-to-long v11, v7

    .line 112
    sub-long v11, v9, v11

    .line 113
    .line 114
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    .line 115
    .line 116
    .line 117
    move-result-wide v13

    .line 118
    move-object v15, v3

    .line 119
    move/from16 v16, v4

    .line 120
    .line 121
    int-to-long v3, v2

    .line 122
    sub-long/2addr v9, v3

    .line 123
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    .line 124
    .line 125
    .line 126
    move-result-wide v3

    .line 127
    cmp-long v17, v13, v3

    .line 128
    .line 129
    if-ltz v17, :cond_5

    .line 130
    .line 131
    invoke-static {v11, v12}, Ljava/lang/Math;->abs(J)J

    .line 132
    .line 133
    .line 134
    move-result-wide v3

    .line 135
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    .line 136
    .line 137
    .line 138
    move-result-wide v9

    .line 139
    cmp-long v11, v3, v9

    .line 140
    .line 141
    if-nez v11, :cond_6

    .line 142
    .line 143
    if-le v7, v2, :cond_6

    .line 144
    .line 145
    goto :goto_1

    .line 146
    :cond_4
    move-object v15, v3

    .line 147
    move/from16 v16, v4

    .line 148
    .line 149
    :cond_5
    :goto_1
    const/4 v2, 0x1

    .line 150
    move v2, v7

    .line 151
    const/4 v6, 0x1

    .line 152
    :cond_6
    :goto_2
    add-int/lit8 v5, v5, 0x1

    .line 153
    .line 154
    move-object v3, v15

    .line 155
    move/from16 v4, v16

    .line 156
    .line 157
    goto :goto_0

    .line 158
    :cond_7
    move/from16 v8, p1

    .line 159
    .line 160
    move v2, v8

    .line 161
    :cond_8
    iget v1, v0, Lcom/lituty/megacraftpe/m;->e:I

    .line 162
    .line 163
    if-eq v1, v2, :cond_9

    .line 164
    .line 165
    iput v2, v0, Lcom/lituty/megacraftpe/m;->e:I

    .line 166
    .line 167
    invoke-virtual/range {p0 .. p0}, Lcom/lituty/megacraftpe/m;->a()V

    .line 168
    .line 169
    .line 170
    :cond_9
    return-void
.end method

.method public onDisplayAdded(I)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public onDisplayChanged(I)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method

.method public onDisplayRemoved(I)V
    .locals 0

    .line 1
    iget-boolean p1, p0, Lcom/lituty/megacraftpe/m;->f:Z

    .line 2
    .line 3
    if-eqz p1, :cond_0

    .line 4
    .line 5
    invoke-direct {p0}, Lcom/lituty/megacraftpe/m;->e()V

    .line 6
    .line 7
    .line 8
    :cond_0
    return-void
.end method
