.class public final Lcom/kousei/framework/o0;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final n:[Ljava/lang/String;

.field public static volatile o:Z

.field public static volatile p:J

.field public static volatile q:Landroid/content/Context;

.field public static volatile r:Lcom/kousei/framework/o0;

.field public static final s:Ljava/util/List;


# instance fields
.field public volatile a:Lcom/kousei/framework/m0;

.field public volatile b:Z

.field public volatile c:Z

.field public volatile d:Ljava/lang/String;

.field public volatile e:Ljava/lang/String;

.field public volatile f:Ljava/lang/String;

.field public volatile g:Ljava/lang/String;

.field public volatile h:Ljava/lang/String;

.field public volatile i:Ljava/lang/String;

.field public volatile j:Z

.field public volatile k:Ljava/lang/String;

.field public l:Landroid/os/HandlerThread;

.field public m:Lcom/kousei/framework/l0;


# direct methods
.method static constructor <clinit>()V
    .locals 14

    .line 1
    const-string v12, "kaorios_spoof_vending"

    .line 2
    .line 3
    const-string v13, "kaorios_spoof_gameprops"

    .line 4
    .line 5
    const-string v0, "kaorios_target_txt"

    .line 6
    .line 7
    const-string v1, "kaorios_keybox_xml"

    .line 8
    .line 9
    const-string v2, "kaorios_security_patch"

    .line 10
    .line 11
    const-string v3, "kaorios_always_strong"

    .line 12
    .line 13
    const-string v4, "kaorios_hma_config"

    .line 14
    .line 15
    const-string v5, "kaorios_advanced_features"

    .line 16
    .line 17
    const-string v6, "kaorios_keybox_active_profile"

    .line 18
    .line 19
    const-string v7, "kaorios_keybox_hw_xml"

    .line 20
    .line 21
    const-string v8, "kaorios_keybox_rkp_xml"

    .line 22
    .line 23
    const-string v9, "kaorios_keybox_apply_all"

    .line 24
    .line 25
    const-string v10, "kaorios_keybox_apply_all_mode"

    .line 26
    .line 27
    const-string v11, "kaorios_spoof_gms"

    .line 28
    .line 29
    filled-new-array/range {v0 .. v13}, [Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object v0

    .line 33
    sput-object v0, Lcom/kousei/framework/o0;->n:[Ljava/lang/String;

    .line 34
    .line 35
    const-string v0, "android"

    .line 36
    .line 37
    const-string v1, "com.kousei.kaorios"

    .line 38
    .line 39
    filled-new-array {v0, v1}, [Ljava/lang/String;

    .line 40
    .line 41
    .line 42
    move-result-object v0

    .line 43
    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    sput-object v0, Lcom/kousei/framework/o0;->s:Ljava/util/List;

    .line 48
    .line 49
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2
    .line 3
    .line 4
    const-string v0, "hw"

    .line 5
    .line 6
    iput-object v0, p0, Lcom/kousei/framework/o0;->g:Ljava/lang/String;

    .line 7
    .line 8
    const/4 v0, 0x1

    .line 9
    iput-boolean v0, p0, Lcom/kousei/framework/o0;->j:Z

    .line 10
    .line 11
    const-string v0, "gen"

    .line 12
    .line 13
    iput-object v0, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 14
    .line 15
    return-void
.end method

.method public static a(Lcom/kousei/framework/o0;Landroid/net/Uri;)V
    .locals 20

    .line 1
    const-string v1, "forceStopPackage"

    .line 2
    .line 3
    const-string v2, "forceStopPackageAsUser"

    .line 4
    .line 5
    if-nez p1, :cond_0

    .line 6
    .line 7
    goto/16 :goto_1e

    .line 8
    .line 9
    :cond_0
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 10
    .line 11
    .line 12
    move-result-object v3

    .line 13
    if-nez v3, :cond_1

    .line 14
    .line 15
    goto/16 :goto_1e

    .line 16
    .line 17
    :cond_1
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object v0

    .line 21
    const-string v4, "/kaorios_target_txt"

    .line 22
    .line 23
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 24
    .line 25
    .line 26
    move-result v4

    .line 27
    const/4 v5, 0x1

    .line 28
    const/4 v6, 0x0

    .line 29
    if-nez v4, :cond_3

    .line 30
    .line 31
    const-string v4, "/spoof_trickystore_target"

    .line 32
    .line 33
    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v4

    .line 37
    if-eqz v4, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    move v4, v6

    .line 41
    goto :goto_1

    .line 42
    :cond_3
    :goto_0
    move v4, v5

    .line 43
    :goto_1
    const-string v7, "/kaorios_pif_json"

    .line 44
    .line 45
    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 46
    .line 47
    .line 48
    move-result v7

    .line 49
    if-nez v7, :cond_5

    .line 50
    .line 51
    const-string v7, "/spoof_pif_config"

    .line 52
    .line 53
    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 54
    .line 55
    .line 56
    move-result v7

    .line 57
    if-eqz v7, :cond_4

    .line 58
    .line 59
    goto :goto_2

    .line 60
    :cond_4
    move v7, v6

    .line 61
    goto :goto_3

    .line 62
    :cond_5
    :goto_2
    move v7, v5

    .line 63
    :goto_3
    const-string v8, "/kaorios_keybox_xml"

    .line 64
    .line 65
    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 66
    .line 67
    .line 68
    move-result v8

    .line 69
    if-nez v8, :cond_7

    .line 70
    .line 71
    const-string v8, "/spoof_trickystore_keybox"

    .line 72
    .line 73
    invoke-virtual {v0, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 74
    .line 75
    .line 76
    move-result v8

    .line 77
    if-eqz v8, :cond_6

    .line 78
    .line 79
    goto :goto_4

    .line 80
    :cond_6
    move v8, v6

    .line 81
    goto :goto_5

    .line 82
    :cond_7
    :goto_4
    move v8, v5

    .line 83
    :goto_5
    const-string v9, "/kaorios_security_patch"

    .line 84
    .line 85
    invoke-virtual {v0, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 86
    .line 87
    .line 88
    move-result v9

    .line 89
    if-nez v9, :cond_9

    .line 90
    .line 91
    const-string v9, "/spoof_trickystore_patch"

    .line 92
    .line 93
    invoke-virtual {v0, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 94
    .line 95
    .line 96
    move-result v9

    .line 97
    if-eqz v9, :cond_8

    .line 98
    .line 99
    goto :goto_6

    .line 100
    :cond_8
    move v9, v6

    .line 101
    goto :goto_7

    .line 102
    :cond_9
    :goto_6
    move v9, v5

    .line 103
    :goto_7
    new-instance v10, Ljava/util/ArrayList;

    .line 104
    .line 105
    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 106
    .line 107
    .line 108
    const-string v11, "/kaorios_gameprops_json"

    .line 109
    .line 110
    invoke-virtual {v0, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 111
    .line 112
    .line 113
    move-result v11

    .line 114
    const-string v12, "TrickyStoreSettings"

    .line 115
    .line 116
    if-nez v11, :cond_1b

    .line 117
    .line 118
    const-string v11, "/kaorios_spoof_gameprops"

    .line 119
    .line 120
    invoke-virtual {v0, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 121
    .line 122
    .line 123
    move-result v0

    .line 124
    if-eqz v0, :cond_a

    .line 125
    .line 126
    goto/16 :goto_12

    .line 127
    .line 128
    :cond_a
    if-eqz v4, :cond_15

    .line 129
    .line 130
    invoke-virtual/range {p0 .. p0}, Lcom/kousei/framework/o0;->d()Ljava/lang/String;

    .line 131
    .line 132
    .line 133
    move-result-object v0

    .line 134
    new-instance v4, Ljava/util/ArrayList;

    .line 135
    .line 136
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 137
    .line 138
    .line 139
    if-eqz v0, :cond_14

    .line 140
    .line 141
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 142
    .line 143
    .line 144
    move-result v7

    .line 145
    if-eqz v7, :cond_b

    .line 146
    .line 147
    goto/16 :goto_f

    .line 148
    .line 149
    :cond_b
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 150
    .line 151
    .line 152
    move-result-object v7

    .line 153
    const-string v0, "["

    .line 154
    .line 155
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 156
    .line 157
    .line 158
    move-result v0

    .line 159
    if-nez v0, :cond_c

    .line 160
    .line 161
    const-string v0, "{"

    .line 162
    .line 163
    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 164
    .line 165
    .line 166
    move-result v0

    .line 167
    if-eqz v0, :cond_f

    .line 168
    .line 169
    :cond_c
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    .line 170
    .line 171
    invoke-direct {v0, v7}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 172
    .line 173
    .line 174
    move v8, v6

    .line 175
    :goto_8
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    .line 176
    .line 177
    .line 178
    move-result v9

    .line 179
    if-ge v8, v9, :cond_14

    .line 180
    .line 181
    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 182
    .line 183
    .line 184
    move-result-object v9

    .line 185
    if-nez v9, :cond_d

    .line 186
    .line 187
    goto :goto_9

    .line 188
    :cond_d
    const-string v11, "package"

    .line 189
    .line 190
    const-string v13, ""

    .line 191
    .line 192
    invoke-virtual {v9, v11, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 193
    .line 194
    .line 195
    move-result-object v9

    .line 196
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    .line 197
    .line 198
    .line 199
    move-result v11

    .line 200
    if-nez v11, :cond_e

    .line 201
    .line 202
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 203
    .line 204
    .line 205
    goto :goto_9

    .line 206
    :catchall_0
    move-exception v0

    .line 207
    goto :goto_a

    .line 208
    :cond_e
    :goto_9
    add-int/lit8 v8, v8, 0x1

    .line 209
    .line 210
    goto :goto_8

    .line 211
    :goto_a
    const-string v8, "parse target json failed"

    .line 212
    .line 213
    invoke-static {v12, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 214
    .line 215
    .line 216
    :cond_f
    const-string v0, "\n"

    .line 217
    .line 218
    invoke-virtual {v7, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    .line 219
    .line 220
    .line 221
    move-result-object v0

    .line 222
    array-length v7, v0

    .line 223
    move v8, v6

    .line 224
    :goto_b
    if-ge v8, v7, :cond_14

    .line 225
    .line 226
    aget-object v9, v0, v8

    .line 227
    .line 228
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 229
    .line 230
    .line 231
    move-result-object v9

    .line 232
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    .line 233
    .line 234
    .line 235
    move-result v11

    .line 236
    if-nez v11, :cond_13

    .line 237
    .line 238
    const-string v11, "#"

    .line 239
    .line 240
    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    .line 241
    .line 242
    .line 243
    move-result v11

    .line 244
    if-eqz v11, :cond_10

    .line 245
    .line 246
    goto :goto_e

    .line 247
    :cond_10
    :goto_c
    const-string v11, "!"

    .line 248
    .line 249
    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 250
    .line 251
    .line 252
    move-result v11

    .line 253
    if-nez v11, :cond_12

    .line 254
    .line 255
    const-string v11, "?"

    .line 256
    .line 257
    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 258
    .line 259
    .line 260
    move-result v11

    .line 261
    if-nez v11, :cond_12

    .line 262
    .line 263
    const-string v11, "-"

    .line 264
    .line 265
    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    .line 266
    .line 267
    .line 268
    move-result v11

    .line 269
    if-eqz v11, :cond_11

    .line 270
    .line 271
    goto :goto_d

    .line 272
    :cond_11
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    .line 273
    .line 274
    .line 275
    move-result v11

    .line 276
    if-nez v11, :cond_13

    .line 277
    .line 278
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 279
    .line 280
    .line 281
    goto :goto_e

    .line 282
    :cond_12
    :goto_d
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    .line 283
    .line 284
    .line 285
    move-result v11

    .line 286
    sub-int/2addr v11, v5

    .line 287
    invoke-virtual {v9, v6, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    .line 288
    .line 289
    .line 290
    move-result-object v9

    .line 291
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 292
    .line 293
    .line 294
    move-result-object v9

    .line 295
    goto :goto_c

    .line 296
    :cond_13
    :goto_e
    add-int/lit8 v8, v8, 0x1

    .line 297
    .line 298
    goto :goto_b

    .line 299
    :cond_14
    :goto_f
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 300
    .line 301
    .line 302
    goto/16 :goto_15

    .line 303
    .line 304
    :cond_15
    const-string v0, "com.google.android.gms"

    .line 305
    .line 306
    if-eqz v7, :cond_19

    .line 307
    .line 308
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 309
    .line 310
    .line 311
    const-string v0, "com.android.vending"

    .line 312
    .line 313
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 314
    .line 315
    .line 316
    const-string v0, "kaorios_pif_json"

    .line 317
    .line 318
    invoke-static {v0}, Lcom/kousei/framework/o0;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 319
    .line 320
    .line 321
    move-result-object v0

    .line 322
    if-nez v0, :cond_16

    .line 323
    .line 324
    const-string v0, "pif"

    .line 325
    .line 326
    invoke-static {v0}, Lcom/kousei/framework/o0;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v0

    .line 330
    :cond_16
    if-eqz v0, :cond_18

    .line 331
    .line 332
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 333
    .line 334
    .line 335
    move-result v4

    .line 336
    if-eqz v4, :cond_17

    .line 337
    .line 338
    goto :goto_10

    .line 339
    :cond_17
    :try_start_1
    new-instance v4, Lorg/json/JSONObject;

    .line 340
    .line 341
    invoke-direct {v4, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 342
    .line 343
    .line 344
    const-string v0, "spoofPhotos"

    .line 345
    .line 346
    invoke-virtual {v4, v0, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 347
    .line 348
    .line 349
    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 350
    goto :goto_11

    .line 351
    :catchall_1
    :cond_18
    :goto_10
    move v0, v6

    .line 352
    :goto_11
    if-eqz v0, :cond_21

    .line 353
    .line 354
    const-string v0, "com.google.android.apps.photos"

    .line 355
    .line 356
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 357
    .line 358
    .line 359
    goto :goto_15

    .line 360
    :cond_19
    if-nez v8, :cond_1a

    .line 361
    .line 362
    if-eqz v9, :cond_21

    .line 363
    .line 364
    :cond_1a
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 365
    .line 366
    .line 367
    goto :goto_15

    .line 368
    :cond_1b
    :goto_12
    const-string v0, "kaorios_gameprops_json"

    .line 369
    .line 370
    invoke-static {v0}, Lcom/kousei/framework/o0;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 371
    .line 372
    .line 373
    move-result-object v0

    .line 374
    if-eqz v0, :cond_1c

    .line 375
    .line 376
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 377
    .line 378
    .line 379
    move-result v4

    .line 380
    if-eqz v4, :cond_1d

    .line 381
    .line 382
    :cond_1c
    const-string v0, "gameprops"

    .line 383
    .line 384
    invoke-static {v0}, Lcom/kousei/framework/o0;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 385
    .line 386
    .line 387
    move-result-object v0

    .line 388
    :cond_1d
    new-instance v4, Ljava/util/ArrayList;

    .line 389
    .line 390
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 391
    .line 392
    .line 393
    if-eqz v0, :cond_20

    .line 394
    .line 395
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    .line 396
    .line 397
    .line 398
    move-result v7

    .line 399
    if-eqz v7, :cond_1e

    .line 400
    .line 401
    goto :goto_14

    .line 402
    :cond_1e
    :try_start_2
    new-instance v7, Lorg/json/JSONObject;

    .line 403
    .line 404
    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 405
    .line 406
    .line 407
    const-string v0, "games"

    .line 408
    .line 409
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 410
    .line 411
    .line 412
    move-result-object v0

    .line 413
    if-eqz v0, :cond_20

    .line 414
    .line 415
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 416
    .line 417
    .line 418
    move-result-object v0

    .line 419
    :cond_1f
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    .line 420
    .line 421
    .line 422
    move-result v7

    .line 423
    if-eqz v7, :cond_20

    .line 424
    .line 425
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 426
    .line 427
    .line 428
    move-result-object v7

    .line 429
    check-cast v7, Ljava/lang/String;

    .line 430
    .line 431
    if-eqz v7, :cond_1f

    .line 432
    .line 433
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 434
    .line 435
    .line 436
    move-result v8

    .line 437
    if-nez v8, :cond_1f

    .line 438
    .line 439
    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 440
    .line 441
    .line 442
    goto :goto_13

    .line 443
    :catchall_2
    move-exception v0

    .line 444
    const-string v7, "parse gameprops failed"

    .line 445
    .line 446
    invoke-static {v12, v7, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 447
    .line 448
    .line 449
    :cond_20
    :goto_14
    invoke-virtual {v10, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 450
    .line 451
    .line 452
    :cond_21
    :goto_15
    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    .line 453
    .line 454
    .line 455
    move-result v4

    .line 456
    move v0, v6

    .line 457
    :goto_16
    if-ge v0, v4, :cond_26

    .line 458
    .line 459
    invoke-virtual {v10, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    .line 460
    .line 461
    .line 462
    move-result-object v7

    .line 463
    add-int/lit8 v8, v0, 0x1

    .line 464
    .line 465
    check-cast v7, Ljava/lang/String;

    .line 466
    .line 467
    const-string v9, " user=-1"

    .line 468
    .line 469
    const-string v0, " user=-1 to apply spoof"

    .line 470
    .line 471
    const/4 v11, -0x1

    .line 472
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    .line 473
    .line 474
    .line 475
    move-result-object v11

    .line 476
    const-string v13, " to apply spoof"

    .line 477
    .line 478
    const-class v14, Landroid/app/ActivityManager;

    .line 479
    .line 480
    sget-object v15, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    .line 481
    .line 482
    const-class v5, Ljava/lang/String;

    .line 483
    .line 484
    const-string v6, "force-stopped(iam) "

    .line 485
    .line 486
    move/from16 p0, v4

    .line 487
    .line 488
    const-string v4, "force-stopped "

    .line 489
    .line 490
    move/from16 v16, v8

    .line 491
    .line 492
    const-string v8, "force-stopped(asUser) "

    .line 493
    .line 494
    if-eqz v7, :cond_24

    .line 495
    .line 496
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    .line 497
    .line 498
    .line 499
    move-result v17

    .line 500
    if-nez v17, :cond_24

    .line 501
    .line 502
    move-object/from16 v17, v10

    .line 503
    .line 504
    sget-object v10, Lcom/kousei/framework/o0;->s:Ljava/util/List;

    .line 505
    .line 506
    invoke-interface {v10, v7}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    .line 507
    .line 508
    .line 509
    move-result v10

    .line 510
    if-eqz v10, :cond_22

    .line 511
    .line 512
    move-object/from16 v18, v3

    .line 513
    .line 514
    goto/16 :goto_1d

    .line 515
    .line 516
    :cond_22
    :try_start_3
    const-string v10, "activity"

    .line 517
    .line 518
    invoke-virtual {v3, v10}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    .line 519
    .line 520
    .line 521
    move-result-object v10

    .line 522
    check-cast v10, Landroid/app/ActivityManager;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 523
    .line 524
    if-eqz v10, :cond_23

    .line 525
    .line 526
    move-object/from16 v18, v3

    .line 527
    .line 528
    :try_start_4
    filled-new-array {v5, v15}, [Ljava/lang/Class;

    .line 529
    .line 530
    .line 531
    move-result-object v3

    .line 532
    invoke-virtual {v14, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 533
    .line 534
    .line 535
    move-result-object v3
    :try_end_4
    .catch Ljava/lang/NoSuchMethodException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 536
    move-object/from16 v19, v9

    .line 537
    .line 538
    :try_start_5
    filled-new-array {v7, v11}, [Ljava/lang/Object;

    .line 539
    .line 540
    .line 541
    move-result-object v9

    .line 542
    invoke-virtual {v3, v10, v9}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 543
    .line 544
    .line 545
    new-instance v3, Ljava/lang/StringBuilder;

    .line 546
    .line 547
    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 548
    .line 549
    .line 550
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 551
    .line 552
    .line 553
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 554
    .line 555
    .line 556
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 557
    .line 558
    .line 559
    move-result-object v0

    .line 560
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_5
    .catch Ljava/lang/NoSuchMethodException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    .line 561
    .line 562
    .line 563
    goto/16 :goto_1d

    .line 564
    .line 565
    :catchall_3
    :goto_17
    move-object/from16 v19, v9

    .line 566
    .line 567
    goto :goto_18

    .line 568
    :catch_0
    move-object/from16 v19, v9

    .line 569
    .line 570
    :catch_1
    :try_start_6
    filled-new-array {v5}, [Ljava/lang/Class;

    .line 571
    .line 572
    .line 573
    move-result-object v0

    .line 574
    invoke-virtual {v14, v1, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 575
    .line 576
    .line 577
    move-result-object v0

    .line 578
    filled-new-array {v7}, [Ljava/lang/Object;

    .line 579
    .line 580
    .line 581
    move-result-object v3

    .line 582
    invoke-virtual {v0, v10, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    .line 583
    .line 584
    .line 585
    :try_start_7
    new-instance v0, Ljava/lang/StringBuilder;

    .line 586
    .line 587
    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 588
    .line 589
    .line 590
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 591
    .line 592
    .line 593
    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 594
    .line 595
    .line 596
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 597
    .line 598
    .line 599
    move-result-object v0

    .line 600
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    .line 601
    .line 602
    .line 603
    :catchall_4
    const/4 v0, 0x1

    .line 604
    goto :goto_19

    .line 605
    :cond_23
    move-object/from16 v18, v3

    .line 606
    .line 607
    move-object/from16 v19, v9

    .line 608
    .line 609
    :catchall_5
    :goto_18
    const/4 v0, 0x0

    .line 610
    :goto_19
    move v3, v0

    .line 611
    goto :goto_1a

    .line 612
    :catchall_6
    move-object/from16 v18, v3

    .line 613
    .line 614
    goto :goto_17

    .line 615
    :goto_1a
    :try_start_8
    const-string v0, "android.app.ActivityManager"

    .line 616
    .line 617
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    .line 618
    .line 619
    .line 620
    move-result-object v0

    .line 621
    const-string v4, "getService"

    .line 622
    .line 623
    const/4 v8, 0x0

    .line 624
    invoke-virtual {v0, v4, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 625
    .line 626
    .line 627
    move-result-object v0

    .line 628
    invoke-virtual {v0, v8, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 629
    .line 630
    .line 631
    move-result-object v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_7

    .line 632
    if-eqz v0, :cond_25

    .line 633
    .line 634
    :try_start_9
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 635
    .line 636
    .line 637
    move-result-object v4

    .line 638
    filled-new-array {v5, v15}, [Ljava/lang/Class;

    .line 639
    .line 640
    .line 641
    move-result-object v8

    .line 642
    invoke-virtual {v4, v1, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 643
    .line 644
    .line 645
    move-result-object v4

    .line 646
    filled-new-array {v7, v11}, [Ljava/lang/Object;

    .line 647
    .line 648
    .line 649
    move-result-object v8

    .line 650
    invoke-virtual {v4, v0, v8}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_9
    .catch Ljava/lang/NoSuchMethodException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    .line 651
    .line 652
    .line 653
    goto :goto_1b

    .line 654
    :catchall_7
    move-exception v0

    .line 655
    move-object/from16 v4, v19

    .line 656
    .line 657
    goto :goto_1c

    .line 658
    :catch_2
    :try_start_a
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    .line 659
    .line 660
    .line 661
    move-result-object v4

    .line 662
    filled-new-array {v5, v15}, [Ljava/lang/Class;

    .line 663
    .line 664
    .line 665
    move-result-object v5

    .line 666
    invoke-virtual {v4, v2, v5}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    .line 667
    .line 668
    .line 669
    move-result-object v4

    .line 670
    filled-new-array {v7, v11}, [Ljava/lang/Object;

    .line 671
    .line 672
    .line 673
    move-result-object v5

    .line 674
    invoke-virtual {v4, v0, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 675
    .line 676
    .line 677
    :goto_1b
    new-instance v0, Ljava/lang/StringBuilder;

    .line 678
    .line 679
    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 680
    .line 681
    .line 682
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 683
    .line 684
    .line 685
    move-object/from16 v4, v19

    .line 686
    .line 687
    :try_start_b
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 688
    .line 689
    .line 690
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 691
    .line 692
    .line 693
    move-result-object v0

    .line 694
    invoke-static {v12, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    .line 695
    .line 696
    .line 697
    goto :goto_1d

    .line 698
    :catchall_8
    move-exception v0

    .line 699
    :goto_1c
    if-nez v3, :cond_25

    .line 700
    .line 701
    new-instance v3, Ljava/lang/StringBuilder;

    .line 702
    .line 703
    const-string v5, "forceStop failed for "

    .line 704
    .line 705
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 706
    .line 707
    .line 708
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 709
    .line 710
    .line 711
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 712
    .line 713
    .line 714
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 715
    .line 716
    .line 717
    move-result-object v3

    .line 718
    invoke-static {v12, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 719
    .line 720
    .line 721
    goto :goto_1d

    .line 722
    :cond_24
    move-object/from16 v18, v3

    .line 723
    .line 724
    move-object/from16 v17, v10

    .line 725
    .line 726
    :cond_25
    :goto_1d
    move/from16 v4, p0

    .line 727
    .line 728
    move/from16 v0, v16

    .line 729
    .line 730
    move-object/from16 v10, v17

    .line 731
    .line 732
    move-object/from16 v3, v18

    .line 733
    .line 734
    const/4 v5, 0x1

    .line 735
    const/4 v6, 0x0

    .line 736
    goto/16 :goto_16

    .line 737
    .line 738
    :cond_26
    :goto_1e
    return-void
.end method

.method public static b()Landroid/content/Context;
    .locals 3

    .line 1
    sget-object v0, Lcom/kousei/framework/o0;->q:Landroid/content/Context;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-object v0

    .line 6
    :cond_0
    invoke-static {}, Landroid/app/ActivityThread;->currentApplication()Landroid/app/Application;

    .line 7
    .line 8
    .line 9
    move-result-object v0

    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    return-object v0

    .line 13
    :cond_1
    :try_start_0
    invoke-static {}, Landroid/app/ActivityThread;->currentActivityThread()Landroid/app/ActivityThread;

    .line 14
    .line 15
    .line 16
    move-result-object v0

    .line 17
    if-eqz v0, :cond_2

    .line 18
    .line 19
    invoke-virtual {v0}, Landroid/app/ActivityThread;->getSystemContext()Landroid/app/ContextImpl;

    .line 20
    .line 21
    .line 22
    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 23
    return-object v0

    .line 24
    :catchall_0
    move-exception v0

    .line 25
    const-string v1, "TrickyStoreSettings"

    .line 26
    .line 27
    const-string v2, "Failed to obtain system context"

    .line 28
    .line 29
    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 30
    .line 31
    .line 32
    :cond_2
    const/4 v0, 0x0

    .line 33
    return-object v0
.end method

.method public static e()V
    .locals 4

    .line 1
    sget-object v0, Lcom/kousei/framework/o0;->r:Lcom/kousei/framework/o0;

    .line 2
    .line 3
    if-eqz v0, :cond_0

    .line 4
    .line 5
    return-void

    .line 6
    :cond_0
    const-class v0, Lcom/kousei/framework/o0;

    .line 7
    .line 8
    monitor-enter v0

    .line 9
    :try_start_0
    sget-object v1, Lcom/kousei/framework/o0;->r:Lcom/kousei/framework/o0;

    .line 10
    .line 11
    if-eqz v1, :cond_1

    .line 12
    .line 13
    monitor-exit v0

    .line 14
    return-void

    .line 15
    :catchall_0
    move-exception v1

    .line 16
    goto :goto_0

    .line 17
    :cond_1
    new-instance v1, Lcom/kousei/framework/o0;

    .line 18
    .line 19
    invoke-direct {v1}, Lcom/kousei/framework/o0;-><init>()V

    .line 20
    .line 21
    .line 22
    sput-object v1, Lcom/kousei/framework/o0;->r:Lcom/kousei/framework/o0;

    .line 23
    .line 24
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 25
    sget-object v0, Lcom/kousei/framework/o0;->r:Lcom/kousei/framework/o0;

    .line 26
    .line 27
    const/4 v1, 0x1

    .line 28
    iput-boolean v1, v0, Lcom/kousei/framework/o0;->c:Z

    .line 29
    .line 30
    new-instance v1, Ljava/lang/Thread;

    .line 31
    .line 32
    new-instance v2, Lcom/kousei/framework/a;

    .line 33
    .line 34
    const/4 v3, 0x3

    .line 35
    invoke-direct {v2, v0, v3}, Lcom/kousei/framework/a;-><init>(Ljava/lang/Object;I)V

    .line 36
    .line 37
    .line 38
    const-string v0, "TrickyStoreInit"

    .line 39
    .line 40
    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 41
    .line 42
    .line 43
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 44
    .line 45
    .line 46
    return-void

    .line 47
    :goto_0
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 48
    throw v1
.end method

.method public static f()Z
    .locals 6

    .line 1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    .line 2
    .line 3
    .line 4
    move-result-wide v0

    .line 5
    sget-wide v2, Lcom/kousei/framework/o0;->p:J

    .line 6
    .line 7
    sub-long v2, v0, v2

    .line 8
    .line 9
    const-wide/16 v4, 0x7d0

    .line 10
    .line 11
    cmp-long v2, v2, v4

    .line 12
    .line 13
    if-lez v2, :cond_2

    .line 14
    .line 15
    sput-wide v0, Lcom/kousei/framework/o0;->p:J

    .line 16
    .line 17
    const-string v0, "kaorios_debug"

    .line 18
    .line 19
    invoke-static {v0}, Lcom/kousei/framework/o0;->k(Ljava/lang/String;)Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object v0

    .line 23
    const-string v1, "1"

    .line 24
    .line 25
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v1

    .line 29
    if-nez v1, :cond_1

    .line 30
    .line 31
    const-string v1, "true"

    .line 32
    .line 33
    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result v0

    .line 37
    if-eqz v0, :cond_0

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_0
    const/4 v0, 0x0

    .line 41
    goto :goto_1

    .line 42
    :cond_1
    :goto_0
    const/4 v0, 0x1

    .line 43
    :goto_1
    sput-boolean v0, Lcom/kousei/framework/o0;->o:Z

    .line 44
    .line 45
    :cond_2
    sget-boolean v0, Lcom/kousei/framework/o0;->o:Z

    .line 46
    .line 47
    return v0
.end method

.method public static h(Landroid/content/ContentResolver;)Z
    .locals 4

    .line 1
    const/4 v0, 0x0

    .line 2
    if-nez p0, :cond_0

    .line 3
    .line 4
    return v0

    .line 5
    :cond_0
    const-string v1, "kaorios_time"

    .line 6
    .line 7
    invoke-static {p0, v1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 8
    .line 9
    .line 10
    move-result-object v2

    .line 11
    const-string v3, "1"

    .line 12
    .line 13
    if-eqz v2, :cond_1

    .line 14
    .line 15
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    .line 16
    .line 17
    .line 18
    move-result v2

    .line 19
    if-eqz v2, :cond_2

    .line 20
    .line 21
    :cond_1
    invoke-static {p0, v1, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 22
    .line 23
    .line 24
    move-result v1

    .line 25
    if-nez v1, :cond_2

    .line 26
    .line 27
    return v0

    .line 28
    :cond_2
    const-string v0, "kaorios_secure_flag_work"

    .line 29
    .line 30
    invoke-static {p0, v0, v3}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 31
    .line 32
    .line 33
    const/4 p0, 0x1

    .line 34
    return p0
.end method

.method public static i(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0, p0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public static j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1
    const/4 v0, 0x0

    .line 2
    :try_start_0
    invoke-static {p0, p1}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 3
    .line 4
    .line 5
    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 6
    goto :goto_0

    .line 7
    :catchall_0
    move-object v1, v0

    .line 8
    :goto_0
    const-string v2, "kaorios_target_txt"

    .line 9
    .line 10
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 11
    .line 12
    .line 13
    move-result v2

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    const-string p1, "spoof_trickystore_target"

    .line 17
    .line 18
    goto :goto_1

    .line 19
    :cond_0
    const-string v2, "kaorios_keybox_xml"

    .line 20
    .line 21
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 22
    .line 23
    .line 24
    move-result v2

    .line 25
    if-eqz v2, :cond_1

    .line 26
    .line 27
    const-string p1, "spoof_trickystore_keybox"

    .line 28
    .line 29
    goto :goto_1

    .line 30
    :cond_1
    const-string v2, "kaorios_security_patch"

    .line 31
    .line 32
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 33
    .line 34
    .line 35
    move-result v2

    .line 36
    if-eqz v2, :cond_2

    .line 37
    .line 38
    const-string p1, "spoof_trickystore_patch"

    .line 39
    .line 40
    goto :goto_1

    .line 41
    :cond_2
    const-string v2, "kaorios_pif_json"

    .line 42
    .line 43
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 44
    .line 45
    .line 46
    move-result p1

    .line 47
    if-eqz p1, :cond_3

    .line 48
    .line 49
    const-string p1, "spoof_pif_config"

    .line 50
    .line 51
    goto :goto_1

    .line 52
    :cond_3
    move-object p1, v0

    .line 53
    :goto_1
    if-eqz p1, :cond_5

    .line 54
    .line 55
    if-eqz v1, :cond_4

    .line 56
    .line 57
    goto :goto_2

    .line 58
    :cond_4
    :try_start_1
    invoke-static {p0, p1}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 59
    .line 60
    .line 61
    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 62
    :catchall_1
    return-object v0

    .line 63
    :cond_5
    :goto_2
    return-object v1
.end method

.method public static k(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 2
    .line 3
    .line 4
    move-result-object v0

    .line 5
    if-nez v0, :cond_0

    .line 6
    .line 7
    const/4 p0, 0x0

    .line 8
    return-object p0

    .line 9
    :cond_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    invoke-static {v0, p0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 14
    .line 15
    .line 16
    move-result-object p0

    .line 17
    return-object p0
.end method

.method public static l(Landroid/content/ContentResolver;)Lcom/kousei/framework/n0;
    .locals 11

    .line 1
    const-string v0, "kaorios_security_patch"

    .line 2
    .line 3
    const-string v1, "kaorios_pif_json"

    .line 4
    .line 5
    const-string v2, "kaorios_target_txt"

    .line 6
    .line 7
    const-string v3, "kaorios_keybox_xml"

    .line 8
    .line 9
    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    .line 10
    .line 11
    .line 12
    move-result-object v0

    .line 13
    const-string v1, "spoof_trickystore_patch"

    .line 14
    .line 15
    const-string v2, "spoof_pif_config"

    .line 16
    .line 17
    const-string v3, "spoof_trickystore_target"

    .line 18
    .line 19
    const-string v4, "spoof_trickystore_keybox"

    .line 20
    .line 21
    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    .line 22
    .line 23
    .line 24
    move-result-object v1

    .line 25
    const/4 v2, 0x0

    .line 26
    move v3, v2

    .line 27
    move v4, v3

    .line 28
    :goto_0
    const/4 v5, 0x4

    .line 29
    if-ge v3, v5, :cond_a

    .line 30
    .line 31
    aget-object v5, v0, v3

    .line 32
    .line 33
    aget-object v6, v1, v3

    .line 34
    .line 35
    if-eqz v5, :cond_8

    .line 36
    .line 37
    if-nez v6, :cond_0

    .line 38
    .line 39
    goto :goto_6

    .line 40
    :cond_0
    :try_start_0
    invoke-static {p0, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 41
    .line 42
    .line 43
    move-result-object v7

    .line 44
    invoke-static {p0, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 45
    .line 46
    .line 47
    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    if-nez v7, :cond_1

    .line 49
    .line 50
    if-nez v8, :cond_1

    .line 51
    .line 52
    goto :goto_7

    .line 53
    :cond_1
    if-nez v7, :cond_2

    .line 54
    .line 55
    const/4 v9, 0x1

    .line 56
    goto :goto_1

    .line 57
    :cond_2
    move v9, v2

    .line 58
    :goto_1
    if-eqz v9, :cond_3

    .line 59
    .line 60
    move-object v10, v8

    .line 61
    goto :goto_2

    .line 62
    :cond_3
    move-object v10, v7

    .line 63
    :goto_2
    if-eqz v9, :cond_4

    .line 64
    .line 65
    goto :goto_3

    .line 66
    :cond_4
    move-object v7, v8

    .line 67
    :goto_3
    if-eqz v10, :cond_9

    .line 68
    .line 69
    invoke-virtual {v10, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v7

    .line 73
    if-eqz v7, :cond_5

    .line 74
    .line 75
    goto :goto_7

    .line 76
    :cond_5
    if-eqz v9, :cond_6

    .line 77
    .line 78
    :try_start_1
    invoke-static {p0, v5, v10}, Landroid/provider/Settings$Global;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 79
    .line 80
    .line 81
    move-result v7

    .line 82
    goto :goto_4

    .line 83
    :cond_6
    invoke-static {p0, v6, v10}, Landroid/provider/Settings$Secure;->putString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Z

    .line 84
    .line 85
    .line 86
    move-result v7

    .line 87
    :goto_4
    if-eqz v9, :cond_7

    .line 88
    .line 89
    invoke-static {p0, v5}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 90
    .line 91
    .line 92
    move-result-object v5

    .line 93
    goto :goto_5

    .line 94
    :cond_7
    invoke-static {p0, v6}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 95
    .line 96
    .line 97
    move-result-object v5

    .line 98
    :goto_5
    if-eqz v7, :cond_8

    .line 99
    .line 100
    invoke-virtual {v10, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 101
    .line 102
    .line 103
    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 104
    if-nez v5, :cond_9

    .line 105
    .line 106
    :catchall_0
    :cond_8
    :goto_6
    add-int/lit8 v4, v4, 0x1

    .line 107
    .line 108
    :cond_9
    :goto_7
    add-int/lit8 v3, v3, 0x1

    .line 109
    .line 110
    goto :goto_0

    .line 111
    :cond_a
    new-instance p0, Lcom/kousei/framework/n0;

    .line 112
    .line 113
    invoke-direct {p0, v4}, Lcom/kousei/framework/n0;-><init>(I)V

    .line 114
    .line 115
    .line 116
    return-object p0
.end method


# virtual methods
.method public final c()Ljava/lang/String;
    .locals 2

    .line 1
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->o()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 9
    .line 10
    const-string v1, "gen"

    .line 11
    .line 12
    if-eqz v0, :cond_1

    .line 13
    .line 14
    iget-object v0, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 15
    .line 16
    if-eqz v0, :cond_3

    .line 17
    .line 18
    iget-object p0, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 19
    .line 20
    return-object p0

    .line 21
    :cond_1
    const-string p0, "kaorios_keybox_apply_all_mode"

    .line 22
    .line 23
    invoke-static {p0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object p0

    .line 27
    if-eqz p0, :cond_3

    .line 28
    .line 29
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 30
    .line 31
    .line 32
    move-result-object p0

    .line 33
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 34
    .line 35
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object p0

    .line 39
    const-string v0, "leaf"

    .line 40
    .line 41
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 42
    .line 43
    .line 44
    move-result v0

    .line 45
    if-nez v0, :cond_2

    .line 46
    .line 47
    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 48
    .line 49
    .line 50
    move-result v0

    .line 51
    if-nez v0, :cond_2

    .line 52
    .line 53
    const-string v0, "auto"

    .line 54
    .line 55
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 56
    .line 57
    .line 58
    move-result v0

    .line 59
    if-eqz v0, :cond_3

    .line 60
    .line 61
    :cond_2
    return-object p0

    .line 62
    :cond_3
    return-object v1
.end method

.method public final d()Ljava/lang/String;
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->o()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-object p0, p0, Lcom/kousei/framework/o0;->d:Ljava/lang/String;

    .line 13
    .line 14
    goto :goto_0

    .line 15
    :cond_1
    const-string p0, "kaorios_target_txt"

    .line 16
    .line 17
    invoke-static {p0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    :goto_0
    if-nez p0, :cond_2

    .line 22
    .line 23
    const-string p0, "target"

    .line 24
    .line 25
    invoke-static {p0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 26
    .line 27
    .line 28
    move-result-object p0

    .line 29
    :cond_2
    return-object p0
.end method

.method public final g()Z
    .locals 1

    .line 1
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 2
    .line 3
    if-nez v0, :cond_0

    .line 4
    .line 5
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->o()V

    .line 6
    .line 7
    .line 8
    :cond_0
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 9
    .line 10
    if-eqz v0, :cond_1

    .line 11
    .line 12
    iget-boolean p0, p0, Lcom/kousei/framework/o0;->j:Z

    .line 13
    .line 14
    return p0

    .line 15
    :cond_1
    const-string p0, "kaorios_keybox_apply_all"

    .line 16
    .line 17
    invoke-static {p0}, Lcom/kousei/framework/o0;->i(Ljava/lang/String;)Ljava/lang/String;

    .line 18
    .line 19
    .line 20
    move-result-object p0

    .line 21
    if-eqz p0, :cond_3

    .line 22
    .line 23
    const-string v0, "1"

    .line 24
    .line 25
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 26
    .line 27
    .line 28
    move-result v0

    .line 29
    if-nez v0, :cond_3

    .line 30
    .line 31
    const-string v0, "true"

    .line 32
    .line 33
    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 34
    .line 35
    .line 36
    move-result p0

    .line 37
    if-eqz p0, :cond_2

    .line 38
    .line 39
    goto :goto_0

    .line 40
    :cond_2
    const/4 p0, 0x0

    .line 41
    return p0

    .line 42
    :cond_3
    :goto_0
    const/4 p0, 0x1

    .line 43
    return p0
.end method

.method public final m(Landroid/content/ContentResolver;Landroid/net/Uri;)V
    .locals 1

    .line 1
    :try_start_0
    iget-object p0, p0, Lcom/kousei/framework/o0;->m:Lcom/kousei/framework/l0;

    .line 2
    .line 3
    const/4 v0, 0x0

    .line 4
    invoke-virtual {p1, p2, v0, p0}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 5
    .line 6
    .line 7
    return-void

    .line 8
    :catch_0
    move-exception p0

    .line 9
    new-instance p1, Ljava/lang/StringBuilder;

    .line 10
    .line 11
    const-string v0, "Failed to observe "

    .line 12
    .line 13
    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 14
    .line 15
    .line 16
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    .line 17
    .line 18
    .line 19
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 20
    .line 21
    .line 22
    move-result-object p1

    .line 23
    const-string p2, "TrickyStoreSettings"

    .line 24
    .line 25
    invoke-static {p2, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 26
    .line 27
    .line 28
    return-void
.end method

.method public final n(Landroid/content/ContentResolver;)V
    .locals 4

    .line 1
    const-string v0, "kaorios_target_txt"

    .line 2
    .line 3
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 4
    .line 5
    .line 6
    move-result-object v0

    .line 7
    iput-object v0, p0, Lcom/kousei/framework/o0;->d:Ljava/lang/String;

    .line 8
    .line 9
    iget-object v0, p0, Lcom/kousei/framework/o0;->d:Ljava/lang/String;

    .line 10
    .line 11
    if-nez v0, :cond_0

    .line 12
    .line 13
    const-string v0, "target"

    .line 14
    .line 15
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 16
    .line 17
    .line 18
    move-result-object v0

    .line 19
    iput-object v0, p0, Lcom/kousei/framework/o0;->d:Ljava/lang/String;

    .line 20
    .line 21
    :cond_0
    const-string v0, "kaorios_keybox_xml"

    .line 22
    .line 23
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 24
    .line 25
    .line 26
    move-result-object v0

    .line 27
    iput-object v0, p0, Lcom/kousei/framework/o0;->e:Ljava/lang/String;

    .line 28
    .line 29
    iget-object v0, p0, Lcom/kousei/framework/o0;->e:Ljava/lang/String;

    .line 30
    .line 31
    if-nez v0, :cond_1

    .line 32
    .line 33
    const-string v0, "keybox"

    .line 34
    .line 35
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 36
    .line 37
    .line 38
    move-result-object v0

    .line 39
    iput-object v0, p0, Lcom/kousei/framework/o0;->e:Ljava/lang/String;

    .line 40
    .line 41
    :cond_1
    const-string v0, "kaorios_security_patch"

    .line 42
    .line 43
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 44
    .line 45
    .line 46
    move-result-object v0

    .line 47
    iput-object v0, p0, Lcom/kousei/framework/o0;->f:Ljava/lang/String;

    .line 48
    .line 49
    iget-object v0, p0, Lcom/kousei/framework/o0;->f:Ljava/lang/String;

    .line 50
    .line 51
    if-nez v0, :cond_2

    .line 52
    .line 53
    const-string v0, "patch"

    .line 54
    .line 55
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 56
    .line 57
    .line 58
    move-result-object v0

    .line 59
    iput-object v0, p0, Lcom/kousei/framework/o0;->f:Ljava/lang/String;

    .line 60
    .line 61
    :cond_2
    const-string v0, "kaorios_always_strong"

    .line 62
    .line 63
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 64
    .line 65
    .line 66
    move-result-object v0

    .line 67
    const-string v1, "1"

    .line 68
    .line 69
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 70
    .line 71
    .line 72
    move-result v2

    .line 73
    const-string v3, "true"

    .line 74
    .line 75
    if-nez v2, :cond_3

    .line 76
    .line 77
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 78
    .line 79
    .line 80
    move-result v0

    .line 81
    :cond_3
    const-string v0, "kaorios_hma_config"

    .line 82
    .line 83
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 84
    .line 85
    .line 86
    const-string v0, "kaorios_advanced_features"

    .line 87
    .line 88
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 89
    .line 90
    .line 91
    move-result-object v0

    .line 92
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 93
    .line 94
    .line 95
    move-result v2

    .line 96
    if-nez v2, :cond_4

    .line 97
    .line 98
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 99
    .line 100
    .line 101
    move-result v0

    .line 102
    :cond_4
    const-string v0, "kaorios_keybox_active_profile"

    .line 103
    .line 104
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 105
    .line 106
    .line 107
    move-result-object v0

    .line 108
    if-eqz v0, :cond_5

    .line 109
    .line 110
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 111
    .line 112
    .line 113
    move-result-object v0

    .line 114
    const-string v2, "rkp"

    .line 115
    .line 116
    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 117
    .line 118
    .line 119
    move-result v0

    .line 120
    if-eqz v0, :cond_5

    .line 121
    .line 122
    goto :goto_0

    .line 123
    :cond_5
    const-string v2, "hw"

    .line 124
    .line 125
    :goto_0
    iput-object v2, p0, Lcom/kousei/framework/o0;->g:Ljava/lang/String;

    .line 126
    .line 127
    const-string v0, "kaorios_keybox_hw_xml"

    .line 128
    .line 129
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v0

    .line 133
    iput-object v0, p0, Lcom/kousei/framework/o0;->h:Ljava/lang/String;

    .line 134
    .line 135
    const-string v0, "kaorios_keybox_rkp_xml"

    .line 136
    .line 137
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 138
    .line 139
    .line 140
    move-result-object v0

    .line 141
    iput-object v0, p0, Lcom/kousei/framework/o0;->i:Ljava/lang/String;

    .line 142
    .line 143
    const-string v0, "kaorios_keybox_apply_all"

    .line 144
    .line 145
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 146
    .line 147
    .line 148
    move-result-object v0

    .line 149
    if-eqz v0, :cond_7

    .line 150
    .line 151
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 152
    .line 153
    .line 154
    move-result v1

    .line 155
    if-nez v1, :cond_7

    .line 156
    .line 157
    invoke-virtual {v3, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    .line 158
    .line 159
    .line 160
    move-result v0

    .line 161
    if-eqz v0, :cond_6

    .line 162
    .line 163
    goto :goto_1

    .line 164
    :cond_6
    const/4 v0, 0x0

    .line 165
    goto :goto_2

    .line 166
    :cond_7
    :goto_1
    const/4 v0, 0x1

    .line 167
    :goto_2
    iput-boolean v0, p0, Lcom/kousei/framework/o0;->j:Z

    .line 168
    .line 169
    const-string v0, "kaorios_keybox_apply_all_mode"

    .line 170
    .line 171
    invoke-static {p1, v0}, Lcom/kousei/framework/o0;->j(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    .line 172
    .line 173
    .line 174
    move-result-object p1

    .line 175
    const-string v0, "gen"

    .line 176
    .line 177
    if-eqz p1, :cond_a

    .line 178
    .line 179
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    .line 180
    .line 181
    .line 182
    move-result-object p1

    .line 183
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    .line 184
    .line 185
    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    .line 186
    .line 187
    .line 188
    move-result-object p1

    .line 189
    const-string v1, "leaf"

    .line 190
    .line 191
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 192
    .line 193
    .line 194
    move-result v1

    .line 195
    if-nez v1, :cond_9

    .line 196
    .line 197
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 198
    .line 199
    .line 200
    move-result v1

    .line 201
    if-nez v1, :cond_9

    .line 202
    .line 203
    const-string v1, "auto"

    .line 204
    .line 205
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 206
    .line 207
    .line 208
    move-result v1

    .line 209
    if-eqz v1, :cond_8

    .line 210
    .line 211
    goto :goto_3

    .line 212
    :cond_8
    iput-object v0, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 213
    .line 214
    return-void

    .line 215
    :cond_9
    :goto_3
    iput-object p1, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 216
    .line 217
    return-void

    .line 218
    :cond_a
    iput-object v0, p0, Lcom/kousei/framework/o0;->k:Ljava/lang/String;

    .line 219
    .line 220
    return-void
.end method

.method public final declared-synchronized o()V
    .locals 4

    .line 1
    monitor-enter p0

    .line 2
    :try_start_0
    iget-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3
    .line 4
    if-eqz v0, :cond_0

    .line 5
    .line 6
    monitor-exit p0

    .line 7
    return-void

    .line 8
    :cond_0
    :try_start_1
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 9
    .line 10
    .line 11
    move-result-object v0

    .line 12
    if-nez v0, :cond_1

    .line 13
    .line 14
    const-string v0, "TrickyStoreSettings"

    .line 15
    .line 16
    const-string v1, "No context yet, reading Settings live until observing starts"

    .line 17
    .line 18
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 19
    .line 20
    .line 21
    monitor-exit p0

    .line 22
    return-void

    .line 23
    :catchall_0
    move-exception v0

    .line 24
    goto/16 :goto_1

    .line 25
    .line 26
    :cond_1
    :try_start_2
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 27
    .line 28
    .line 29
    move-result-object v0

    .line 30
    new-instance v1, Landroid/os/HandlerThread;

    .line 31
    .line 32
    const-string v2, "TrickyStoreSettings"

    .line 33
    .line 34
    invoke-direct {v1, v2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 35
    .line 36
    .line 37
    iput-object v1, p0, Lcom/kousei/framework/o0;->l:Landroid/os/HandlerThread;

    .line 38
    .line 39
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 40
    .line 41
    .line 42
    new-instance v1, Landroid/os/Handler;

    .line 43
    .line 44
    iget-object v2, p0, Lcom/kousei/framework/o0;->l:Landroid/os/HandlerThread;

    .line 45
    .line 46
    invoke-virtual {v2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    .line 47
    .line 48
    .line 49
    move-result-object v2

    .line 50
    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 51
    .line 52
    .line 53
    new-instance v2, Lcom/kousei/framework/l0;

    .line 54
    .line 55
    invoke-direct {v2, p0, v1, v0}, Lcom/kousei/framework/l0;-><init>(Lcom/kousei/framework/o0;Landroid/os/Handler;Landroid/content/ContentResolver;)V

    .line 56
    .line 57
    .line 58
    iput-object v2, p0, Lcom/kousei/framework/o0;->m:Lcom/kousei/framework/l0;

    .line 59
    .line 60
    sget-object v1, Lcom/kousei/framework/o0;->n:[Ljava/lang/String;

    .line 61
    .line 62
    const/4 v2, 0x0

    .line 63
    :goto_0
    const/16 v3, 0xe

    .line 64
    .line 65
    if-ge v2, v3, :cond_2

    .line 66
    .line 67
    aget-object v3, v1, v2

    .line 68
    .line 69
    invoke-static {v3}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 70
    .line 71
    .line 72
    move-result-object v3

    .line 73
    invoke-virtual {p0, v0, v3}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 74
    .line 75
    .line 76
    add-int/lit8 v2, v2, 0x1

    .line 77
    .line 78
    goto :goto_0

    .line 79
    :cond_2
    const-string v1, "spoof_trickystore_target"

    .line 80
    .line 81
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 82
    .line 83
    .line 84
    move-result-object v1

    .line 85
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 86
    .line 87
    .line 88
    const-string v1, "spoof_trickystore_keybox"

    .line 89
    .line 90
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 91
    .line 92
    .line 93
    move-result-object v1

    .line 94
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 95
    .line 96
    .line 97
    const-string v1, "spoof_trickystore_patch"

    .line 98
    .line 99
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 100
    .line 101
    .line 102
    move-result-object v1

    .line 103
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 104
    .line 105
    .line 106
    iget-boolean v1, p0, Lcom/kousei/framework/o0;->c:Z

    .line 107
    .line 108
    if-eqz v1, :cond_3

    .line 109
    .line 110
    const-string v1, "kaorios_pif_json"

    .line 111
    .line 112
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 113
    .line 114
    .line 115
    move-result-object v1

    .line 116
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 117
    .line 118
    .line 119
    const-string v1, "kaorios_gameprops_json"

    .line 120
    .line 121
    invoke-static {v1}, Landroid/provider/Settings$Global;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 122
    .line 123
    .line 124
    move-result-object v1

    .line 125
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 126
    .line 127
    .line 128
    const-string v1, "spoof_pif_config"

    .line 129
    .line 130
    invoke-static {v1}, Landroid/provider/Settings$Secure;->getUriFor(Ljava/lang/String;)Landroid/net/Uri;

    .line 131
    .line 132
    .line 133
    move-result-object v1

    .line 134
    invoke-virtual {p0, v0, v1}, Lcom/kousei/framework/o0;->m(Landroid/content/ContentResolver;Landroid/net/Uri;)V

    .line 135
    .line 136
    .line 137
    :cond_3
    invoke-virtual {p0, v0}, Lcom/kousei/framework/o0;->n(Landroid/content/ContentResolver;)V

    .line 138
    .line 139
    .line 140
    const/4 v0, 0x1

    .line 141
    iput-boolean v0, p0, Lcom/kousei/framework/o0;->b:Z

    .line 142
    .line 143
    const-string v0, "TrickyStoreSettings"

    .line 144
    .line 145
    const-string v1, "Observing Settings.Global for TrickyStore keys"

    .line 146
    .line 147
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 148
    .line 149
    .line 150
    monitor-exit p0

    .line 151
    return-void

    .line 152
    :goto_1
    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 153
    throw v0
.end method
