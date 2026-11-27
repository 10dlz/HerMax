.class public final Lher/mod/ModGlass;
.super Ljava/lang/Object;
.source "ModGlass.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/ModGlass$GlassBarDrawable;
    }
.end annotation


# static fields
.field public static final KEY_HIDE_CALLS_TAB:Ljava/lang/String; = "hide_calls_tab"

.field public static final KEY_HIDE_CONTACTS_TAB:Ljava/lang/String; = "hide_contacts_tab"

.field private static final TAG_LAST_SEL:I = 0x7f610031

.field private static final TAG_LAST_STYLE:I = 0x7f610011

.field private static final TAG_OUTLINE:I = 0x7f610010


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static animateSelectedTabIfChanged(Landroid/view/View;Landroid/content/Context;)V
    .locals 4

    .line 127
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    invoke-static {p1}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_3

    .line 128
    :cond_0
    move-object p1, p0

    check-cast p1, Landroid/view/ViewGroup;

    .line 129
    nop

    .line 130
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 131
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 132
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->isSelected()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 133
    nop

    .line 134
    goto :goto_1

    .line 130
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    .line 137
    :goto_1
    const v1, 0x7f610031

    invoke-virtual {p0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v2

    .line 138
    instance-of v3, v2, Ljava/lang/Integer;

    if-eqz v3, :cond_3

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_2

    :cond_3
    const/4 v2, -0x2

    .line 139
    :goto_2
    if-ltz v0, :cond_4

    if-eq v0, v2, :cond_4

    .line 140
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 141
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 142
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 143
    const v0, 0x3f666666    # 0.9f

    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleX(F)V

    .line 144
    invoke-virtual {p1, v0}, Landroid/view/View;->setScaleY(F)V

    .line 145
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 146
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 147
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 148
    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const v1, 0x3fe66666    # 1.8f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    .line 149
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 150
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 151
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p0

    .line 152
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    .line 154
    :cond_4
    return-void

    .line 127
    :cond_5
    :goto_3
    return-void
.end method

.method private static applyTabsVisibility(Landroid/view/View;)V
    .locals 10

    .line 157
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 158
    :cond_0
    move-object v0, p0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 159
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 160
    const-string v2, "hide_calls_tab"

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v2

    .line 161
    const-string v4, "hide_contacts_tab"

    invoke-static {v1, v4, v3}, Lher/mod/ModPrefs;->getBool(Landroid/content/Context;Ljava/lang/String;Z)Z

    move-result v1

    .line 162
    nop

    .line 164
    move v4, v3

    move v5, v4

    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    if-ge v4, v6, :cond_6

    .line 165
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v6

    .line 166
    invoke-static {v6}, Lher/mod/ModGlass;->collectLabels(Landroid/view/View;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v7

    .line 167
    const/4 v8, 0x1

    if-eqz v2, :cond_1

    const-string v9, "\u0437\u0432\u043e\u043d\u043a"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2

    const-string v9, "call"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2

    :cond_1
    if-eqz v1, :cond_3

    .line 168
    const-string v9, "\u043a\u043e\u043d\u0442\u0430\u043a\u0442"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_2

    const-string v9, "contact"

    invoke-virtual {v7, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_3

    :cond_2
    move v7, v8

    goto :goto_1

    :cond_3
    move v7, v3

    .line 169
    :goto_1
    if-eqz v7, :cond_4

    const/16 v7, 0x8

    goto :goto_2

    :cond_4
    move v7, v3

    .line 170
    :goto_2
    invoke-virtual {v6}, Landroid/view/View;->getVisibility()I

    move-result v9

    if-eq v9, v7, :cond_5

    .line 171
    invoke-virtual {v6, v7}, Landroid/view/View;->setVisibility(I)V

    .line 172
    move v5, v8

    .line 164
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 175
    :cond_6
    if-eqz v5, :cond_9

    .line 177
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "f"

    new-array v4, v3, [Ljava/lang/Class;

    invoke-virtual {v1, v2, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    .line 178
    new-array v2, v3, [Ljava/lang/Object;

    invoke-virtual {v1, p0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 185
    goto :goto_4

    .line 179
    :catchall_0
    move-exception p0

    .line 180
    nop

    .line 181
    move p0, v3

    :goto_3
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v3, v1, :cond_8

    .line 182
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-nez v1, :cond_7

    add-int/lit8 p0, p0, 0x1

    .line 181
    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 184
    :cond_8
    if-lez p0, :cond_9

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setWeightSum(F)V

    .line 187
    :cond_9
    :goto_4
    return-void
.end method

.method private static collectLabels(Landroid/view/View;)Ljava/lang/String;
    .locals 4

    .line 190
    instance-of v0, p0, Landroid/widget/TextView;

    const-string v1, ""

    if-eqz v0, :cond_1

    .line 191
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    .line 192
    if-eqz p0, :cond_0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_0
    return-object v1

    .line 194
    :cond_1
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_4

    .line 195
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 196
    check-cast p0, Landroid/view/ViewGroup;

    .line 197
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 198
    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lher/mod/ModGlass;->collectLabels(Landroid/view/View;)Ljava/lang/String;

    move-result-object v2

    .line 199
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    const/16 v3, 0x20

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 197
    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 201
    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 203
    :cond_4
    invoke-virtual {p0}, Landroid/view/View;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object p0

    .line 204
    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5
    return-object v1
.end method

.method private static resolveNavBottom(Landroid/view/View;)I
    .locals 2

    .line 209
    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 210
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    return p0

    .line 212
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 213
    invoke-virtual {p0}, Landroid/view/View;->getRootWindowInsets()Landroid/view/WindowInsets;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/WindowInsets;->getSystemWindowInsetBottom()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    .line 215
    :catchall_0
    move-exception p0

    :cond_1
    nop

    .line 216
    const/4 p0, 0x0

    return p0
.end method

.method public static styleBottomBar(Landroid/view/View;)V
    .locals 16

    .line 42
    move-object/from16 v0, p0

    const-string v1, ":"

    if-nez v0, :cond_0

    return-void

    .line 44
    :cond_0
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    .line 45
    if-nez v7, :cond_1

    return-void

    .line 46
    :cond_1
    invoke-static {v7}, Lher/mod/ModZoom;->applyToContext(Landroid/content/Context;)V

    .line 47
    invoke-static {v7}, Lher/mod/ModPrefs;->palette(Landroid/content/Context;)Lher/mod/ModPrefs$Palette;

    move-result-object v3

    .line 48
    invoke-static {v7}, Lher/mod/ModPrefs;->getBarStyle(Landroid/content/Context;)I

    move-result v4

    .line 49
    invoke-static {v7}, Lher/mod/ModPrefs;->getCardAlpha(Landroid/content/Context;)I

    move-result v2

    .line 52
    const/4 v5, 0x1

    const/4 v6, 0x2

    if-ne v4, v6, :cond_2

    add-int/lit8 v2, v2, -0x23

    const/16 v8, 0x9b

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v8, 0xcd

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_0

    .line 53
    :cond_2
    if-ne v4, v5, :cond_3

    add-int/lit8 v2, v2, -0x14

    const/16 v8, 0xaf

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v8, 0xdc

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_0

    .line 54
    :cond_3
    add-int/lit8 v2, v2, -0xf

    const/16 v8, 0xbe

    invoke-static {v8, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/16 v8, 0xe8

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 56
    :goto_0
    iget v8, v3, Lher/mod/ModPrefs$Palette;->surface:I

    invoke-static {v8, v2}, Lher/mod/ModPrefs;->applyAlpha(II)I

    move-result v8

    .line 57
    const/4 v2, 0x0

    if-eq v4, v5, :cond_5

    if-ne v4, v6, :cond_4

    goto :goto_1

    :cond_4
    move v9, v2

    goto :goto_2

    :cond_5
    :goto_1
    move v9, v5

    .line 58
    :goto_2
    if-ne v4, v6, :cond_6

    const/high16 v10, 0x41e00000    # 28.0f

    goto :goto_3

    :cond_6
    if-ne v4, v5, :cond_7

    const/high16 v10, 0x41d00000    # 26.0f

    goto :goto_3

    :cond_7
    const/4 v10, 0x0

    .line 59
    :goto_3
    invoke-static {v7, v10}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v10

    .line 61
    invoke-static/range {p0 .. p0}, Lher/mod/ModGlass;->resolveNavBottom(Landroid/view/View;)I

    move-result v11

    .line 62
    invoke-static/range {p0 .. p0}, Lher/mod/ModGlass;->applyTabsVisibility(Landroid/view/View;)V

    .line 64
    const v12, 0x7f610011

    const/high16 v13, 0x40800000    # 4.0f

    const v14, 0x7f610010

    if-eqz v9, :cond_11

    .line 65
    if-ne v4, v6, :cond_8

    const/high16 v2, 0x41400000    # 12.0f

    goto :goto_4

    :cond_8
    const/high16 v2, 0x41600000    # 14.0f

    :goto_4
    invoke-static {v7, v2}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v2

    .line 66
    if-ne v4, v6, :cond_9

    const/high16 v15, 0x41200000    # 10.0f

    goto :goto_5

    :cond_9
    const/high16 v15, 0x41000000    # 8.0f

    :goto_5
    invoke-static {v7, v15}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    add-int/2addr v11, v15

    .line 67
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v15

    const/high16 v9, 0x40c00000    # 6.0f

    if-nez v15, :cond_a

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v15

    if-eqz v15, :cond_b

    .line 68
    :cond_a
    invoke-static {v7, v9}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v15

    .line 69
    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dp(Landroid/content/Context;F)I

    move-result v13

    invoke-virtual {v0, v15, v9, v15, v13}, Landroid/view/View;->setPadding(IIII)V

    .line 71
    :cond_b
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    .line 72
    instance-of v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v13, :cond_d

    .line 73
    check-cast v9, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 74
    iget v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-ne v13, v2, :cond_c

    iget v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-ne v13, v2, :cond_c

    iget v13, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eq v13, v11, :cond_d

    .line 75
    :cond_c
    iput v2, v9, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 76
    iput v2, v9, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 77
    iput v11, v9, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 78
    invoke-virtual {v0, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 81
    :cond_d
    if-ne v4, v6, :cond_e

    const/high16 v9, 0x41200000    # 10.0f

    goto :goto_6

    :cond_e
    const/high16 v9, 0x40c00000    # 6.0f

    :goto_6
    invoke-static {v7, v9}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setElevation(F)V

    .line 82
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v14}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v12}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 83
    :cond_f
    nop

    .line 84
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v0, v14, v2}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 85
    new-instance v2, Lher/mod/ModGlass$1;

    invoke-direct {v2, v10}, Lher/mod/ModGlass$1;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 91
    invoke-virtual {v0, v5}, Landroid/view/View;->setClipToOutline(Z)V

    .line 93
    :cond_10
    goto :goto_7

    .line 94
    :cond_11
    const/4 v5, 0x0

    invoke-virtual {v0, v14, v5}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 95
    sget-object v5, Landroid/view/ViewOutlineProvider;->BACKGROUND:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v0, v5}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 96
    invoke-virtual {v0, v2}, Landroid/view/View;->setClipToOutline(Z)V

    .line 97
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v5

    if-eq v5, v11, :cond_12

    .line 98
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingLeft()I

    move-result v5

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingTop()I

    move-result v6

    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getPaddingRight()I

    move-result v9

    invoke-virtual {v0, v5, v6, v9, v11}, Landroid/view/View;->setPadding(IIII)V

    .line 100
    :cond_12
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    .line 101
    instance-of v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v6, :cond_14

    .line 102
    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    .line 103
    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    if-nez v6, :cond_13

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    if-nez v6, :cond_13

    iget v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    if-eqz v6, :cond_14

    .line 104
    :cond_13
    iput v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    .line 105
    iput v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    .line 106
    iput v2, v5, Landroid/view/ViewGroup$MarginLayoutParams;->bottomMargin:I

    .line 107
    invoke-virtual {v0, v5}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    :cond_14
    invoke-static {v7, v13}, Lher/mod/DuotoneUI;->dpf(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setElevation(F)V

    .line 113
    :goto_7
    invoke-virtual/range {p0 .. p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 114
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget v6, v3, Lher/mod/ModPrefs$Palette;->accent:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-boolean v6, v3, Lher/mod/ModPrefs$Palette;->dark:Z

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v7}, Lher/mod/ModPrefs;->reduceAnim(Landroid/content/Context;)Z

    move-result v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 115
    instance-of v5, v2, Lher/mod/ModGlass$GlassBarDrawable;

    if-eqz v5, :cond_16

    invoke-virtual {v0, v12}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    goto :goto_8

    .line 119
    :cond_15
    invoke-virtual {v2}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    goto :goto_9

    .line 116
    :cond_16
    :goto_8
    invoke-virtual {v0, v12, v1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    .line 117
    new-instance v9, Lher/mod/ModGlass$GlassBarDrawable;

    move-object v1, v9

    move-object/from16 v2, p0

    move v5, v8

    move v6, v10

    invoke-direct/range {v1 .. v6}, Lher/mod/ModGlass$GlassBarDrawable;-><init>(Landroid/view/View;Lher/mod/ModPrefs$Palette;IIF)V

    invoke-virtual {v0, v9}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    :goto_9
    invoke-static {v0, v7}, Lher/mod/ModGlass;->animateSelectedTabIfChanged(Landroid/view/View;Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_a

    .line 123
    :catchall_0
    move-exception v0

    :goto_a
    nop

    .line 124
    return-void
.end method
