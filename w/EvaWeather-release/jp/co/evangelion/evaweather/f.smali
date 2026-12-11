.class public final Ljp/co/evangelion/evaweather/f;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/content/Context;)Ljp/co/evangelion/evaweather/e;
    .registers 14

    const-wide/16 v11, 0x0

    const/4 v10, 0x5

    const/4 v9, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    new-instance v0, Ljp/co/evangelion/evaweather/e;

    invoke-direct {v0, p0}, Ljp/co/evangelion/evaweather/e;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->o()V

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v4, "available"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/util/Calendar;->get(I)I

    move-result v5

    invoke-virtual {v4, v10}, Ljava/util/Calendar;->get(I)I

    move-result v6

    const-string v7, "created"

    invoke-interface {v3, v7, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    invoke-virtual {v4, v7, v8}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {v4, v9}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-virtual {v4, v10}, Ljava/util/Calendar;->get(I)I

    move-result v4

    mul-int/lit8 v5, v5, 0x1f

    add-int/2addr v5, v6

    mul-int/lit8 v3, v3, 0x1f

    add-int/2addr v3, v4

    if-ne v5, v3, :cond_40

    move v1, v2

    :cond_40
    if-eqz v1, :cond_da

    const-string v1, "WeatherInfoManager"

    const-string v3, "from cache"

    invoke-static {v1, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-boolean v2, v0, Ljp/co/evangelion/evaweather/e;->r:Z

    const-string v2, "created"

    invoke-interface {v1, v2, v11, v12}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v0, Ljp/co/evangelion/evaweather/e;->s:J

    const-string v2, "area"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->a:Ljava/lang/String;

    const-string v2, "updated"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->b:Ljava/lang/String;

    const-string v2, "todayWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->c:Ljava/lang/String;

    const-string v2, "todayEnWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->d:Ljava/lang/String;

    const-string v2, "tommorowWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->h:Ljava/lang/String;

    const-string v2, "tommorowEnWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->i:Ljava/lang/String;

    const-string v2, "twoDaysWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->j:Ljava/lang/String;

    const-string v2, "twoDaysEnWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->k:Ljava/lang/String;

    const-string v2, "threeDaysWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->l:Ljava/lang/String;

    const-string v2, "threeDaysEnWeather"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->m:Ljava/lang/String;

    const-string v2, "todayMaxTemp"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->f:Ljava/lang/String;

    const-string v2, "todayMinTemp"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Ljp/co/evangelion/evaweather/e;->g:Ljava/lang/String;

    const-string v2, "todayWind"

    const-string v3, "--"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Ljp/co/evangelion/evaweather/e;->e:Ljava/lang/String;

    :cond_d9
    :goto_d9
    return-object v0

    :cond_da
    invoke-static {p0}, Ljp/co/evangelion/evaweather/f;->b(Landroid/content/Context;)I

    move-result v1

    if-lez v1, :cond_d9

    const-string v0, "WeatherInfoManager"

    const-string v2, "from newtork"

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljp/co/evangelion/evaweather/g;

    invoke-direct {v0, p0}, Ljp/co/evangelion/evaweather/g;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Ljp/co/evangelion/evaweather/g;->a(I)Ljp/co/evangelion/evaweather/e;

    move-result-object v0

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->t()V

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "created"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->p()J

    move-result-wide v3

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-string v2, "area"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->a()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "updated"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->b()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "todayWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->c()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "todayEnWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->d()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "tommorowWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->h()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "tommorowEnWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->i()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "twoDaysWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->j()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "twoDaysEnWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->k()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "threeDaysWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->l()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "threeDaysEnWeather"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->m()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "todayMaxTemp"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->f()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "todayMinTemp"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->g()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "todayWind"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->e()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "available"

    invoke-virtual {v0}, Ljp/co/evangelion/evaweather/e;->n()Z

    move-result v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto/16 :goto_d9
.end method

.method private static b(Landroid/content/Context;)I
    .registers 5

    const/4 v0, 0x0

    new-instance v1, Ljp/co/evangelion/evaweather/b;

    invoke-direct {v1, p0}, Ljp/co/evangelion/evaweather/b;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Ljp/co/evangelion/evaweather/b;->b()Z

    move-result v2

    if-eqz v2, :cond_13

    :try_start_c
    invoke-virtual {v1}, Ljp/co/evangelion/evaweather/b;->a()I
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_f} :catch_14

    move-result v0

    :goto_10
    invoke-virtual {v1}, Ljp/co/evangelion/evaweather/b;->c()V

    :cond_13
    return v0

    :catch_14
    move-exception v2

    const-string v3, "WeatherInfoManager"

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_10
.end method
