.class public final Lcom/innioasis/ipp/ThemeCfg;
.super Ljava/lang/Object;
.source "ThemeCfg.java"

.field private final static BAR:[Ljava/lang/String;

.field private final static BOX:[Ljava/lang/String;

.field final static FILE:Ljava/lang/String; = "better-Y.json"

.field private final static FLAGS:[Ljava/lang/String;

.field private final static GLOBAL:Ljava/lang/String; = "global:"

.field private final static IMAGES:Ljava/lang/String; = "images"

.field final static IMG_FLOW:Ljava/lang/String; = "coverflow"

.field private final static IMG_KEYS:[Ljava/lang/String;

.field final static IMG_LOGO:Ljava/lang/String; = "logo"

.field final static IMG_SAVER:Ljava/lang/String; = "screensaver"

.field final static IMG_USB:Ljava/lang/String; = "usb"

.field private final static KEYS:[Ljava/lang/String;

.field private final static LAYOUT:[[Ljava/lang/String;

.field private final static NAMES:[Ljava/lang/Object;

.field private final static SS_BG:[Ljava/lang/String;

.field private final static SS_STYLE:[Ljava/lang/String;

.field private final static SS_TINT:[Ljava/lang/String;

.field private final static STYLE:[Ljava/lang/String;

.field private final static THEME_SOUND:Ljava/lang/String; = "use_theme_key_sound"

.field private final static TINT:[Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 27
  .line 33
    const/4 v0, 4
    new-array v1, v0, [Ljava/lang/String;
    const/4 v2, 0
    const-string v3, "screensaver"
    aput-object v3, v1, v2
    const-string v4, "usb"
    const/4 v5, 1
    aput-object v4, v1, v5
    const-string v4, "logo"
    const/4 v6, 2
    aput-object v4, v1, v6
    const-string v4, "coverflow"
    const/4 v7, 3
    aput-object v4, v1, v7
    sput-object v1, Lcom/innioasis/ipp/ThemeCfg;->IMG_KEYS:[Ljava/lang/String;
  .line 35
    new-array v1, v7, [Ljava/lang/String;
    const-string v4, "light"
    aput-object v4, v1, v2
    const-string v8, "dark"
    aput-object v8, v1, v5
    const-string v9, "theme"
    aput-object v9, v1, v6
    sput-object v1, Lcom/innioasis/ipp/ThemeCfg;->TINT:[Ljava/lang/String;
  .line 36
    new-array v10, v0, [Ljava/lang/String;
    aput-object v4, v10, v2
    aput-object v8, v10, v5
    aput-object v9, v10, v6
    const-string v11, "off"
    aput-object v11, v10, v7
    sput-object v10, Lcom/innioasis/ipp/ThemeCfg;->BOX:[Ljava/lang/String;
  .line 37
    new-array v12, v7, [Ljava/lang/String;
    const-string v13, "default"
    aput-object v13, v12, v2
    const-string v14, "simple"
    aput-object v14, v12, v5
    const-string v14, "even"
    aput-object v14, v12, v6
    sput-object v12, Lcom/innioasis/ipp/ThemeCfg;->STYLE:[Ljava/lang/String;
  .line 38
    new-array v14, v6, [Ljava/lang/String;
    aput-object v13, v14, v2
    const-string v13, "centered"
    aput-object v13, v14, v5
    sput-object v14, Lcom/innioasis/ipp/ThemeCfg;->BAR:[Ljava/lang/String;
  .line 39
    new-array v13, v0, [Ljava/lang/String;
    aput-object v4, v13, v2
    aput-object v8, v13, v5
    aput-object v9, v13, v6
    const-string v15, "custom"
    aput-object v15, v13, v7
    sput-object v13, Lcom/innioasis/ipp/ThemeCfg;->SS_BG:[Ljava/lang/String;
  .line 40
    new-array v15, v0, [Ljava/lang/String;
    aput-object v11, v15, v2
    aput-object v4, v15, v5
    aput-object v8, v15, v6
    aput-object v9, v15, v7
    sput-object v15, Lcom/innioasis/ipp/ThemeCfg;->SS_TINT:[Ljava/lang/String;
  .line 41
    const/16 v4, 9
    new-array v8, v4, [Ljava/lang/String;
    const-string v9, "clock_left"
    aput-object v9, v8, v2
    const-string v9, "clock_center"
    aput-object v9, v8, v5
    const-string v9, "clock_right"
    aput-object v9, v8, v6
    const-string v9, "clock_date_left"
    aput-object v9, v8, v7
    const-string v9, "clock_date_center"
    aput-object v9, v8, v0
    const-string v9, "clock_date_right"
    const/4 v11, 5
    aput-object v9, v8, v11
    const-string v9, "song_left"
    const/4 v4, 6
    aput-object v9, v8, v4
    const-string v9, "song_center"
    const/16 v17, 7
    aput-object v9, v8, v17
    const-string v9, "song_right"
    const/16 v18, 8
    aput-object v9, v8, v18
    sput-object v8, Lcom/innioasis/ipp/ThemeCfg;->SS_STYLE:[Ljava/lang/String;
  .line 46
    const/16 v9, 13
    new-array v4, v9, [Ljava/lang/String;
    const-string v20, "icon_tint"
    aput-object v20, v4, v2
    const-string v21, "text_tint"
    aput-object v21, v4, v5
    const-string v22, "box_tint"
    aput-object v22, v4, v6
    const-string v23, "lyrics_tint"
    aput-object v23, v4, v7
    const-string v24, "bar_text"
    aput-object v24, v4, v0
    const-string v25, "preview_text"
    aput-object v25, v4, v11
    const-string v25, "menu_style"
    const/16 v19, 6
    aput-object v25, v4, v19
    const-string v25, "bar_style"
    aput-object v25, v4, v17
    const-string v25, "ss_style"
    aput-object v25, v4, v18
    const-string v25, "ss_background"
    const/16 v16, 9
    aput-object v25, v4, v16
    const/16 v25, 10
    const-string v26, "ss_tint"
    aput-object v26, v4, v25
    const/16 v25, 11
    const-string v26, "ss_clock_color"
    aput-object v26, v4, v25
    const/16 v25, 12
    const-string v26, "ss_text_color"
    aput-object v26, v4, v25
    sput-object v4, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
  .line 49
    new-array v4, v9, [Ljava/lang/Object;
    aput-object v1, v4, v2
    aput-object v1, v4, v5
    aput-object v10, v4, v6
    aput-object v1, v4, v7
    aput-object v1, v4, v0
    aput-object v1, v4, v11
    const/4 v9, 6
    aput-object v12, v4, v9
    aput-object v14, v4, v17
    aput-object v8, v4, v18
    const/16 v8, 9
    aput-object v13, v4, v8
    const/16 v8, 10
    aput-object v15, v4, v8
    const/16 v8, 11
    aput-object v1, v4, v8
    const/16 v8, 12
    aput-object v1, v4, v8
    sput-object v4, Lcom/innioasis/ipp/ThemeCfg;->NAMES:[Ljava/lang/Object;
  .line 53
    new-array v1, v5, [Ljava/lang/String;
    const-string v4, "fixed_menu_pad"
    aput-object v4, v1, v2
    sput-object v1, Lcom/innioasis/ipp/ThemeCfg;->FLAGS:[Ljava/lang/String;
  .line 62
    new-array v1, v11, [[Ljava/lang/String;
    new-array v4, v11, [Ljava/lang/String;
    const-string v8, "now_playing"
    aput-object v8, v4, v2
    aput-object v20, v4, v5
    aput-object v21, v4, v6
    aput-object v23, v4, v7
    aput-object v22, v4, v0
    aput-object v4, v1, v2
    new-array v4, v0, [Ljava/lang/String;
    const-string v8, "menu"
    aput-object v8, v4, v2
    const-string v8, "menu_style"
    aput-object v8, v4, v5
    const-string v8, "preview_text"
    aput-object v8, v4, v6
    const-string v8, "fixed_menu_pad"
    aput-object v8, v4, v7
    aput-object v4, v1, v5
    const/4 v4, 6
    new-array v4, v4, [Ljava/lang/String;
    aput-object v3, v4, v2
    const-string v3, "ss_style"
    aput-object v3, v4, v5
    const-string v3, "ss_background"
    aput-object v3, v4, v6
    const-string v3, "ss_tint"
    aput-object v3, v4, v7
    const-string v3, "ss_clock_color"
    aput-object v3, v4, v0
    const-string v3, "ss_text_color"
    aput-object v3, v4, v11
    aput-object v4, v1, v6
    new-array v3, v7, [Ljava/lang/String;
    const-string v4, "status_bar"
    aput-object v4, v3, v2
    aput-object v24, v3, v5
    const-string v4, "bar_style"
    aput-object v4, v3, v6
    aput-object v3, v1, v7
    new-array v3, v6, [Ljava/lang/String;
    const-string v4, "key_tone"
    aput-object v4, v3, v2
    const-string v2, "use_theme_key_sound"
    aput-object v2, v3, v5
    aput-object v3, v1, v0
    sput-object v1, Lcom/innioasis/ipp/ThemeCfg;->LAYOUT:[[Ljava/lang/String;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 69
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static current(Landroid/content/SharedPreferences;Ljava/lang/String;)I
  .registers 3
  .line 140
    invoke-static { p1 }, Lcom/innioasis/ipp/Prefs;->defInt(Ljava/lang/String;)I
    move-result v0
    invoke-interface { p0, p1, v0 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result p0
    return p0
.end method

.method private static currentFlag(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
  .registers 3
  .line 144
    invoke-static { p1 }, Lcom/innioasis/ipp/Prefs;->defBool(Ljava/lang/String;)Z
    move-result v0
    invoke-interface { p0, p1, v0 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result p0
    return p0
.end method

.method private static dirOf(Ljava/lang/String;)Ljava/lang/String;
  .registers 3
  .line 131
    if-eqz p0, :L1
    invoke-virtual { p0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "/storage/sdcard0/Themes/"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    goto :L2
  :L1
    const-string p0, ""
  :L2
    return-object p0
.end method

.method private static fileOf(Ljava/lang/String;)Ljava/io/File;
  .registers 3
  .line 136
    if-eqz p0, :L1
    invoke-virtual { p0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L1
  :L0
    new-instance v0, Ljava/io/File;
    const-string v1, "better-Y.json"
    invoke-direct { v0, p0, v1 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    goto :L2
  :L1
    const/4 v0, 0
  :L2
    return-object v0
.end method

.method private static fromGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .registers 7
  .line 173
    invoke-static { p0, p1 }, Lcom/innioasis/ipp/ThemeCfg;->soundFromGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .line 174
    const/4 v0, 0
    const/4 v1, 0
  :L0
    sget-object v2, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
    array-length v3, v2
    const-string v4, "global:"
    if-ge v1, v3, :L2
  .line 175
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    aget-object v4, v2, v1
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
  .line 176
    invoke-interface { p0, v3 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :L1
    aget-object v2, v2, v1
    invoke-interface { p0, v3, v0 }, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v3
    invoke-interface { p1, v2, v3 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  :L1
  .line 174
    add-int/lit8 v1, v1, 1
    goto :L0
  :L2
  .line 178
    nop
  :L3
    sget-object v1, Lcom/innioasis/ipp/ThemeCfg;->FLAGS:[Ljava/lang/String;
    array-length v2, v1
    if-ge v0, v2, :L5
  .line 179
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v3, v1, v0
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
  .line 180
    invoke-interface { p0, v2 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L4
    aget-object v1, v1, v0
    const/4 v3, 1
    invoke-interface { p0, v2, v3 }, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    invoke-interface { p1, v1, v2 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  :L4
  .line 178
    add-int/lit8 v0, v0, 1
    goto :L3
  :L5
  .line 182
    return-void
.end method

.method private static fromJson(Lorg/json/JSONObject;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .registers 10
  .line 250
    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;
    const-string v1, "use_theme_key_sound"
    invoke-static { p0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->opt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L0
    const-string p1, "key_tone_sound"
    const-string v0, "\u0001theme"
    invoke-interface { p2, p1, v0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :L1
  :L0
  .line 251
    invoke-static { p1, p2 }, Lcom/innioasis/ipp/ThemeCfg;->soundFromGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  :L1
  .line 252
    const/4 p1, 0
    const/4 v0, 0
  :L2
    sget-object v1, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
    array-length v2, v1
    if-ge v0, v2, :L8
  .line 253
    sget-object v2, Lcom/innioasis/ipp/ThemeCfg;->NAMES:[Ljava/lang/Object;
    aget-object v2, v2, v0
    check-cast v2, [Ljava/lang/String;
  .line 254
    aget-object v3, v1, v0
    invoke-static { v3 }, Lcom/innioasis/ipp/Prefs;->defInt(Ljava/lang/String;)I
    move-result v3
  .line 255
    aget-object v1, v1, v0
    invoke-static { p0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->opt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
  .line 256
    instance-of v4, v1, Ljava/lang/Number;
    if-eqz v4, :L3
  .line 257
    check-cast v1, Ljava/lang/Number;
    invoke-virtual { v1 }, Ljava/lang/Number;->intValue()I
    move-result v1
  .line 258
    if-ltz v1, :L6
    array-length v2, v2
    if-ge v1, v2, :L6
    move v3, v1
    goto :L6
  :L3
  .line 259
    instance-of v4, v1, Ljava/lang/String;
    if-eqz v4, :L6
  .line 260
    const/4 v4, 0
  :L4
    array-length v5, v2
    if-ge v4, v5, :L7
  .line 261
    aget-object v5, v2, v4
    move-object v6, v1
    check-cast v6, Ljava/lang/String;
    invoke-virtual { v6 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L5
    move v3, v4
  :L5
  .line 260
    add-int/lit8 v4, v4, 1
    goto :L4
  :L6
  .line 259
    nop
  :L7
  .line 264
    sget-object v1, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
    aget-object v1, v1, v0
    invoke-interface { p2, v1, v3 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
  .line 252
    add-int/lit8 v0, v0, 1
    goto :L2
  :L8
  .line 266
    nop
  :L9
    sget-object v0, Lcom/innioasis/ipp/ThemeCfg;->FLAGS:[Ljava/lang/String;
    array-length v1, v0
    if-ge p1, v1, :L12
  .line 267
    aget-object v1, v0, p1
    invoke-static { p0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->opt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
  .line 268
    instance-of v2, v1, Ljava/lang/Boolean;
    if-eqz v2, :L10
    check-cast v1, Ljava/lang/Boolean;
    invoke-virtual { v1 }, Ljava/lang/Boolean;->booleanValue()Z
    move-result v1
    goto :L11
  :L10
    aget-object v1, v0, p1
    invoke-static { v1 }, Lcom/innioasis/ipp/Prefs;->defBool(Ljava/lang/String;)Z
    move-result v1
  :L11
  .line 269
    aget-object v0, v0, p1
    invoke-interface { p2, v0, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
  .line 266
    add-int/lit8 p1, p1, 1
    goto :L9
  :L12
  .line 271
    return-void
.end method

.method static image(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catchall { :L0 .. :L3 } :L10
  .catchall { :L5 .. :L8 } :L10
  .registers 5
  .line 190
    const/4 v0, 0
  :L0
    invoke-static { p0 }, Lcom/innioasis/ipp/ThemeCfg;->fileOf(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
  .line 191
    if-eqz v1, :L9
    invoke-virtual { v1 }, Ljava/io/File;->isFile()Z
    move-result v2
    if-nez v2, :L1
    goto :L9
  :L1
  .line 192
    invoke-static { v1 }, Lcom/innioasis/ipp/ThemeCfg;->read(Ljava/io/File;)Lorg/json/JSONObject;
    move-result-object v1
  .line 193
    if-nez v1, :L2
    move-object v1, v0
    goto :L3
  :L2
    const-string v2, "images"
    invoke-virtual { v1, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v1
  :L3
  .line 194
    const-string v2, ""
    if-nez v1, :L5
  :L4
    goto :L6
  :L5
    invoke-virtual { v1, p1, v2 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v2
    goto :L4
  :L6
  .line 195
    invoke-virtual { v2 }, Ljava/lang/String;->length()I
    move-result p1
    if-nez p1, :L7
    return-object v0
  :L7
  .line 196
    new-instance p1, Ljava/io/File;
    invoke-direct { p1, p0, v2 }, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
  .line 197
    invoke-virtual { p1 }, Ljava/io/File;->isFile()Z
    move-result p0
    if-eqz p0, :L8
    invoke-virtual { p1 }, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v0
  :L8
    return-object v0
  :L9
  .line 191
    return-object v0
  :L10
  .line 198
    move-exception p0
  .line 199
    return-object v0
.end method

.method private static opt(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/Object;
  .registers 6
  .line 236
    invoke-virtual { p0, p1 }, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
  .line 237
    if-eqz v0, :L0
    return-object v0
  :L0
  .line 238
    const/4 v0, 0
    const/4 v1, 0
  :L1
    sget-object v2, Lcom/innioasis/ipp/ThemeCfg;->LAYOUT:[[Ljava/lang/String;
    array-length v3, v2
    if-ge v1, v3, :L3
  .line 239
    aget-object v2, v2, v1
    aget-object v2, v2, v0
    invoke-virtual { p0, v2 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object v2
  .line 240
    if-eqz v2, :L2
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z
    move-result v3
    if-eqz v3, :L2
    invoke-virtual { v2, p1 }, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p0
    return-object p0
  :L2
  .line 238
    add-int/lit8 v1, v1, 1
    goto :L1
  :L3
  .line 242
    const/4 p0, 0
    return-object p0
.end method

.method private static read(Ljava/io/File;)Lorg/json/JSONObject;
  .catchall { :L0 .. :L1 } :L10
  .catchall { :L1 .. :L5 } :L9
  .catchall { :L5 .. :L6 } :L7
  .catchall { :L11 .. :L12 } :L17
  .catchall { :L13 .. :L14 } :L15
  .catchall { :L18 .. :L19 } :L20
  .registers 9
  .line 274
    nop
  .line 276
    const/4 v0, 0
  :L0
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct { v1, p0 }, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
  :L1
  .line 277
    invoke-virtual { p0 }, Ljava/io/File;->length()J
    move-result-wide v2
    const-wide/32 v4, 65536
    invoke-static { v2, v3, v4, v5 }, Ljava/lang/Math;->min(JJ)J
    move-result-wide v2
    long-to-int v3, v2
    new-array v2, v3, [B
  .line 278
    const/4 v4, 0
    const/4 v5, 0
  :L2
  .line 279
    if-ge v5, v3, :L4
  .line 280
    sub-int v6, v3, v5
    invoke-virtual { v1, v2, v5, v6 }, Ljava/io/InputStream;->read([BII)I
    move-result v6
  .line 281
    if-gez v6, :L3
    goto :L4
  :L3
  .line 282
    add-int/2addr v5, v6
  .line 283
    goto :L2
  :L4
  .line 284
    new-instance v3, Lorg/json/JSONObject;
    new-instance v6, Ljava/lang/String;
    const-string v7, "UTF-8"
    invoke-direct { v6, v2, v4, v5, v7 }, Ljava/lang/String;-><init>([BIILjava/lang/String;)V
    invoke-direct { v3, v6 }, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
  :L5
  .line 289
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L6
    goto :L8
  :L7
    move-exception p0
  :L8
  .line 284
    return-object v3
  :L9
  .line 285
    move-exception v2
    goto :L11
  :L10
    move-exception v2
    move-object v1, v0
  :L11
  .line 286
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "ThemeCfg.read "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v3, ": "
    invoke-virtual { p0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/innioasis/ipp/Diag;->note(Ljava/lang/String;)V
  :L12
  .line 287
    nop
  .line 289
    if-eqz v1, :L16
  :L13
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L14
    goto :L16
  :L15
    move-exception p0
  :L16
  .line 287
    return-object v0
  :L17
  .line 289
    move-exception p0
    if-eqz v1, :L21
  :L18
    invoke-virtual { v1 }, Ljava/io/InputStream;->close()V
  :L19
    goto :L21
  :L20
    move-exception v0
  :L21
  .line 290
    goto :L23
  :L22
    throw p0
  :L23
    goto :L22
.end method

.method private static rememberSound(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .registers 4
  .line 155
    const-string v0, "key_tone_sound"
    const-string v1, ""
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  .line 156
    const-string v0, "\u0001theme"
    invoke-virtual { v0, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-nez v0, :L0
    const-string v0, "global:key_tone_sound"
    invoke-interface { p1, v0, p0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  :L0
  .line 157
    return-void
.end method

.method public static save(Landroid/content/Context;Lcom/innioasis/y1/activity/theme/ThemeListActivity$Item;)V
  .catchall { :L2 .. :L9 } :L16
  .catchall { :L10 .. :L11 } :L12
  .registers 8
  .line 99
    nop
  .line 100
    const-string v0, ""
    if-nez p1, :L0
    move-object v1, v0
    goto :L1
  :L0
    invoke-virtual { p1 }, Lcom/innioasis/y1/activity/theme/ThemeListActivity$Item;->getName()Ljava/lang/String;
    move-result-object v1
  :L1
  .line 102
    const/4 v2, 0
  :L2
    invoke-static { }, Lcom/innioasis/ipp/Prefs;->file()Landroid/content/SharedPreferences;
    move-result-object v3
  .line 103
    if-nez p1, :L3
    goto :L4
  :L3
    invoke-virtual { p1 }, Lcom/innioasis/y1/activity/theme/ThemeListActivity$Item;->getPath()Ljava/lang/String;
    move-result-object v0
  :L4
    invoke-static { v0 }, Lcom/innioasis/ipp/ThemeCfg;->fileOf(Ljava/lang/String;)Ljava/io/File;
    move-result-object v0
  .line 104
    if-eqz v3, :L14
  .line 105
    if-nez v0, :L5
  .line 106
    invoke-interface { v3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object p1
  .line 107
    invoke-static { v3, p1 }, Lcom/innioasis/ipp/ThemeCfg;->toGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .line 108
    invoke-interface { p1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
    move-result p1
  .line 109
    goto :L15
  :L5
  .line 110
    invoke-virtual { v0 }, Ljava/io/File;->isFile()Z
    move-result v4
    if-nez v4, :L6
    invoke-virtual { v0 }, Ljava/io/File;->getParentFile()Ljava/io/File;
    move-result-object v4
    invoke-virtual { v4 }, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v4
    sget-object v5, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
  .line 111
    invoke-virtual { v5 }, Lcom/innioasis/y1/theme/ThemeManager;->getThemeName()Ljava/lang/String;
    move-result-object v5
  .line 110
    invoke-virtual { v4, v5 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L6
  .line 113
    invoke-interface { v3 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v4
  .line 114
    invoke-static { v3, v4 }, Lcom/innioasis/ipp/ThemeCfg;->toGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .line 115
    invoke-interface { v4 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  :L6
  .line 117
    invoke-virtual { v0 }, Ljava/io/File;->isFile()Z
    move-result v4
    if-eqz v4, :L7
    invoke-static { v0 }, Lcom/innioasis/ipp/ThemeCfg;->read(Ljava/io/File;)Lorg/json/JSONObject;
    move-result-object v4
    goto :L8
  :L7
    const/4 v4, 0
  :L8
    invoke-static { v3, v4 }, Lcom/innioasis/ipp/ThemeCfg;->toJson(Landroid/content/SharedPreferences;Lorg/json/JSONObject;)Lorg/json/JSONObject;
    move-result-object v3
    invoke-static { v0, v3 }, Lcom/innioasis/ipp/ThemeCfg;->write(Ljava/io/File;Lorg/json/JSONObject;)Z
    move-result v0
  :L9
  .line 118
    if-eqz v0, :L13
  :L10
    invoke-virtual { p1 }, Lcom/innioasis/y1/activity/theme/ThemeListActivity$Item;->getPath()Ljava/lang/String;
    move-result-object p1
    invoke-static { p0, p1 }, Lcom/innioasis/ipp/Theme;->cfgSaved(Landroid/content/Context;Ljava/lang/String;)V
  :L11
    goto :L13
  :L12
  .line 121
    move-exception p1
    goto :L17
  :L13
  .line 123
    move p1, v0
    goto :L15
  :L14
  .line 104
    const/4 p1, 0
  :L15
  .line 123
    goto :L18
  :L16
  .line 121
    move-exception p1
    const/4 v0, 0
  :L17
  .line 122
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v4, "ThemeCfg.save: "
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Lcom/innioasis/ipp/Diag;->note(Ljava/lang/String;)V
    move p1, v0
  :L18
  .line 124
    if-nez p0, :L19
    return-void
  :L19
  .line 125
    if-eqz p1, :L20
    const/4 p1, 1
    new-array p1, p1, [Ljava/lang/Object;
    aput-object v1, p1, v2
    const v0, 2131821171
    invoke-virtual { p0, v0, p1 }, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
    goto :L21
  :L20
  .line 126
    const p1, 2131821172
    invoke-virtual { p0, p1 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
  :L21
  .line 127
    invoke-static { p0, p1, v2 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object p0
    invoke-virtual { p0 }, Landroid/widget/Toast;->show()V
  .line 128
    return-void
.end method

.method private static soundFromGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .registers 7
  .line 164
    const-string v0, "global:key_tone_sound"
    const-string v1, ""
    invoke-interface { p0, v0, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
  .line 165
    const-string v3, "\u0001theme"
    invoke-virtual { v3, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :L0
    move-object v2, v1
  :L0
  .line 166
    const-string v4, "key_tone_sound"
    invoke-interface { p0, v4, v1 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
  .line 167
    invoke-interface { p0, v0 }, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result p0
    if-nez p0, :L1
    invoke-virtual { v3, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    if-eqz p0, :L2
  :L1
  .line 168
    invoke-interface { p1, v4, v2 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  :L2
  .line 170
    return-void
.end method

.method public static switchTo(Ljava/lang/String;)V
  .catchall { :L0 .. :L9 } :L14
  .catchall { :L10 .. :L13 } :L14
  .registers 5
  :L0
  .line 74
    invoke-static { }, Lcom/innioasis/ipp/Prefs;->file()Landroid/content/SharedPreferences;
    move-result-object v0
  .line 75
    if-nez v0, :L1
    return-void
  :L1
  .line 76
    sget-object v1, Lcom/innioasis/y1/theme/ThemeManager;->INSTANCE:Lcom/innioasis/y1/theme/ThemeManager;
    invoke-virtual { v1 }, Lcom/innioasis/y1/theme/ThemeManager;->getThemeName()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/innioasis/ipp/ThemeCfg;->dirOf(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/innioasis/ipp/ThemeCfg;->fileOf(Ljava/lang/String;)Ljava/io/File;
    move-result-object v1
  .line 78
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v2
  .line 79
    if-eqz v1, :L3
    invoke-virtual { v1 }, Ljava/io/File;->isFile()Z
    move-result v1
    if-nez v1, :L2
    goto :L3
  :L2
  .line 80
    invoke-static { v0, v2 }, Lcom/innioasis/ipp/ThemeCfg;->rememberSound(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
    goto :L4
  :L3
  .line 79
    invoke-static { v0, v2 }, Lcom/innioasis/ipp/ThemeCfg;->toGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  :L4
  .line 81
    invoke-interface { v2 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  .line 82
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
  .line 83
    invoke-static { p0 }, Lcom/innioasis/ipp/ThemeCfg;->fileOf(Ljava/lang/String;)Ljava/io/File;
    move-result-object v2
  .line 84
    if-eqz v2, :L5
    invoke-virtual { v2 }, Ljava/io/File;->isFile()Z
    move-result v3
    if-eqz v3, :L5
    invoke-static { v2 }, Lcom/innioasis/ipp/ThemeCfg;->read(Ljava/io/File;)Lorg/json/JSONObject;
    move-result-object v2
    goto :L6
  :L5
    const/4 v2, 0
  :L6
  .line 85
    if-eqz v2, :L7
    invoke-static { v2, v0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->fromJson(Lorg/json/JSONObject;Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
    goto :L8
  :L7
  .line 86
    invoke-static { v0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->fromGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  :L8
  .line 88
    invoke-static { p0 }, Lcom/innioasis/ipp/Saver;->themePicture(Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
  :L9
  .line 89
    const-string v0, "ss_image"
    if-eqz p0, :L11
  :L10
    invoke-interface { v1, v0, p0 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    goto :L12
  :L11
  .line 90
    invoke-interface { v1, v0 }, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  :L12
  .line 91
    invoke-interface { v1 }, Landroid/content/SharedPreferences$Editor;->commit()Z
  :L13
  .line 94
    goto :L15
  :L14
  .line 92
    move-exception p0
  .line 93
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v1, "ThemeCfg.switchTo: "
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/innioasis/ipp/Diag;->note(Ljava/lang/String;)V
  :L15
  .line 95
    return-void
.end method

.method private static toGlobal(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .registers 7
  .line 148
    const/4 v0, 0
    const/4 v1, 0
  :L0
    sget-object v2, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
    array-length v3, v2
    const-string v4, "global:"
    if-ge v1, v3, :L1
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    aget-object v4, v2, v1
    invoke-virtual { v3, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    aget-object v2, v2, v1
    invoke-static { p0, v2 }, Lcom/innioasis/ipp/ThemeCfg;->current(Landroid/content/SharedPreferences;Ljava/lang/String;)I
    move-result v2
    invoke-interface { p1, v3, v2 }, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    add-int/lit8 v1, v1, 1
    goto :L0
  :L1
  .line 149
    nop
  :L2
    sget-object v1, Lcom/innioasis/ipp/ThemeCfg;->FLAGS:[Ljava/lang/String;
    array-length v2, v1
    if-ge v0, v2, :L3
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    aget-object v3, v1, v0
    invoke-virtual { v2, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    aget-object v1, v1, v0
    invoke-static { p0, v1 }, Lcom/innioasis/ipp/ThemeCfg;->currentFlag(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    move-result v1
    invoke-interface { p1, v2, v1 }, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    add-int/lit8 v0, v0, 1
    goto :L2
  :L3
  .line 150
    invoke-static { p0, p1 }, Lcom/innioasis/ipp/ThemeCfg;->rememberSound(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;)V
  .line 151
    return-void
.end method

.method private static toJson(Landroid/content/SharedPreferences;Lorg/json/JSONObject;)Lorg/json/JSONObject;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/lang/Exception;
    }
  .end annotation
  .registers 11
  .line 208
    new-instance v0, Ljava/util/HashMap;
    invoke-direct { v0 }, Ljava/util/HashMap;-><init>()V
  .line 209
    const/4 v1, 0
    const/4 v2, 0
  :L0
    sget-object v3, Lcom/innioasis/ipp/ThemeCfg;->KEYS:[Ljava/lang/String;
    array-length v4, v3
    if-ge v2, v4, :L3
  .line 210
    sget-object v4, Lcom/innioasis/ipp/ThemeCfg;->NAMES:[Ljava/lang/Object;
    aget-object v4, v4, v2
    check-cast v4, [Ljava/lang/String;
  .line 211
    aget-object v5, v3, v2
    invoke-static { p0, v5 }, Lcom/innioasis/ipp/ThemeCfg;->current(Landroid/content/SharedPreferences;Ljava/lang/String;)I
    move-result v5
  .line 212
    aget-object v3, v3, v2
    if-ltz v5, :L1
    array-length v6, v4
    if-ge v5, v6, :L1
    aget-object v4, v4, v5
    goto :L2
  :L1
    invoke-static { v5 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
  :L2
    invoke-virtual { v0, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 209
    add-int/lit8 v2, v2, 1
    goto :L0
  :L3
  .line 214
    const/4 v2, 0
  :L4
    sget-object v3, Lcom/innioasis/ipp/ThemeCfg;->FLAGS:[Ljava/lang/String;
    array-length v4, v3
    if-ge v2, v4, :L5
    aget-object v3, v3, v2
    invoke-static { p0, v3 }, Lcom/innioasis/ipp/ThemeCfg;->currentFlag(Landroid/content/SharedPreferences;Ljava/lang/String;)Z
    move-result v4
    invoke-static { v4 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object v4
    invoke-virtual { v0, v3, v4 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    add-int/lit8 v2, v2, 1
    goto :L4
  :L5
  .line 215
    const-string v2, "key_tone_sound"
    const-string v3, ""
    invoke-interface { p0, v2, v3 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    const-string v2, "\u0001theme"
    invoke-virtual { v2, p0 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result p0
    invoke-static { p0 }, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    move-result-object p0
    const-string v2, "use_theme_key_sound"
    invoke-virtual { v0, v2, p0 }, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
  .line 216
    new-instance p0, Lorg/json/JSONObject;
    invoke-direct { p0 }, Lorg/json/JSONObject;-><init>()V
  .line 217
    const/4 v2, 0
  :L6
    sget-object v4, Lcom/innioasis/ipp/ThemeCfg;->LAYOUT:[[Ljava/lang/String;
    array-length v4, v4
    if-ge v2, v4, :L10
  .line 218
    new-instance v4, Lorg/json/JSONObject;
    invoke-direct { v4 }, Lorg/json/JSONObject;-><init>()V
  .line 219
    const/4 v5, 1
  :L7
    sget-object v6, Lcom/innioasis/ipp/ThemeCfg;->LAYOUT:[[Ljava/lang/String;
    aget-object v7, v6, v2
    array-length v8, v7
    if-ge v5, v8, :L9
  .line 220
    aget-object v7, v7, v5
    invoke-virtual { v0, v7 }, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v7
  .line 221
    if-eqz v7, :L8
    aget-object v6, v6, v2
    aget-object v6, v6, v5
    invoke-virtual { v4, v6, v7 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  :L8
  .line 219
    add-int/lit8 v5, v5, 1
    goto :L7
  :L9
  .line 223
    aget-object v5, v7, v1
    invoke-virtual { p0, v5, v4 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 217
    add-int/lit8 v2, v2, 1
    goto :L6
  :L10
  .line 225
    const-string v0, "images"
    if-nez p1, :L11
    const/4 p1, 0
    goto :L12
  :L11
    invoke-virtual { p1, v0 }, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;
    move-result-object p1
  :L12
  .line 226
    new-instance v2, Lorg/json/JSONObject;
    invoke-direct { v2 }, Lorg/json/JSONObject;-><init>()V
  .line 227
    nop
  :L13
    sget-object v4, Lcom/innioasis/ipp/ThemeCfg;->IMG_KEYS:[Ljava/lang/String;
    array-length v5, v4
    if-ge v1, v5, :L16
  .line 228
    aget-object v4, v4, v1
    if-nez p1, :L14
    move-object v5, v3
    goto :L15
  :L14
    invoke-virtual { p1, v4, v3 }, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
  :L15
    invoke-virtual { v2, v4, v5 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 227
    add-int/lit8 v1, v1, 1
    goto :L13
  :L16
  .line 230
    invoke-virtual { p0, v0, v2 }, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
  .line 231
    return-object p0
.end method

.method private static write(Ljava/io/File;Lorg/json/JSONObject;)Z
  .catchall { :L0 .. :L1 } :L9
  .catchall { :L2 .. :L3 } :L8
  .catchall { :L4 .. :L5 } :L6
  .catchall { :L10 .. :L11 } :L16
  .catchall { :L12 .. :L13 } :L14
  .catchall { :L17 .. :L18 } :L19
  .registers 5
  .line 294
    nop
  .line 296
    const/4 v0, 0
  :L0
    new-instance v1, Ljava/io/FileOutputStream;
    invoke-direct { v1, p0 }, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
  :L1
  .line 297
    const/4 v0, 2
  :L2
    invoke-virtual { p1, v0 }, Lorg/json/JSONObject;->toString(I)Ljava/lang/String;
    move-result-object p1
    const-string v0, "UTF-8"
    invoke-virtual { p1, v0 }, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object p1
    invoke-virtual { v1, p1 }, Ljava/io/FileOutputStream;->write([B)V
  .line 298
    invoke-virtual { v1 }, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/io/FileDescriptor;->sync()V
  :L3
  .line 299
    nop
  :L4
  .line 304
    invoke-virtual { v1 }, Ljava/io/FileOutputStream;->close()V
  :L5
    goto :L7
  :L6
    move-exception p0
  :L7
  .line 299
    const/4 p0, 1
    return p0
  :L8
  .line 300
    move-exception p1
    move-object v0, v1
    goto :L10
  :L9
    move-exception p1
  :L10
  .line 301
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    const-string v2, "ThemeCfg.write "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    const-string v1, ": "
    invoke-virtual { p0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;
    move-result-object p0
    invoke-virtual { p0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p0
    invoke-static { p0 }, Lcom/innioasis/ipp/Diag;->note(Ljava/lang/String;)V
  :L11
  .line 302
    nop
  .line 304
    if-eqz v0, :L15
  :L12
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->close()V
  :L13
    goto :L15
  :L14
    move-exception p0
  :L15
  .line 302
    const/4 p0, 0
    return p0
  :L16
  .line 304
    move-exception p0
    if-eqz v0, :L20
  :L17
    invoke-virtual { v0 }, Ljava/io/FileOutputStream;->close()V
  :L18
    goto :L20
  :L19
    move-exception p1
  :L20
  .line 305
    throw p0
.end method
