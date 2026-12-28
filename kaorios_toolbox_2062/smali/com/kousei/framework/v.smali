.class public final Lcom/kousei/framework/v;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"


# static fields
.field public static final h:Lcom/kousei/framework/v;


# instance fields
.field public final a:Ljava/util/Map;

.field public final b:Ljava/util/Map;

.field public final c:Ljava/util/Map;

.field public final d:Ljava/util/Set;

.field public final e:Ljava/util/Set;

.field public final f:Z

.field public final g:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1
    new-instance v0, Lcom/kousei/framework/v;

    .line 2
    .line 3
    invoke-direct {v0}, Lcom/kousei/framework/v;-><init>()V

    .line 4
    .line 5
    .line 6
    sput-object v0, Lcom/kousei/framework/v;->h:Lcom/kousei/framework/v;

    .line 7
    .line 8
    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 492
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 493
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object v0, p0, Lcom/kousei/framework/v;->a:Ljava/util/Map;

    .line 494
    iput-object v0, p0, Lcom/kousei/framework/v;->b:Ljava/util/Map;

    .line 495
    iput-object v0, p0, Lcom/kousei/framework/v;->c:Ljava/util/Map;

    .line 496
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    iput-object v0, p0, Lcom/kousei/framework/v;->d:Ljava/util/Set;

    .line 497
    iput-object v0, p0, Lcom/kousei/framework/v;->e:Ljava/util/Set;

    const/4 v0, 0x1

    .line 498
    iput-boolean v0, p0, Lcom/kousei/framework/v;->f:Z

    const-wide v0, -0xd0ef07f661e1L

    .line 499
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    const-wide v0, -0xd0d007f661e1L

    .line 500
    invoke-static {v0, v1}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/kousei/framework/v;->g:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 16

    .line 1
    move-object/from16 v0, p0

    .line 2
    .line 3
    move-object/from16 v1, p1

    .line 4
    .line 5
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    const/4 v2, 0x0

    .line 9
    if-eqz v1, :cond_0

    .line 10
    .line 11
    const-wide v3, -0xd0c507f661e1L

    .line 12
    .line 13
    .line 14
    .line 15
    .line 16
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 17
    .line 18
    .line 19
    move-result-object v3

    .line 20
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 21
    .line 22
    .line 23
    move-result-object v3

    .line 24
    goto :goto_0

    .line 25
    :cond_0
    move-object v3, v2

    .line 26
    :goto_0
    sget-object v4, Lcom/kousei/framework/y;->b:Ljava/util/Set;

    .line 27
    .line 28
    if-nez v3, :cond_1

    .line 29
    .line 30
    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 31
    .line 32
    goto :goto_2

    .line 33
    :cond_1
    new-instance v4, Ljava/util/HashMap;

    .line 34
    .line 35
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 36
    .line 37
    .line 38
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 39
    .line 40
    .line 41
    move-result-object v5

    .line 42
    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 43
    .line 44
    .line 45
    move-result v6

    .line 46
    if-eqz v6, :cond_2

    .line 47
    .line 48
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 49
    .line 50
    .line 51
    move-result-object v6

    .line 52
    check-cast v6, Ljava/lang/String;

    .line 53
    .line 54
    new-instance v7, Lcom/kousei/framework/u;

    .line 55
    .line 56
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 57
    .line 58
    .line 59
    move-result-object v8

    .line 60
    invoke-direct {v7, v8}, Lcom/kousei/framework/u;-><init>(Lorg/json/JSONObject;)V

    .line 61
    .line 62
    .line 63
    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    .line 65
    .line 66
    goto :goto_1

    .line 67
    :cond_2
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 68
    .line 69
    .line 70
    move-result-object v3

    .line 71
    :goto_2
    iput-object v3, v0, Lcom/kousei/framework/v;->a:Ljava/util/Map;

    .line 72
    .line 73
    if-eqz v1, :cond_3

    .line 74
    .line 75
    const-wide v3, -0xd0cb07f661e1L

    .line 76
    .line 77
    .line 78
    .line 79
    .line 80
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 81
    .line 82
    .line 83
    move-result-object v3

    .line 84
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 85
    .line 86
    .line 87
    move-result-object v3

    .line 88
    goto :goto_3

    .line 89
    :cond_3
    move-object v3, v2

    .line 90
    :goto_3
    if-nez v3, :cond_4

    .line 91
    .line 92
    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 93
    .line 94
    goto :goto_6

    .line 95
    :cond_4
    new-instance v4, Ljava/util/HashMap;

    .line 96
    .line 97
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 98
    .line 99
    .line 100
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 101
    .line 102
    .line 103
    move-result-object v5

    .line 104
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 105
    .line 106
    .line 107
    move-result v6

    .line 108
    if-eqz v6, :cond_6

    .line 109
    .line 110
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 111
    .line 112
    .line 113
    move-result-object v6

    .line 114
    check-cast v6, Ljava/lang/String;

    .line 115
    .line 116
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 117
    .line 118
    .line 119
    move-result-object v7

    .line 120
    if-nez v7, :cond_5

    .line 121
    .line 122
    move-object v7, v2

    .line 123
    goto :goto_5

    .line 124
    :cond_5
    const-wide v8, -0xd3a707f661e1L

    .line 125
    .line 126
    .line 127
    .line 128
    .line 129
    invoke-static {v8, v9}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 130
    .line 131
    .line 132
    move-result-object v8

    .line 133
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 134
    .line 135
    .line 136
    move-result-object v7

    .line 137
    :goto_5
    invoke-static {v7}, Lcom/kousei/framework/y;->k(Lorg/json/JSONArray;)Ljava/util/Set;

    .line 138
    .line 139
    .line 140
    move-result-object v7

    .line 141
    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    .line 143
    .line 144
    goto :goto_4

    .line 145
    :cond_6
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 146
    .line 147
    .line 148
    move-result-object v3

    .line 149
    :goto_6
    iput-object v3, v0, Lcom/kousei/framework/v;->b:Ljava/util/Map;

    .line 150
    .line 151
    if-eqz v1, :cond_7

    .line 152
    .line 153
    const-wide v3, -0xd03507f661e1L

    .line 154
    .line 155
    .line 156
    .line 157
    .line 158
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 159
    .line 160
    .line 161
    move-result-object v3

    .line 162
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 163
    .line 164
    .line 165
    move-result-object v3

    .line 166
    goto :goto_7

    .line 167
    :cond_7
    move-object v3, v2

    .line 168
    :goto_7
    if-nez v3, :cond_8

    .line 169
    .line 170
    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    .line 171
    .line 172
    goto/16 :goto_d

    .line 173
    .line 174
    :cond_8
    new-instance v4, Ljava/util/HashMap;

    .line 175
    .line 176
    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    .line 177
    .line 178
    .line 179
    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    .line 180
    .line 181
    .line 182
    move-result-object v5

    .line 183
    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    .line 184
    .line 185
    .line 186
    move-result v6

    .line 187
    if-eqz v6, :cond_f

    .line 188
    .line 189
    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    .line 190
    .line 191
    .line 192
    move-result-object v6

    .line 193
    check-cast v6, Ljava/lang/String;

    .line 194
    .line 195
    new-instance v7, Ljava/util/HashMap;

    .line 196
    .line 197
    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    .line 198
    .line 199
    .line 200
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    .line 201
    .line 202
    .line 203
    move-result-object v8

    .line 204
    if-nez v8, :cond_9

    .line 205
    .line 206
    move-object v8, v2

    .line 207
    goto :goto_9

    .line 208
    :cond_9
    const-wide v9, -0xd3af07f661e1L

    .line 209
    .line 210
    .line 211
    .line 212
    .line 213
    invoke-static {v9, v10}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 214
    .line 215
    .line 216
    move-result-object v9

    .line 217
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 218
    .line 219
    .line 220
    move-result-object v8

    .line 221
    :goto_9
    if-eqz v8, :cond_e

    .line 222
    .line 223
    const/4 v9, 0x0

    .line 224
    move v10, v9

    .line 225
    :goto_a
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    .line 226
    .line 227
    .line 228
    move-result v11

    .line 229
    if-ge v10, v11, :cond_e

    .line 230
    .line 231
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    .line 232
    .line 233
    .line 234
    move-result-object v11

    .line 235
    if-nez v11, :cond_a

    .line 236
    .line 237
    goto/16 :goto_c

    .line 238
    .line 239
    :cond_a
    const-wide v12, -0xd39a07f661e1L

    .line 240
    .line 241
    .line 242
    .line 243
    .line 244
    invoke-static {v12, v13}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 245
    .line 246
    .line 247
    move-result-object v12

    .line 248
    invoke-virtual {v11, v12, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 249
    .line 250
    .line 251
    move-result-object v12

    .line 252
    const-wide v13, -0xd38107f661e1L

    .line 253
    .line 254
    .line 255
    .line 256
    .line 257
    invoke-static {v13, v14}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 258
    .line 259
    .line 260
    move-result-object v13

    .line 261
    const-wide v14, -0xd38807f661e1L

    .line 262
    .line 263
    .line 264
    .line 265
    .line 266
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 267
    .line 268
    .line 269
    move-result-object v14

    .line 270
    invoke-virtual {v11, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 271
    .line 272
    .line 273
    move-result-object v13

    .line 274
    if-eqz v12, :cond_d

    .line 275
    .line 276
    const-wide v14, -0xd3fd07f661e1L

    .line 277
    .line 278
    .line 279
    .line 280
    .line 281
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 282
    .line 283
    .line 284
    move-result-object v14

    .line 285
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 286
    .line 287
    .line 288
    move-result v14

    .line 289
    if-nez v14, :cond_b

    .line 290
    .line 291
    const-wide v14, -0xd3e207f661e1L

    .line 292
    .line 293
    .line 294
    .line 295
    .line 296
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 297
    .line 298
    .line 299
    move-result-object v14

    .line 300
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 301
    .line 302
    .line 303
    move-result v14

    .line 304
    if-nez v14, :cond_b

    .line 305
    .line 306
    const-wide v14, -0xd3eb07f661e1L

    .line 307
    .line 308
    .line 309
    .line 310
    .line 311
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 312
    .line 313
    .line 314
    move-result-object v14

    .line 315
    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    .line 316
    .line 317
    .line 318
    move-result v14

    .line 319
    if-eqz v14, :cond_d

    .line 320
    .line 321
    :cond_b
    const-wide v14, -0xd3f107f661e1L

    .line 322
    .line 323
    .line 324
    .line 325
    .line 326
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 327
    .line 328
    .line 329
    move-result-object v14

    .line 330
    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    .line 331
    .line 332
    .line 333
    move-result v14

    .line 334
    if-eqz v14, :cond_c

    .line 335
    .line 336
    move-object v11, v2

    .line 337
    goto :goto_b

    .line 338
    :cond_c
    const-wide v14, -0xd3f707f661e1L

    .line 339
    .line 340
    .line 341
    .line 342
    .line 343
    invoke-static {v14, v15}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 344
    .line 345
    .line 346
    move-result-object v14

    .line 347
    invoke-virtual {v11, v14, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    .line 348
    .line 349
    .line 350
    move-result-object v11

    .line 351
    :goto_b
    new-instance v14, Ljava/lang/StringBuilder;

    .line 352
    .line 353
    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    .line 354
    .line 355
    .line 356
    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 357
    .line 358
    .line 359
    invoke-virtual {v14, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 360
    .line 361
    .line 362
    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 363
    .line 364
    .line 365
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 366
    .line 367
    .line 368
    move-result-object v12

    .line 369
    new-instance v13, Lcom/kousei/framework/x;

    .line 370
    .line 371
    invoke-direct {v13, v11}, Lcom/kousei/framework/x;-><init>(Ljava/lang/String;)V

    .line 372
    .line 373
    .line 374
    invoke-virtual {v7, v12, v13}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    .line 376
    .line 377
    :cond_d
    :goto_c
    add-int/lit8 v10, v10, 0x1

    .line 378
    .line 379
    goto/16 :goto_a

    .line 380
    .line 381
    :cond_e
    invoke-static {v7}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 382
    .line 383
    .line 384
    move-result-object v7

    .line 385
    invoke-virtual {v4, v6, v7}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    .line 387
    .line 388
    goto/16 :goto_8

    .line 389
    .line 390
    :cond_f
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    .line 391
    .line 392
    .line 393
    move-result-object v3

    .line 394
    :goto_d
    iput-object v3, v0, Lcom/kousei/framework/v;->c:Ljava/util/Map;

    .line 395
    .line 396
    if-eqz v1, :cond_10

    .line 397
    .line 398
    const-wide v3, -0xd02707f661e1L

    .line 399
    .line 400
    .line 401
    .line 402
    .line 403
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 404
    .line 405
    .line 406
    move-result-object v3

    .line 407
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 408
    .line 409
    .line 410
    move-result-object v3

    .line 411
    goto :goto_e

    .line 412
    :cond_10
    move-object v3, v2

    .line 413
    :goto_e
    invoke-static {v3}, Lcom/kousei/framework/y;->k(Lorg/json/JSONArray;)Ljava/util/Set;

    .line 414
    .line 415
    .line 416
    move-result-object v3

    .line 417
    iput-object v3, v0, Lcom/kousei/framework/v;->d:Ljava/util/Set;

    .line 418
    .line 419
    if-eqz v1, :cond_11

    .line 420
    .line 421
    const-wide v2, -0xd00107f661e1L

    .line 422
    .line 423
    .line 424
    .line 425
    .line 426
    invoke-static {v2, v3}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 427
    .line 428
    .line 429
    move-result-object v2

    .line 430
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    .line 431
    .line 432
    .line 433
    move-result-object v2

    .line 434
    :cond_11
    invoke-static {v2}, Lcom/kousei/framework/y;->k(Lorg/json/JSONArray;)Ljava/util/Set;

    .line 435
    .line 436
    .line 437
    move-result-object v2

    .line 438
    iput-object v2, v0, Lcom/kousei/framework/v;->e:Ljava/util/Set;

    .line 439
    .line 440
    const/4 v2, 0x1

    .line 441
    if-eqz v1, :cond_12

    .line 442
    .line 443
    const-wide v3, -0xd07207f661e1L

    .line 444
    .line 445
    .line 446
    .line 447
    .line 448
    invoke-static {v3, v4}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 449
    .line 450
    .line 451
    move-result-object v3

    .line 452
    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    .line 453
    .line 454
    .line 455
    move-result v2

    .line 456
    :cond_12
    iput-boolean v2, v0, Lcom/kousei/framework/v;->f:Z

    .line 457
    .line 458
    if-eqz p2, :cond_13

    .line 459
    .line 460
    goto :goto_f

    .line 461
    :cond_13
    const-wide v1, -0xd06407f661e1L

    .line 462
    .line 463
    .line 464
    .line 465
    .line 466
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 467
    .line 468
    .line 469
    :goto_f
    if-eqz p3, :cond_14

    .line 470
    .line 471
    invoke-virtual/range {p3 .. p3}, Ljava/lang/String;->isEmpty()Z

    .line 472
    .line 473
    .line 474
    move-result v1

    .line 475
    if-nez v1, :cond_14

    .line 476
    .line 477
    move-object/from16 v1, p3

    .line 478
    .line 479
    goto :goto_10

    .line 480
    :cond_14
    const-wide v1, -0xd06907f661e1L

    .line 481
    .line 482
    .line 483
    .line 484
    .line 485
    invoke-static {v1, v2}, Lcom/kousei/framework/p;->a(J)Ljava/lang/String;

    .line 486
    .line 487
    .line 488
    move-result-object v1

    .line 489
    :goto_10
    iput-object v1, v0, Lcom/kousei/framework/v;->g:Ljava/lang/String;

    .line 490
    .line 491
    return-void
.end method


# virtual methods
.method public final a()Z
    .locals 1

    .line 1
    sget-object v0, Lcom/kousei/framework/v;->h:Lcom/kousei/framework/v;

    .line 2
    .line 3
    if-eq p0, v0, :cond_0

    .line 4
    .line 5
    const/4 p0, 0x1

    .line 6
    return p0

    .line 7
    :cond_0
    const/4 p0, 0x0

    .line 8
    return p0
.end method
