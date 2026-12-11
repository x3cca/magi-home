.class public final Ljp/co/evangelion/evaweather/g;
.super Ljava/lang/Object;


# instance fields
.field private a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljp/co/evangelion/evaweather/g;->a:Landroid/content/Context;

    return-void
.end method

.method private b(I)Ljp/co/evangelion/evaweather/e;
    .registers 10

    new-instance v0, Ljp/co/evangelion/evaweather/e;

    iget-object v1, p0, Ljp/co/evangelion/evaweather/g;->a:Landroid/content/Context;

    invoke-direct {v0, v1}, Ljp/co/evangelion/evaweather/e;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->o()V

    invoke-static {p1}, Ljp/co/evangelion/evaweather/g;->c(I)[B

    move-result-object v1

    if-eqz v1, :cond_8a

    :try_start_10
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v2

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-virtual {v2, v3}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/InputStream;)Lorg/w3c/dom/Document;

    move-result-object v1

    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v2

    invoke-virtual {v2}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v2

    const-string v3, "/weather/weatherdata[@type=\"today\"]/weather/text()"

    invoke-interface {v2, v3, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "/weather/weatherdata[@type=\"tomorrow\"]/weather/text()"

    invoke-interface {v2, v4, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "/weather/weatherdata[@type=\"weekly1\"]/weather/text()"

    invoke-interface {v2, v5, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "/weather/weatherdata[@type=\"weekly2\"]/weather/text()"

    invoke-interface {v2, v6, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "/weather/point/text()"

    invoke-interface {v2, v7, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Ljp/co/evangelion/evaweather/e;->a:Ljava/lang/String;

    const-string v7, "/weather/update/text()"

    invoke-interface {v2, v7, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v0, Ljp/co/evangelion/evaweather/e;->b:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljp/co/evangelion/evaweather/e;->a(Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Ljp/co/evangelion/evaweather/e;->b(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljp/co/evangelion/evaweather/e;->c(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljp/co/evangelion/evaweather/e;->d(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljp/co/evangelion/evaweather/e;->e(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljp/co/evangelion/evaweather/e;->f(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljp/co/evangelion/evaweather/e;->g(Ljava/lang/String;)V

    invoke-virtual {v0, v6}, Ljp/co/evangelion/evaweather/e;->h(Ljava/lang/String;)V

    const-string v3, "/weather/weatherdata[@type=\"today\"]/temphi/text()"

    invoke-interface {v2, v3, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ljp/co/evangelion/evaweather/e;->f:Ljava/lang/String;

    const-string v3, "/weather/weatherdata[@type=\"today\"]/templo/text()"

    invoke-interface {v2, v3, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ljp/co/evangelion/evaweather/e;->g:Ljava/lang/String;

    const-string v3, "/weather/weatherdata[@type=\"today\"]/wind/text()"

    invoke-interface {v2, v3, v1}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/evaweather/e;->e:Ljava/lang/String;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, v0, Ljp/co/evangelion/evaweather/e;->s:J

    const/4 v1, 0x1

    iput-boolean v1, v0, Ljp/co/evangelion/evaweather/e;->r:Z
    :try_end_8a
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_8a} :catch_8b

    :cond_8a
    :goto_8a
    return-object v0

    :catch_8b
    move-exception v1

    goto :goto_8a
.end method

.method private static c(I)[B
    .registers 9

    const/4 v1, 0x0

    const/16 v0, 0x400

    new-array v4, v0, [B

    :try_start_5
    new-instance v0, Ljava/net/URL;

    const-string v2, "http://evawdt.otenki.co.jp/getdata.php"

    invoke-direct {v0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v0

    check-cast v0, Ljava/net/HttpURLConnection;
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_12} :catch_b2
    .catchall {:try_start_5 .. :try_end_12} :catchall_89

    :try_start_12
    const-string v2, "POST"

    invoke-virtual {v0, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/net/URLConnection;->setDoOutput(Z)V

    new-instance v2, Ljava/io/PrintWriter;

    invoke-virtual {v0}, Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/PrintWriter;-><init>(Ljava/io/OutputStream;)V

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "APID=SH06DNERV_WEATHER&AREA="

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/PrintWriter;->close()V

    invoke-virtual {v0}, Ljava/net/URLConnection;->connect()V

    invoke-virtual {v0}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_12 .. :try_end_43} :catch_b7
    .catchall {:try_start_12 .. :try_end_43} :catchall_a1

    move-result-object v3

    :try_start_44
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_49
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_49} :catch_bc
    .catchall {:try_start_44 .. :try_end_49} :catchall_a7

    :goto_49
    :try_start_49
    invoke-virtual {v3, v4}, Ljava/io/InputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_6a

    const/4 v6, 0x0

    invoke-virtual {v2, v4, v6, v5}, Ljava/io/ByteArrayOutputStream;->write([BII)V
    :try_end_53
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_53} :catch_54
    .catchall {:try_start_49 .. :try_end_53} :catchall_ac

    goto :goto_49

    :catch_54
    move-exception v4

    move-object v7, v2

    move-object v2, v3

    move-object v3, v0

    move-object v0, v7

    :goto_59
    if-eqz v3, :cond_5e

    :try_start_5b
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5e
    if-eqz v2, :cond_63

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_63
    if-eqz v0, :cond_68

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_68
    .catch Ljava/lang/Exception; {:try_start_5b .. :try_end_68} :catch_83

    :cond_68
    move-object v0, v1

    :goto_69
    return-object v0

    :cond_6a
    :try_start_6a
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_6d} :catch_54
    .catchall {:try_start_6a .. :try_end_6d} :catchall_ac

    move-result-object v1

    if-eqz v0, :cond_73

    :try_start_70
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_73
    if-eqz v3, :cond_78

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_78
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_70 .. :try_end_7b} :catch_7d

    move-object v0, v1

    goto :goto_69

    :catch_7d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v0, v1

    goto :goto_69

    :catch_83
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move-object v0, v1

    goto :goto_69

    :catchall_89
    move-exception v0

    move-object v3, v1

    move-object v2, v1

    :goto_8c
    if-eqz v2, :cond_91

    :try_start_8e
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_91
    if-eqz v3, :cond_96

    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    :cond_96
    if-eqz v1, :cond_9b

    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_8e .. :try_end_9b} :catch_9c

    :cond_9b
    :goto_9b
    throw v0

    :catch_9c
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_9b

    :catchall_a1
    move-exception v2

    move-object v3, v1

    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    goto :goto_8c

    :catchall_a7
    move-exception v2

    move-object v7, v2

    move-object v2, v0

    move-object v0, v7

    goto :goto_8c

    :catchall_ac
    move-exception v1

    move-object v7, v1

    move-object v1, v2

    move-object v2, v0

    move-object v0, v7

    goto :goto_8c

    :catch_b2
    move-exception v0

    move-object v0, v1

    move-object v2, v1

    move-object v3, v1

    goto :goto_59

    :catch_b7
    move-exception v2

    move-object v2, v1

    move-object v3, v0

    move-object v0, v1

    goto :goto_59

    :catch_bc
    move-exception v2

    move-object v2, v3

    move-object v3, v0

    move-object v0, v1

    goto :goto_59
.end method


# virtual methods
.method public final a(I)Ljp/co/evangelion/evaweather/e;
    .registers 3

    invoke-direct {p0, p1}, Ljp/co/evangelion/evaweather/g;->b(I)Ljp/co/evangelion/evaweather/e;

    move-result-object v0

    return-object v0
.end method
