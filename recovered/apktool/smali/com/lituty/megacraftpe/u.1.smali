.class Lcom/lituty/megacraftpe/u;
.super Ljava/lang/Object;
.source "Source"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/lituty/megacraftpe/x;


# direct methods
.method constructor <init>(Lcom/lituty/megacraftpe/x;)V
    .locals 0

    .line 1
    iput-object p1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 2
    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 4
    .line 5
    .line 6
    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 1
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 2
    .line 3
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->b(Lcom/lituty/megacraftpe/x;)Ljava/lang/Runnable;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    if-eq v0, p0, :cond_0

    .line 8
    .line 9
    return-void

    .line 10
    :cond_0
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 11
    .line 12
    const/4 v1, 0x0

    .line 13
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/x;->c(Lcom/lituty/megacraftpe/x;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    .line 14
    .line 15
    .line 16
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 17
    .line 18
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->d(Lcom/lituty/megacraftpe/x;)Z

    .line 19
    .line 20
    .line 21
    move-result v0

    .line 22
    if-nez v0, :cond_1

    .line 23
    .line 24
    return-void

    .line 25
    :cond_1
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 26
    .line 27
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 28
    .line 29
    .line 30
    move-result-object v0

    .line 31
    invoke-virtual {v0}, Landroid/view/View;->hasFocus()Z

    .line 32
    .line 33
    .line 34
    move-result v0

    .line 35
    if-nez v0, :cond_3

    .line 36
    .line 37
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 38
    .line 39
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 44
    .line 45
    .line 46
    move-result v0

    .line 47
    if-eqz v0, :cond_2

    .line 48
    .line 49
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 50
    .line 51
    invoke-virtual {v0}, Lcom/lituty/megacraftpe/x;->q()V

    .line 52
    .line 53
    .line 54
    :cond_2
    return-void

    .line 55
    :cond_3
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 56
    .line 57
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->f(Lcom/lituty/megacraftpe/x;)Lcom/lituty/megacraftpe/v;

    .line 58
    .line 59
    .line 60
    move-result-object v0

    .line 61
    iget-object v2, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 62
    .line 63
    invoke-static {v2, v1}, Lcom/lituty/megacraftpe/x;->g(Lcom/lituty/megacraftpe/x;Lcom/lituty/megacraftpe/v;)Lcom/lituty/megacraftpe/v;

    .line 64
    .line 65
    .line 66
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 67
    .line 68
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->h(Lcom/lituty/megacraftpe/x;)Ljava/lang/Runnable;

    .line 69
    .line 70
    .line 71
    move-result-object v1

    .line 72
    invoke-interface {v1}, Ljava/lang/Runnable;->run()V

    .line 73
    .line 74
    .line 75
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 76
    .line 77
    .line 78
    move-result-wide v1

    .line 79
    const-wide/16 v3, 0x190

    .line 80
    .line 81
    add-long/2addr v1, v3

    .line 82
    sget-object v3, Lcom/lituty/megacraftpe/v;->b:Lcom/lituty/megacraftpe/v;

    .line 83
    .line 84
    if-ne v0, v3, :cond_4

    .line 85
    .line 86
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 87
    .line 88
    invoke-static {v0, v1, v2}, Lcom/lituty/megacraftpe/x;->j(Lcom/lituty/megacraftpe/x;J)J

    .line 89
    .line 90
    .line 91
    move-result-wide v1

    .line 92
    invoke-static {v0, v1, v2}, Lcom/lituty/megacraftpe/x;->i(Lcom/lituty/megacraftpe/x;J)J

    .line 93
    .line 94
    .line 95
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 96
    .line 97
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 98
    .line 99
    .line 100
    move-result-object v0

    .line 101
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 102
    .line 103
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 104
    .line 105
    .line 106
    move-result-object v1

    .line 107
    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    .line 108
    .line 109
    .line 110
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 111
    .line 112
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 113
    .line 114
    .line 115
    move-result-object v0

    .line 116
    invoke-virtual {v0}, Landroid/view/inputmethod/InputMethodManager;->showInputMethodPicker()V

    .line 117
    .line 118
    .line 119
    return-void

    .line 120
    :cond_4
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 121
    .line 122
    invoke-static {v0, v1, v2}, Lcom/lituty/megacraftpe/x;->j(Lcom/lituty/megacraftpe/x;J)J

    .line 123
    .line 124
    .line 125
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 126
    .line 127
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 128
    .line 129
    .line 130
    move-result-object v0

    .line 131
    if-eqz v0, :cond_6

    .line 132
    .line 133
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 134
    .line 135
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 136
    .line 137
    .line 138
    move-result-object v0

    .line 139
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 140
    .line 141
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 142
    .line 143
    .line 144
    move-result-object v1

    .line 145
    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->isActive(Landroid/view/View;)Z

    .line 146
    .line 147
    .line 148
    move-result v0

    .line 149
    if-nez v0, :cond_5

    .line 150
    .line 151
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 152
    .line 153
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 154
    .line 155
    .line 156
    move-result-object v0

    .line 157
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 158
    .line 159
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 160
    .line 161
    .line 162
    move-result-object v1

    .line 163
    invoke-virtual {v0, v1}, Landroid/view/inputmethod/InputMethodManager;->restartInput(Landroid/view/View;)V

    .line 164
    .line 165
    .line 166
    :cond_5
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 167
    .line 168
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->k(Lcom/lituty/megacraftpe/x;)Landroid/view/inputmethod/InputMethodManager;

    .line 169
    .line 170
    .line 171
    move-result-object v0

    .line 172
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 173
    .line 174
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 175
    .line 176
    .line 177
    move-result-object v1

    .line 178
    const/4 v2, 0x0

    .line 179
    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 180
    .line 181
    .line 182
    move-result v0

    .line 183
    if-eqz v0, :cond_6

    .line 184
    .line 185
    return-void

    .line 186
    :cond_6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    .line 187
    .line 188
    const/16 v1, 0x1e

    .line 189
    .line 190
    if-lt v0, v1, :cond_7

    .line 191
    .line 192
    iget-object v0, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 193
    .line 194
    invoke-static {v0}, Lcom/lituty/megacraftpe/x;->l(Lcom/lituty/megacraftpe/x;)Landroid/view/Window;

    .line 195
    .line 196
    .line 197
    move-result-object v0

    .line 198
    iget-object v1, p0, Lcom/lituty/megacraftpe/u;->a:Lcom/lituty/megacraftpe/x;

    .line 199
    .line 200
    invoke-static {v1}, Lcom/lituty/megacraftpe/x;->e(Lcom/lituty/megacraftpe/x;)Landroid/widget/EditText;

    .line 201
    .line 202
    .line 203
    move-result-object v1

    .line 204
    invoke-static {v0, v1}, Lcom/lituty/megacraftpe/w;->a(Landroid/view/Window;Landroid/widget/EditText;)V

    .line 205
    .line 206
    .line 207
    :cond_7
    return-void
.end method
