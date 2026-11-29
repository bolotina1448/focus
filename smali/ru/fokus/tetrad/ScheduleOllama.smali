.class final Lru/fokus/tetrad/ScheduleOllama;
.super Ljava/lang/Object;
.source "ScheduleOllama.java"


# static fields
.field private static final DEFAULT_MODEL:Ljava/lang/String; = "qwen3-vl:4b-instruct"

.field private static final ENABLED:Ljava/lang/String; = "scheduleOllamaEnabled"

.field private static final INVALID_ADDRESS:Ljava/lang/String; = "\u0412\u0432\u0435\u0434\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 IPv4-\u0430\u0434\u0440\u0435\u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 http://192.168.1.10:11434."

.field private static final MODEL:Ljava/lang/String; = "scheduleOllamaModel"

.field private static final SERVER:Ljava/lang/String; = "scheduleOllamaServer"


# instance fields
.field private final context:Landroid/content/Context;

.field private final local:Z

.field private final model:Ljava/lang/String;

.field private final server:Ljava/lang/String;

.field private final store:Lru/fokus/tetrad/Store;


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/fokus/tetrad/Store;)V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    iput-object p1, p0, Lru/fokus/tetrad/ScheduleOllama;->context:Landroid/content/Context;

    .line 49
    iput-object p2, p0, Lru/fokus/tetrad/ScheduleOllama;->store:Lru/fokus/tetrad/Store;

    .line 51
    invoke-virtual {p2}, Lru/fokus/tetrad/Store;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p1

    .line 52
    sget-object p2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const-string v0, "scheduleOllamaEnabled"

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result p2

    iput-boolean p2, p0, Lru/fokus/tetrad/ScheduleOllama;->local:Z

    .line 53
    const-string p2, "scheduleOllamaServer"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Lru/fokus/tetrad/ScheduleOllama;->server:Ljava/lang/String;

    .line 54
    const-string p2, "scheduleOllamaModel"

    invoke-interface {p1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 55
    if-nez p1, :cond_0

    const-string p1, "qwen3-vl:4b-instruct"

    :cond_0
    iput-object p1, p0, Lru/fokus/tetrad/ScheduleOllama;->model:Ljava/lang/String;

    .line 56
    return-void
.end method

.method private static chat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;I)Ljava/lang/String;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/fokus/tetrad/AiClient$AiException;
        }
    .end annotation

    .line 198
    move-object/from16 v0, p2

    :try_start_0
    invoke-static/range {p0 .. p0}, Lru/fokus/tetrad/ScheduleOllama;->endpoint(Ljava/lang/String;)Ljava/net/InetSocketAddress;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_4

    .line 199
    nop

    .line 203
    :try_start_1
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V
    :try_end_1
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    .line 204
    const-string v3, "role"

    const-string v4, "content"

    if-eqz v0, :cond_0

    :try_start_2
    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    .line 205
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "system"

    invoke-virtual {v5, v3, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v5, v4, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 207
    :cond_0
    const/4 v0, 0x0

    move v5, v0

    :goto_0
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v6

    if-lt v5, v6, :cond_2

    .line 224
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "num_ctx"

    const/16 v6, 0x2000

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    .line 225
    const-string v5, "num_predict"

    move/from16 v6, p5

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "temperature"

    invoke-virtual {v3, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object v3

    .line 224
    nop

    .line 226
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "model"

    move-object/from16 v7, p1

    invoke-virtual {v5, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v6, "messages"

    invoke-virtual {v5, v6, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 227
    const-string v5, "stream"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v0

    const-string v2, "options"

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 226
    nop

    .line 228
    invoke-static {v1, v0}, Lru/fokus/tetrad/ScheduleOllama;->post(Ljava/net/InetSocketAddress;[B)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "message"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 229
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    .line 232
    return-object v0

    .line 230
    :cond_1
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    const-string v1, "Ollama \u0432\u0435\u0440\u043d\u0443\u043b\u0430 \u043f\u0443\u0441\u0442\u043e\u0439 \u043e\u0442\u0432\u0435\u0442. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u043c\u043e\u0434\u0435\u043b\u044c."

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 208
    :cond_2
    move-object/from16 v7, p1

    move/from16 v6, p5

    move-object/from16 v8, p3

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, [Ljava/lang/String;

    .line 209
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V

    aget-object v11, v9, v0

    invoke-virtual {v10, v3, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v10

    const/4 v11, 0x1

    aget-object v9, v9, v11

    invoke-virtual {v10, v4, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    .line 210
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v10

    sub-int/2addr v10, v11

    if-ne v5, v10, :cond_6

    if-eqz p4, :cond_6

    invoke-interface/range {p4 .. p4}, Ljava/util/List;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_6

    .line 211
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10}, Lorg/json/JSONArray;-><init>()V

    .line 212
    invoke-interface/range {p4 .. p4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-nez v12, :cond_3

    .line 220
    const-string v11, "images"

    invoke-virtual {v9, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    .line 212
    :cond_3
    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/io/File;
    :try_end_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_3
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_1

    .line 213
    const/4 v13, 0x0

    :try_start_3
    new-instance v14, Ljava/io/FileInputStream;

    invoke-direct {v14, v12}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 214
    const/high16 v12, 0x1000000

    :try_start_4
    invoke-static {v14, v12}, Lru/fokus/tetrad/ScheduleOllama;->readBytes(Ljava/io/InputStream;I)[B

    move-result-object v12

    .line 215
    nop

    .line 214
    const/4 v15, 0x2

    invoke-static {v12, v15}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 216
    :try_start_5
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object v13, v0

    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    throw v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :catchall_1
    move-exception v0

    if-eqz v13, :cond_4

    if-eq v13, v0, :cond_5

    :try_start_6
    invoke-virtual {v13, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    goto :goto_2

    :cond_4
    move-object v13, v0

    :cond_5
    :goto_2
    throw v13
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_6 .. :try_end_6} :catch_3
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_1

    :catch_0
    move-exception v0

    .line 217
    :try_start_7
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0444\u043e\u0442\u043e \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f."

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 222
    :cond_6
    :goto_3
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
    :try_end_7
    .catch Ljava/net/SocketTimeoutException; {:try_start_7 .. :try_end_7} :catch_3
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_2
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_1

    .line 207
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    .line 237
    :catch_1
    move-exception v0

    .line 238
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    const-string v1, "Ollama \u0432\u0435\u0440\u043d\u0443\u043b\u0430 \u043d\u0435\u043f\u043e\u043d\u044f\u0442\u043d\u044b\u0439 \u043e\u0442\u0432\u0435\u0442. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0430\u0434\u0440\u0435\u0441 \u0438 \u0432\u0435\u0440\u0441\u0438\u044e Ollama."

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 235
    :catch_2
    move-exception v0

    .line 236
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 Ollama. \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0430\u0434\u0440\u0435\u0441, \u0437\u0430\u043f\u0443\u0441\u043a Ollama \u0438 Wi-Fi."

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 233
    :catch_3
    move-exception v0

    .line 234
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    const-string v1, "Ollama \u0441\u043b\u0438\u0448\u043a\u043e\u043c \u0434\u043e\u043b\u0433\u043e \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439 \u043c\u043e\u0434\u0435\u043b\u044c \u043c\u0435\u043d\u044c\u0448\u0435\u0433\u043e \u0440\u0430\u0437\u043c\u0435\u0440\u0430."

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 199
    :catch_4
    move-exception v0

    move-object v1, v0

    .line 200
    new-instance v0, Lru/fokus/tetrad/AiClient$AiException;

    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static endpoint(Ljava/lang/String;)Ljava/net/InetSocketAddress;
    .locals 9

    .line 161
    const-string v0, "\u0412\u0432\u0435\u0434\u0438 \u043b\u043e\u043a\u0430\u043b\u044c\u043d\u044b\u0439 IPv4-\u0430\u0434\u0440\u0435\u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 http://192.168.1.10:11434."

    if-nez p0, :cond_0

    :try_start_0
    const-string p0, ""

    goto :goto_0

    .line 188
    :catch_0
    move-exception p0

    goto/16 :goto_3

    :catch_1
    move-exception p0

    goto/16 :goto_3

    .line 161
    :cond_0
    :goto_0
    invoke-static {p0}, Ljava/net/URI;->create(Ljava/lang/String;)Ljava/net/URI;

    move-result-object p0

    .line 162
    invoke-virtual {p0}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object v1

    .line 163
    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    const/16 v2, 0x2caa

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/net/URI;->getPort()I

    move-result v2

    .line 164
    :goto_1
    const-string v3, "http"

    invoke-virtual {p0}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    if-eqz v1, :cond_7

    .line 165
    const-string v3, "[0-9]{1,3}(\\.[0-9]{1,3}){3}"

    invoke-virtual {v1, v3}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 166
    invoke-virtual {p0}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    invoke-virtual {p0}, Ljava/net/URI;->getRawQuery()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    .line 167
    invoke-virtual {p0}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_7

    const/4 v3, 0x1

    if-lt v2, v3, :cond_7

    const v4, 0xffff

    if-gt v2, v4, :cond_7

    .line 168
    invoke-virtual {p0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2

    const-string v4, "/"

    invoke-virtual {p0}, Ljava/net/URI;->getRawPath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    .line 172
    :cond_2
    const-string p0, "\\."

    invoke-virtual {v1, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 173
    const/4 v1, 0x4

    new-array v1, v1, [B

    .line 174
    const/4 v4, 0x0

    move v5, v4

    :goto_2
    array-length v6, p0

    const/16 v7, 0xff

    if-lt v5, v6, :cond_5

    .line 182
    aget-byte p0, v1, v4

    and-int/2addr p0, v7

    .line 183
    aget-byte v3, v1, v3

    and-int/2addr v3, v7

    .line 184
    const/16 v4, 0xa

    if-eq p0, v4, :cond_4

    const/16 v4, 0x7f

    if-eq p0, v4, :cond_4

    const/16 v4, 0xac

    if-ne p0, v4, :cond_3

    const/16 v4, 0x10

    if-lt v3, v4, :cond_3

    const/16 v4, 0x1f

    if-le v3, v4, :cond_4

    .line 185
    :cond_3
    const/16 v4, 0xc0

    if-ne p0, v4, :cond_8

    const/16 p0, 0xa8

    if-ne v3, p0, :cond_8

    .line 186
    :cond_4
    new-instance p0, Ljava/net/InetSocketAddress;

    invoke-static {v1}, Ljava/net/InetAddress;->getByAddress([B)Ljava/net/InetAddress;

    move-result-object v1

    invoke-direct {p0, v1, v2}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    return-object p0

    .line 175
    :cond_5
    aget-object v6, p0, v5

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    .line 176
    if-gt v6, v7, :cond_6

    aget-object v7, p0, v5

    invoke-static {v6}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6

    .line 179
    int-to-byte v6, v6

    aput-byte v6, v1, v5

    .line 174
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 177
    :cond_6
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 169
    :cond_7
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 191
    :cond_8
    :goto_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static synthetic lambda$0(Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/TextView;Landroid/content/SharedPreferences;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    .line 104
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 105
    invoke-virtual {p1}, Landroid/widget/Switch;->isChecked()Z

    move-result p1

    .line 106
    if-eqz p1, :cond_0

    .line 108
    :try_start_0
    invoke-static {p0}, Lru/fokus/tetrad/ScheduleOllama;->endpoint(Ljava/lang/String;)Ljava/net/InetSocketAddress;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 109
    goto :goto_0

    :catch_0
    move-exception p0

    .line 110
    invoke-virtual {p0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object p0

    sget p1, Lru/fokus/tetrad/Ui;->RED:I

    invoke-static {p2, p0, p1}, Lru/fokus/tetrad/ScheduleOllama;->showStatus(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 111
    return-void

    .line 114
    :cond_0
    :goto_0
    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string p5, "scheduleOllamaEnabled"

    invoke-interface {p3, p5, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string p5, "scheduleOllamaServer"

    invoke-interface {p3, p5, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 115
    const-string p3, "scheduleOllamaModel"

    invoke-static {p4}, Lru/fokus/tetrad/ScheduleOllama;->modelName(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object p4

    invoke-interface {p0, p3, p4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 116
    if-eqz p1, :cond_1

    const-string p0, "Ollama \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u0434\u043b\u044f \u0444\u043e\u0442\u043e \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f."

    goto :goto_1

    .line 117
    :cond_1
    const-string p0, "\u0414\u043b\u044f \u0444\u043e\u0442\u043e \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0435\u0442\u0441\u044f \u0418\u0418, \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0432\u044b\u0448\u0435."

    :goto_1
    sget p1, Lru/fokus/tetrad/Ui;->OK:I

    .line 116
    invoke-static {p2, p0, p1}, Lru/fokus/tetrad/ScheduleOllama;->showStatus(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 118
    return-void
.end method

.method static synthetic lambda$1(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;Landroid/view/View;)V
    .locals 6

    .line 121
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    .line 122
    invoke-static {p1}, Lru/fokus/tetrad/ScheduleOllama;->modelName(Landroid/widget/EditText;)Ljava/lang/String;

    move-result-object v2

    .line 123
    const/4 p0, 0x0

    invoke-static {p2, p0}, Lru/fokus/tetrad/Ui;->setEnabled(Landroid/view/View;Z)V

    .line 124
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043c\u043e\u0434\u0435\u043b\u044c \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435\u2026"

    sget p1, Lru/fokus/tetrad/Ui;->MUTED:I

    invoke-static {p3, p0, p1}, Lru/fokus/tetrad/ScheduleOllama;->showStatus(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 125
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda3;

    move-object v0, p1

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda3;-><init>(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 144
    nop

    .line 125
    const-string p2, "ollama-test"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    .line 145
    return-void
.end method

.method static synthetic lambda$2(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 7

    .line 129
    :try_start_0
    const-string v0, "\u041e\u0442\u0432\u0435\u0442\u044c \u043e\u0434\u043d\u0438\u043c \u0441\u043b\u043e\u0432\u043e\u043c: \u0433\u043e\u0442\u043e\u0432\u043e"

    invoke-static {v0}, Lru/fokus/tetrad/AiClient;->one(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v6, 0x20

    const/4 v3, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lru/fokus/tetrad/ScheduleOllama;->chat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;I)Ljava/lang/String;

    .line 130
    const-string p0, "Ollama \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442. \u0427\u0442\u043e\u0431\u044b \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c \u0435\u0451 \u0434\u043b\u044f \u0444\u043e\u0442\u043e, \u0441\u043e\u0445\u0440\u0430\u043d\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438."
    :try_end_0
    .catch Lru/fokus/tetrad/AiClient$AiException; {:try_start_0 .. :try_end_0} :catch_0

    .line 131
    nop

    .line 132
    const/4 p1, 0x1

    move-object v4, p0

    move v5, p1

    goto :goto_0

    :catch_0
    move-exception p0

    .line 133
    invoke-virtual {p0}, Lru/fokus/tetrad/AiClient$AiException;->getMessage()Ljava/lang/String;

    move-result-object p0

    .line 134
    const/4 p1, 0x0

    move-object v4, p0

    move v5, p1

    .line 136
    :goto_0
    nop

    .line 137
    nop

    .line 138
    new-instance p0, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda0;

    move-object v0, p0

    move-object v1, p2

    move-object v2, p3

    move-object v3, p4

    invoke-direct/range {v0 .. v5}, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Z)V

    invoke-virtual {p2, p0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 144
    return-void
.end method

.method static synthetic lambda$3(Landroid/app/Activity;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Z)V
    .locals 0

    .line 139
    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_1

    .line 140
    const/4 p0, 0x1

    invoke-static {p1, p0}, Lru/fokus/tetrad/Ui;->setEnabled(Landroid/view/View;Z)V

    .line 141
    if-eqz p4, :cond_0

    sget p0, Lru/fokus/tetrad/Ui;->OK:I

    goto :goto_0

    :cond_0
    sget p0, Lru/fokus/tetrad/Ui;->RED:I

    :goto_0
    invoke-static {p2, p3, p0}, Lru/fokus/tetrad/ScheduleOllama;->showStatus(Landroid/widget/TextView;Ljava/lang/String;I)V

    .line 143
    :cond_1
    return-void
.end method

.method private static modelName(Landroid/widget/EditText;)Ljava/lang/String;
    .locals 1

    .line 150
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 151
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "qwen3-vl:4b-instruct"

    :cond_0
    return-object p0
.end method

.method private static post(Ljava/net/InetSocketAddress;[B)Lorg/json/JSONObject;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/json/JSONException;,
            Lru/fokus/tetrad/AiClient$AiException;
        }
    .end annotation

    .line 245
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/net/Socket;

    invoke-direct {v1}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 246
    const/16 v2, 0x1388

    :try_start_1
    invoke-virtual {v1, p0, v2}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 247
    const v2, 0x2bf20

    invoke-virtual {v1, v2}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 248
    invoke-virtual {v1}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v2

    .line 249
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "POST /api/chat HTTP/1.0\r\nHost: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getHostString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 250
    const-string v4, ":"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p0

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v3, "\r\nContent-Type: application/json\r\n"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 251
    const-string v3, "Accept: application/json\r\nContent-Length: "

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    array-length v3, p1

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 252
    const-string v3, "\r\nConnection: close\r\n\r\n"

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 249
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 253
    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/io/OutputStream;->write([B)V

    .line 254
    invoke-virtual {v2, p1}, Ljava/io/OutputStream;->write([B)V

    .line 255
    invoke-virtual {v2}, Ljava/io/OutputStream;->flush()V

    .line 257
    new-instance p0, Ljava/io/BufferedInputStream;

    invoke-virtual {v1}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 258
    invoke-static {p0}, Lru/fokus/tetrad/ScheduleOllama;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p1

    const-string v2, " "

    const/4 v3, 0x3

    invoke-virtual {p1, v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 259
    array-length v2, p1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_4

    const/4 v2, 0x0

    aget-object v3, p1, v2

    const-string v4, "HTTP/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x1

    aget-object v4, p1, v3

    const-string v5, "[0-9]{3}"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 262
    aget-object p1, p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 263
    nop

    .line 264
    nop

    :goto_0
    invoke-static {p0}, Lru/fokus/tetrad/ScheduleOllama;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 269
    const/16 v2, 0x194

    if-eq p1, v2, :cond_1

    .line 272
    const/16 v2, 0xc8

    if-ne p1, v2, :cond_0

    .line 275
    new-instance p1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    const/high16 v3, 0x100000

    invoke-static {p0, v3}, Lru/fokus/tetrad/ScheduleOllama;->readBytes(Ljava/io/InputStream;I)[B

    move-result-object p0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {p1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 276
    :try_start_2
    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 275
    return-object p1

    .line 273
    :cond_0
    :try_start_3
    new-instance p0, Lru/fokus/tetrad/AiClient$AiException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Ollama \u0432\u0435\u0440\u043d\u0443\u043b\u0430 \u043e\u0448\u0438\u0431\u043a\u0443 HTTP "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ". \u041f\u0440\u043e\u0432\u0435\u0440\u044c \u0435\u0451 \u0436\u0443\u0440\u043d\u0430\u043b \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435."

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 270
    :cond_1
    new-instance p0, Lru/fokus/tetrad/AiClient$AiException;

    const-string p1, "\u041c\u043e\u0434\u0435\u043b\u044c \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438 \u0435\u0451 \u0432 Ollama \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u044c \u0438\u043c\u044f \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    invoke-direct {p0, p1}, Lru/fokus/tetrad/AiClient$AiException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 265
    :cond_2
    add-int/2addr v2, v3

    const/16 v4, 0x40

    if-gt v2, v4, :cond_3

    goto :goto_0

    .line 266
    :cond_3
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Too many Ollama response headers"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 260
    :cond_4
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Invalid Ollama response"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 275
    :catchall_0
    move-exception p0

    move-object v0, p0

    .line 276
    :try_start_4
    invoke-virtual {v1}, Ljava/net/Socket;->close()V

    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :catchall_1
    move-exception p0

    if-eqz v0, :cond_6

    if-eq v0, p0, :cond_5

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    move-object p0, v0

    :cond_6
    throw p0
.end method

.method private static readBytes(Ljava/io/InputStream;I)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 295
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 296
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 298
    nop

    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_0

    .line 304
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 299
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    sub-int v3, p1, v3

    if-gt v2, v3, :cond_1

    .line 302
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 300
    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Ollama payload is too large"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 280
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 281
    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x2000

    if-ge v1, v2, :cond_2

    .line 282
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v2

    .line 283
    const/4 v3, -0x1

    if-eq v2, v3, :cond_1

    .line 286
    const/16 v3, 0xa

    if-ne v2, v3, :cond_0

    .line 287
    new-instance p0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {p0, v0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 289
    :cond_0
    invoke-virtual {v0, v2}, Ljava/io/ByteArrayOutputStream;->write(I)V

    .line 281
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 284
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    const-string v0, "Incomplete Ollama response"

    invoke-direct {p0, v0}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 291
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Ollama response header is too long"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static ready(Lru/fokus/tetrad/Store;)Z
    .locals 3

    .line 59
    invoke-virtual {p0}, Lru/fokus/tetrad/Store;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "scheduleOllamaEnabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/fokus/tetrad/Store;->aiReady()Z

    move-result p0

    if-nez p0, :cond_0

    return v2

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method static settingsCard(Landroid/app/Activity;Lru/fokus/tetrad/Store;)Landroid/view/View;
    .locals 12

    .line 71
    invoke-virtual {p1}, Lru/fokus/tetrad/Store;->prefs()Landroid/content/SharedPreferences;

    move-result-object v4

    .line 72
    invoke-static {p0}, Lru/fokus/tetrad/Ui;->card(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object p1

    .line 73
    const-string v0, "Ollama \u00b7 \u0444\u043e\u0442\u043e \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"

    invoke-static {p0, v0}, Lru/fokus/tetrad/Ui;->title(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    nop

    .line 75
    sget v0, Lru/fokus/tetrad/Ui;->MUTED:I

    sget-object v1, Lru/fokus/tetrad/Ui;->BODY:Landroid/graphics/Typeface;

    .line 74
    const-string v2, "\u0420\u0430\u0441\u043f\u043e\u0437\u043d\u0430\u0432\u0430\u043d\u0438\u0435 \u0444\u043e\u0442\u043e \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u0432 \u0434\u043e\u043c\u0430\u0448\u043d\u0435\u0439 \u0441\u0435\u0442\u0438. \u0414\u043b\u044f \u0434\u0440\u0443\u0433\u0438\u0445 \u0444\u0443\u043d\u043a\u0446\u0438\u0439 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0435\u0442\u0441\u044f \u0418\u0418, \u0432\u044b\u0431\u0440\u0430\u043d\u043d\u044b\u0439 \u0432\u044b\u0448\u0435."

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p0, v2, v3, v0, v1}, Lru/fokus/tetrad/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 77
    new-instance v2, Landroid/widget/Switch;

    invoke-direct {v2, p0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    .line 78
    const-string v0, "\u0418\u0441\u043f\u043e\u043b\u044c\u0437\u043e\u0432\u0430\u0442\u044c Ollama \u0434\u043b\u044f \u0440\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u044f"

    invoke-virtual {v2, v0}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    .line 79
    sget v0, Lru/fokus/tetrad/Ui;->FG:I

    invoke-virtual {v2, v0}, Landroid/widget/Switch;->setTextColor(I)V

    .line 80
    const-string v0, "scheduleOllamaEnabled"

    const/4 v1, 0x0

    invoke-interface {v4, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/Switch;->setChecked(Z)V

    .line 81
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 83
    const-string v0, "\u0410\u0434\u0440\u0435\u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430"

    invoke-static {p0, v0}, Lru/fokus/tetrad/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    const-string v0, "http://192.168.1.10:11434"

    invoke-static {p0, v0, v1}, Lru/fokus/tetrad/Ui;->edit(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v6

    .line 85
    const/16 v0, 0x11

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setInputType(I)V

    .line 86
    const/4 v0, 0x1

    invoke-virtual {v6, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 87
    const-string v5, "scheduleOllamaServer"

    const-string v7, ""

    invoke-interface {v4, v5, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 88
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {p1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    const-string v5, "\u041c\u043e\u0434\u0435\u043b\u044c \u0432 Ollama"

    invoke-static {p0, v5}, Lru/fokus/tetrad/Ui;->label(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {p1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 91
    const-string v5, "qwen3-vl:4b-instruct"

    invoke-static {p0, v5, v1}, Lru/fokus/tetrad/Ui;->edit(Landroid/content/Context;Ljava/lang/String;Z)Landroid/widget/EditText;

    move-result-object v8

    .line 92
    invoke-virtual {v8, v0}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 93
    const-string v9, "scheduleOllamaModel"

    invoke-interface {v4, v9, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 94
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {p1, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 96
    const-string v5, "\u0421\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 Ollama"

    invoke-static {p0, v5, v1, v1}, Lru/fokus/tetrad/Ui;->button(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v9

    .line 97
    const-string v5, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c Ollama"

    invoke-static {p0, v5, v0, v1}, Lru/fokus/tetrad/Ui;->button(Landroid/content/Context;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v11

    .line 98
    sget v0, Lru/fokus/tetrad/Ui;->MUTED:I

    sget-object v1, Lru/fokus/tetrad/Ui;->BODY:Landroid/graphics/Typeface;

    invoke-static {p0, v7, v3, v0, v1}, Lru/fokus/tetrad/Ui;->text(Landroid/content/Context;Ljava/lang/CharSequence;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 99
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    invoke-static {}, Lru/fokus/tetrad/Ui;->matchWrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v7, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda1;

    move-object v0, v7

    move-object v1, v6

    move-object v3, v10

    move-object v5, v8

    invoke-direct/range {v0 .. v5}, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda1;-><init>(Landroid/widget/EditText;Landroid/widget/Switch;Landroid/widget/TextView;Landroid/content/SharedPreferences;Landroid/widget/EditText;)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    new-instance v0, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda2;

    move-object v5, v0

    move-object v7, v8

    move-object v8, v11

    move-object v9, v10

    move-object v10, p0

    invoke-direct/range {v5 .. v10}, Lru/fokus/tetrad/ScheduleOllama$$ExternalSyntheticLambda2;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/app/Activity;)V

    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    return-object p1
.end method

.method private static showStatus(Landroid/widget/TextView;Ljava/lang/String;I)V
    .locals 0

    .line 155
    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 156
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 157
    return-void
.end method


# virtual methods
.method complete(Ljava/lang/String;Ljava/util/List;Ljava/util/List;I)Ljava/lang/String;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/fokus/tetrad/AiClient$AiException;
        }
    .end annotation

    .line 64
    iget-boolean v0, p0, Lru/fokus/tetrad/ScheduleOllama;->local:Z

    if-nez v0, :cond_0

    .line 65
    iget-object v1, p0, Lru/fokus/tetrad/ScheduleOllama;->context:Landroid/content/Context;

    iget-object v2, p0, Lru/fokus/tetrad/ScheduleOllama;->store:Lru/fokus/tetrad/Store;

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-static/range {v1 .. v6}, Lru/fokus/tetrad/AiClient;->complete(Landroid/content/Context;Lru/fokus/tetrad/Store;Ljava/lang/String;Ljava/util/List;Ljava/util/List;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 67
    :cond_0
    iget-object v0, p0, Lru/fokus/tetrad/ScheduleOllama;->server:Ljava/lang/String;

    iget-object v1, p0, Lru/fokus/tetrad/ScheduleOllama;->model:Ljava/lang/String;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lru/fokus/tetrad/ScheduleOllama;->chat(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
