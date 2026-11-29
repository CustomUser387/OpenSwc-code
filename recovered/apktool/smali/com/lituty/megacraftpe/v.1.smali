.class final enum Lcom/lituty/megacraftpe/v;
.super Ljava/lang/Enum;
.source "Source"


# static fields
.field public static final enum a:Lcom/lituty/megacraftpe/v;

.field public static final enum b:Lcom/lituty/megacraftpe/v;

.field private static final synthetic c:[Lcom/lituty/megacraftpe/v;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1
    new-instance v0, Lcom/lituty/megacraftpe/v;

    .line 2
    .line 3
    const-string v1, "SHOW"

    .line 4
    .line 5
    const/4 v2, 0x0

    .line 6
    invoke-direct {v0, v1, v2}, Lcom/lituty/megacraftpe/v;-><init>(Ljava/lang/String;I)V

    .line 7
    .line 8
    .line 9
    sput-object v0, Lcom/lituty/megacraftpe/v;->a:Lcom/lituty/megacraftpe/v;

    .line 10
    .line 11
    new-instance v0, Lcom/lituty/megacraftpe/v;

    .line 12
    .line 13
    const-string v1, "PICK"

    .line 14
    .line 15
    const/4 v2, 0x1

    .line 16
    invoke-direct {v0, v1, v2}, Lcom/lituty/megacraftpe/v;-><init>(Ljava/lang/String;I)V

    .line 17
    .line 18
    .line 19
    sput-object v0, Lcom/lituty/megacraftpe/v;->b:Lcom/lituty/megacraftpe/v;

    .line 20
    .line 21
    invoke-static {}, Lcom/lituty/megacraftpe/v;->a()[Lcom/lituty/megacraftpe/v;

    .line 22
    .line 23
    .line 24
    move-result-object v0

    .line 25
    sput-object v0, Lcom/lituty/megacraftpe/v;->c:[Lcom/lituty/megacraftpe/v;

    .line 26
    .line 27
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    .line 2
    .line 3
    .line 4
    return-void
.end method

.method private static synthetic a()[Lcom/lituty/megacraftpe/v;
    .locals 3

    .line 1
    const/4 v0, 0x2

    .line 2
    new-array v0, v0, [Lcom/lituty/megacraftpe/v;

    .line 3
    .line 4
    sget-object v1, Lcom/lituty/megacraftpe/v;->a:Lcom/lituty/megacraftpe/v;

    .line 5
    .line 6
    const/4 v2, 0x0

    .line 7
    aput-object v1, v0, v2

    .line 8
    .line 9
    sget-object v1, Lcom/lituty/megacraftpe/v;->b:Lcom/lituty/megacraftpe/v;

    .line 10
    .line 11
    const/4 v2, 0x1

    .line 12
    aput-object v1, v0, v2

    .line 13
    .line 14
    return-object v0
.end method
