.class public final Lcom/kousei/framework/a;
.super Ljava/lang/Object;
.source "r8-map-id-2dbf10abc8113d5fbcfd4f17c375f5390c240da7cc4b85bb6f922e2ab892c00e"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .locals 0

    .line 1
    iput p2, p0, Lcom/kousei/framework/a;->a:I

    .line 2
    .line 3
    iput-object p1, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 4
    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    .line 7
    .line 8
    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 1
    iget v0, p0, Lcom/kousei/framework/a;->a:I

    .line 2
    .line 3
    packed-switch v0, :pswitch_data_0

    .line 4
    .line 5
    .line 6
    const-string v0, "TrickyStoreSettings"

    .line 7
    .line 8
    const-string v1, "Settings reconciliation incomplete: "

    .line 9
    .line 10
    :try_start_0
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 11
    .line 12
    .line 13
    move-result-object v2

    .line 14
    if-eqz v2, :cond_0

    .line 15
    .line 16
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 17
    .line 18
    .line 19
    move-result-object v2

    .line 20
    invoke-static {v2}, Lcom/kousei/framework/o0;->h(Landroid/content/ContentResolver;)Z

    .line 21
    .line 22
    .line 23
    move-result v2

    .line 24
    if-nez v2, :cond_0

    .line 25
    .line 26
    const-string v2, "initSystemServer: KAORIOS_TIME not primed"

    .line 27
    .line 28
    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 29
    .line 30
    .line 31
    goto :goto_0

    .line 32
    :catchall_0
    move-exception v2

    .line 33
    const-string v3, "initSystemServer: prime system settings failed"

    .line 34
    .line 35
    invoke-static {v0, v3, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 36
    .line 37
    .line 38
    :cond_0
    :goto_0
    :try_start_1
    invoke-static {}, Lcom/kousei/framework/o0;->b()Landroid/content/Context;

    .line 39
    .line 40
    .line 41
    move-result-object v2

    .line 42
    if-eqz v2, :cond_2

    .line 43
    .line 44
    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    .line 45
    .line 46
    .line 47
    move-result-object v2

    .line 48
    invoke-static {v2}, Lcom/kousei/framework/o0;->l(Landroid/content/ContentResolver;)Lcom/kousei/framework/n0;

    .line 49
    .line 50
    .line 51
    move-result-object v2

    .line 52
    iget v3, v2, Lcom/kousei/framework/n0;->a:I

    .line 53
    .line 54
    if-nez v3, :cond_1

    .line 55
    .line 56
    goto :goto_1

    .line 57
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    .line 58
    .line 59
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 60
    .line 61
    .line 62
    iget v1, v2, Lcom/kousei/framework/n0;->a:I

    .line 63
    .line 64
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 65
    .line 66
    .line 67
    const-string v1, " failures"

    .line 68
    .line 69
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 70
    .line 71
    .line 72
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    .line 73
    .line 74
    .line 75
    move-result-object v1

    .line 76
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 77
    .line 78
    .line 79
    goto :goto_1

    .line 80
    :catchall_1
    const-string v1, "initSystemServer: settings reconciliation failed"

    .line 81
    .line 82
    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    .line 84
    .line 85
    :cond_2
    :goto_1
    :try_start_2
    iget-object v1, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 86
    .line 87
    check-cast v1, Lcom/kousei/framework/o0;

    .line 88
    .line 89
    new-instance v2, Lcom/kousei/framework/k0;

    .line 90
    .line 91
    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    .line 92
    .line 93
    .line 94
    iput-object v2, v1, Lcom/kousei/framework/o0;->a:Lcom/kousei/framework/m0;

    .line 95
    .line 96
    iget-object p0, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 97
    .line 98
    check-cast p0, Lcom/kousei/framework/o0;

    .line 99
    .line 100
    invoke-virtual {p0}, Lcom/kousei/framework/o0;->o()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 101
    .line 102
    .line 103
    goto :goto_2

    .line 104
    :catchall_2
    move-exception p0

    .line 105
    const-string v1, "initSystemServer: startObserving failed"

    .line 106
    .line 107
    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 108
    .line 109
    .line 110
    :goto_2
    return-void

    .line 111
    :pswitch_0
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->j()V

    .line 112
    .line 113
    .line 114
    iget-object p0, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 115
    .line 116
    check-cast p0, Landroid/content/ContentResolver;

    .line 117
    .line 118
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->refreshConfiguration(Landroid/content/ContentResolver;)Lcom/kousei/framework/d;

    .line 119
    .line 120
    .line 121
    return-void

    .line 122
    :pswitch_1
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->d()Ljava/lang/Object;

    .line 123
    .line 124
    .line 125
    move-result-object v0

    .line 126
    monitor-enter v0

    .line 127
    :try_start_3
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->h()V

    .line 128
    .line 129
    .line 130
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->f()Z

    .line 131
    .line 132
    .line 133
    move-result v1

    .line 134
    if-eqz v1, :cond_3

    .line 135
    .line 136
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->c()Z

    .line 137
    .line 138
    .line 139
    move-result v1

    .line 140
    if-eqz v1, :cond_3

    .line 141
    .line 142
    monitor-exit v0

    .line 143
    goto :goto_4

    .line 144
    :catchall_3
    move-exception p0

    .line 145
    goto :goto_5

    .line 146
    :cond_3
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->b()I

    .line 147
    .line 148
    .line 149
    move-result v1

    .line 150
    add-int/lit8 v1, v1, 0x1

    .line 151
    .line 152
    invoke-static {v1}, Landroid/security/kaorios/settings/AdvancedPolicyService;->g(I)V

    .line 153
    .line 154
    .line 155
    iget-object p0, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 156
    .line 157
    check-cast p0, Landroid/content/ContentResolver;

    .line 158
    .line 159
    if-eqz p0, :cond_4

    .line 160
    .line 161
    goto :goto_3

    .line 162
    :cond_4
    invoke-static {}, Lcom/kousei/framework/KaoriosFramework;->obtainContentResolver()Landroid/content/ContentResolver;

    .line 163
    .line 164
    .line 165
    move-result-object p0

    .line 166
    :goto_3
    if-nez p0, :cond_6

    .line 167
    .line 168
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->b()I

    .line 169
    .line 170
    .line 171
    move-result p0

    .line 172
    const/4 v1, 0x5

    .line 173
    if-ge p0, v1, :cond_5

    .line 174
    .line 175
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->k()V

    .line 176
    .line 177
    .line 178
    :cond_5
    monitor-exit v0

    .line 179
    goto :goto_4

    .line 180
    :cond_6
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->initSystemServer(Landroid/content/ContentResolver;)V

    .line 181
    .line 182
    .line 183
    monitor-exit v0

    .line 184
    :goto_4
    return-void

    .line 185
    :goto_5
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 186
    throw p0

    .line 187
    :pswitch_2
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->d()Ljava/lang/Object;

    .line 188
    .line 189
    .line 190
    move-result-object v0

    .line 191
    monitor-enter v0

    .line 192
    :try_start_4
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->i()V

    .line 193
    .line 194
    .line 195
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->e()Z

    .line 196
    .line 197
    .line 198
    move-result v1

    .line 199
    if-nez v1, :cond_8

    .line 200
    .line 201
    invoke-static {}, Landroid/security/kaorios/settings/AdvancedPolicyService;->a()Lcom/kousei/framework/c;

    .line 202
    .line 203
    .line 204
    move-result-object v1

    .line 205
    sget-object v2, Lcom/kousei/framework/c;->e:Lcom/kousei/framework/c;

    .line 206
    .line 207
    if-ne v1, v2, :cond_7

    .line 208
    .line 209
    goto :goto_6

    .line 210
    :cond_7
    iget-object p0, p0, Lcom/kousei/framework/a;->b:Ljava/lang/Object;

    .line 211
    .line 212
    check-cast p0, Landroid/content/ContentResolver;

    .line 213
    .line 214
    invoke-static {p0}, Landroid/security/kaorios/settings/AdvancedPolicyService;->initSystemServer(Landroid/content/ContentResolver;)V

    .line 215
    .line 216
    .line 217
    monitor-exit v0

    .line 218
    goto :goto_7

    .line 219
    :catchall_4
    move-exception p0

    .line 220
    goto :goto_8

    .line 221
    :cond_8
    :goto_6
    monitor-exit v0

    .line 222
    :goto_7
    return-void

    .line 223
    :goto_8
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    .line 224
    throw p0

    .line 225
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
