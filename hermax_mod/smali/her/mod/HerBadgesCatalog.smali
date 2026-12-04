.class public final Lher/mod/HerBadgesCatalog;
.super Ljava/lang/Object;
.source "HerBadgesCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lher/mod/HerBadgesCatalog$BadgeDef;
    }
.end annotation


# static fields
.field private static final ALIASES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final BADGES:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Ljava/lang/String;",
            "Lher/mod/HerBadgesCatalog$BadgeDef;",
            ">;"
        }
    .end annotation
.end field

.field public static final PRIORITY_ORDER:[Ljava/lang/String;

.field public static final SCALLOP_PATH_512:Ljava/lang/String; = "M256.0,12.0 C290.1,12.0 306.7,35.0 331.3,42.1 C357.4,50.0 381.2,38.9 404.9,58.7 C427.9,78.5 419.2,104.7 435.8,127.7 C451.7,149.8 477.8,157.8 487.3,186.3 C496.0,214.0 477.0,232.2 477.0,256.0 C477.0,279.8 496.0,298.0 487.3,325.7 C477.8,354.2 451.7,362.2 435.8,384.3 C419.2,407.3 427.9,433.5 404.9,453.3 C381.2,473.1 357.4,462.0 331.3,469.9 C306.7,477.0 290.1,500.0 256.0,500.0 C221.9,500.0 205.3,477.0 180.7,469.9 C154.6,462.0 130.8,473.1 107.1,453.3 C84.1,433.5 92.8,407.3 76.2,384.3 C60.3,362.2 34.2,354.2 24.7,325.7 C16.0,298.0 35.0,279.8 35.0,256.0 C35.0,232.2 16.0,214.0 24.7,186.3 C34.2,157.8 60.3,149.8 76.2,127.7 C92.8,104.7 84.1,78.5 107.1,58.7 C130.8,38.9 154.6,50.0 180.7,42.1 C205.3,35.0 221.9,12.0 256.0,12.0 Z"

.field public static final TIER_COMMUNITY:I = 0x1

.field public static final TIER_MYTHIC:I = 0x4

.field public static final TIER_OFFICIAL:I = 0x3

.field public static final TIER_RARE:I = 0x2


# direct methods
.method static constructor <clinit>()V
    .locals 34

    const-string v32, "gamer"

    const-string v33, "chill"

    const-string v0, "owner"

    const-string v1, "verified"

    const-string v2, "dev"

    const-string v3, "team"

    const-string v4, "supporter"

    const-string v5, "donor"

    const-string v6, "sponsor"

    const-string v7, "partner"

    const-string v8, "vip"

    const-string v9, "booster"

    const-string v10, "early"

    const-string v11, "legend"

    const-string v12, "trophy"

    const-string v13, "bug_hunter"

    const-string v14, "beta"

    const-string v15, "designer"

    const-string v16, "media"

    const-string v17, "friend"

    const-string v18, "kitty"

    const-string v19, "heart"

    const-string v20, "flame"

    const-string v21, "hermax"

    const-string v22, "hergram"

    const-string v23, "hertok"

    const-string v24, "herstore"

    const-string v25, "music"

    const-string v26, "dj"

    const-string v27, "sound"

    const-string v28, "star"

    const-string v29, "gift"

    const-string v30, "night"

    const-string v31, "ghost"

    filled-new-array/range {v0 .. v33}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lher/mod/HerBadgesCatalog;->PRIORITY_ORDER:[Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const/4 v8, 0x0

    const/high16 v9, 0x3f800000    # 1.0f

    const-string v1, "verified"

    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u044b\u0439"

    const-string v3, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v4, "\u041f\u043e\u0434\u0442\u0432\u0435\u0440\u0436\u0434\u0451\u043d\u043d\u044b\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c, \u0433\u0440\u0443\u043f\u043f\u0430 \u0438\u043b\u0438 \u043a\u0430\u043d\u0430\u043b."

    const v5, -0x9cb818

    const/4 v6, -0x1

    const-string v7, "M186,262 L234,312 L332,204 L308,182 L234,264 L208,238 Z"

    invoke-static/range {v1 .. v9}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v17, 0x43040000    # 132.0f

    const v18, 0x41255532

    const-string v10, "owner"

    const-string v11, "\u0421\u043e\u0437\u0434\u0430\u0442\u0435\u043b\u044c"

    const-string v12, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v13, "\u041e\u0441\u043d\u043e\u0432\u0430\u0442\u0435\u043b\u044c \u0438 \u0430\u0432\u0442\u043e\u0440 \u044d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u044b HerMax."

    const/16 v14, -0x2795

    const v15, -0xd4e500

    const-string v16, "M6 20q-.425 0-.712-.288T5 19t.288-.712T6 18h12q.425 0 .713.288T19 19t-.288.713T18 20zm.7-3.5q-.725 0-1.287-.475t-.688-1.2l-1-6.35q-.05 0-.112.013T3.5 8.5q-.625 0-1.062-.437T2 7t.438-1.062T3.5 5.5t1.063.438T5 7q0 .175-.038.325t-.087.275L8 9l3.125-4.275q-.275-.2-.45-.525t-.175-.7q0-.625.438-1.063T12 2t1.063.438T13.5 3.5q0 .375-.175.7t-.45.525L16 9l3.125-1.4q-.05-.125-.088-.275T19 7q0-.625.438-1.063T20.5 5.5t1.063.438T22 7t-.437 1.063T20.5 8.5q-.05 0-.112-.012t-.113-.013l-1 6.35q-.125.725-.687 1.2T17.3 16.5z"

    invoke-static/range {v10 .. v18}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43040000    # 132.0f

    const v8, 0x41255532

    const-string v0, "dev"

    const-string v1, "\u0420\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a"

    const-string v2, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v3, "\u0420\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u043a\u0430 \u0434\u0432\u0438\u0436\u043a\u0430, \u0445\u0443\u043a\u043e\u0432 \u0438 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u043a\u043b\u0438\u0435\u043d\u0442\u0430."

    const v4, -0xdae1c2

    const v5, -0x273901

    const-string v6, "M4.825 12.025L8.7 15.9q.275.275.275.7t-.275.7t-.7.275t-.7-.275l-4.6-4.6q-.15-.15-.213-.325T2.426 12t.063-.375t.212-.325l4.6-4.6q.3-.3.713-.3t.712.3t.3.713t-.3.712zm14.35-.05L15.3 8.1q-.275-.275-.275-.7t.275-.7t.7-.275t.7.275l4.6 4.6q.15.15.213.325t.062.375t-.062.375t-.213.325l-4.6 4.6q-.3.3-.7.288t-.7-.313t-.3-.712t.3-.713z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43070000    # 135.0f

    const v17, 0x41215532

    const-string v9, "team"

    const-string v10, "\u041a\u043e\u043c\u0430\u043d\u0434\u0430 HerMax"

    const-string v11, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v12, "\u041a\u043e\u043c\u0430\u043d\u0434\u0430 \u043f\u0440\u043e\u0435\u043a\u0442\u0430 \u0438 \u043c\u043e\u0434\u0435\u0440\u0430\u0446\u0438\u044f \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0430."

    const v13, -0xa9bd30

    const/4 v14, -0x1

    const-string v15, "M14.475 11.975Q15.5 10.95 15.5 9.5t-1.025-2.475T12 6T9.525 7.025T8.5 9.5t1.025 2.475T12 13t2.475-1.025M12 19.9q1.475-.475 2.613-1.487t1.987-2.288q-1.075-.55-2.238-.837T12 15t-2.363.288t-2.237.837q.85 1.275 1.988 2.288T12 19.9m-.325 1.975q-.15-.025-.3-.075Q8 20.675 6 17.638T4 11.1V6.375q0-.625.363-1.125t.937-.725l6-2.25q.35-.125.7-.125t.7.125l6 2.25q.575.225.938.725T20 6.375V11.1q0 3.5-2 6.538T12.625 21.8q-.15.05-.3.075T12 21.9t-.325-.025"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x430a0000    # 138.0f

    const v8, 0x411d5532

    const-string v0, "partner"

    const-string v1, "\u041f\u0430\u0440\u0442\u043d\u0451\u0440 / \u041a\u0430\u043d\u0430\u043b"

    const-string v2, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    const-string v3, "\u041f\u0430\u0440\u0442\u043d\u0451\u0440\u0441\u043a\u0438\u0439 \u043f\u0440\u043e\u0435\u043a\u0442, \u0433\u0440\u0443\u043f\u043f\u0430 \u0438\u043b\u0438 \u043a\u0430\u043d\u0430\u043b."

    const v4, -0x47178e

    const v5, -0xf1d5f8

    const-string v6, "M21 13h-2q-.425 0-.712-.288T18 12t.288-.712T19 11h2q.425 0 .713.288T22 12t-.288.713T21 13m-4.4 3.8q.25-.35.65-.4t.75.2l1.6 1.2q.35.25.4.65t-.2.75t-.65.4t-.75-.2l-1.6-1.2q-.35-.25-.4-.65t.2-.75m3-10.6L18 7.4q-.35.25-.75.2t-.65-.4t-.2-.75t.4-.65l1.6-1.2q.35-.25.75-.2t.65.4t.2.75t-.4.65M5 15H4q-.825 0-1.412-.587T2 13v-2q0-.825.588-1.412T4 9h4l3.475-2.1q.5-.3 1.013 0t.512.875v8.45q0 .575-.513.875t-1.012 0L8 15H7v3q0 .425-.288.713T6 19t-.712-.288T5 18zm9 .35v-6.7q.675.6 1.088 1.463T15.5 12t-.413 1.888T14 15.35"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43020000    # 130.0f

    const/high16 v17, 0x41280000    # 10.5f

    const-string v9, "supporter"

    const-string v10, "\u0421\u0430\u043f\u043f\u043e\u0440\u0442\u0435\u0440"

    const-string v11, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v12, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u043b \u0440\u0430\u0437\u0432\u0438\u0442\u0438\u0435 \u043f\u0440\u043e\u0435\u043a\u0442\u0430 \u0434\u043e\u043d\u0430\u0442\u043e\u043c."

    const/16 v13, -0x271c

    const v14, -0xa0eecd

    const-string v15, "M7 20.025V11h1.6q.175 0 .35.038t.35.087l6.925 2.575q.35.125.563.45t.212.675q0 .525-.363.85T15.8 16h-2.625q-.125 0-.187-.012t-.163-.063l-1.6-.625l-.325.975l1.925.675q.05.025.15.038t.175.012H20q.8 0 1.4.575T22 19l-7.975 3zM1 22V11h4v11zm15-9l-4.15-4.05q-.775-.75-1.312-1.662T10 5.3q0-1.375.963-2.337T13.3 2q.8 0 1.5.338t1.2.912q.5-.575 1.2-.913T18.7 2q1.375 0 2.338.963T22 5.3q0 1.075-.525 1.988t-1.3 1.662z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43090000    # 137.0f

    const v8, 0x411eaace

    const-string v0, "vip"

    const-string v1, "VIP"

    const-string v2, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v3, "\u041e\u0441\u043e\u0431\u044b\u0439 \u0441\u0442\u0430\u0442\u0443\u0441 \u0443\u0447\u0430\u0441\u0442\u043d\u0438\u043a\u0430 \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0430."

    const v4, -0xa3695

    const v5, -0xcce000

    const-string v6, "M9.2 8.25h5.6L12.15 3h-.3zm2.05 11.85V9.75H2.625zm1.5 0l8.625-10.35H12.75zm3.7-11.85h5.175L19.55 4.1q-.275-.5-.737-.8T17.775 3H13.85zm-14.075 0H7.55L10.15 3H6.225q-.575 0-1.037.3t-.738.8z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const-string v9, "sponsor"

    const-string v10, "\u0421\u043f\u043e\u043d\u0441\u043e\u0440"

    const-string v11, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v12, "\u041a\u0440\u0443\u043f\u043d\u0430\u044f \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430 \u0438\u043d\u0444\u0440\u0430\u0441\u0442\u0440\u0443\u043a\u0442\u0443\u0440\u044b \u0438 \u0440\u0435\u043b\u0438\u0437\u043e\u0432."

    const v13, -0x478401

    const v14, -0xe2f9c6

    const-string v15, "m12 11.925l-1.7 1.3q-.15.125-.3.013t-.1-.288l.65-2.1l-1.75-1.4q-.125-.125-.075-.287T8.95 9h2.15l.65-2.05q.05-.175.25-.175t.25.175L12.9 9h2.125q.175 0 .238.163t-.063.287l-1.775 1.4l.65 2.1q.05.175-.1.288t-.3-.013zM12 21l-4.675 1.55q-.5.175-.913-.125t-.412-.8v-6.35q-.95-1.05-1.475-2.4T4 10q0-3.35 2.325-5.675T12 2t5.675 2.325T20 10q0 1.525-.525 2.875T18 15.275v6.35q0 .5-.413.8t-.912.125zm4.25-6.75Q18 12.5 18 10t-1.75-4.25T12 4T7.75 5.75T6 10t1.75 4.25T12 16t4.25-1.75"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43040000    # 132.0f

    const v8, 0x41255532

    const-string v0, "donor"

    const-string v1, "\u041c\u0435\u0446\u0435\u043d\u0430\u0442"

    const-string v2, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v3, "\u0421\u0443\u0449\u0435\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0439 \u0432\u043a\u043b\u0430\u0434 \u0432 \u0440\u0430\u0437\u0432\u0438\u0442\u0438\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0439."

    const v4, -0x70cc9d

    const/4 v5, -0x1

    const-string v6, "m12 19.65l-1.85 1.4q-.3.225-.6.013t-.175-.563l.725-2.3l-1.825-1.3q-.3-.2-.175-.55t.475-.35H10.8l.7-2.3l-3.55-2.1q-.45-.275-.7-.725T7 9.85V4q0-.825.588-1.412T9 2h6q.825 0 1.413.588T17 4v5.85q0 .575-.25 1.025t-.7.725l-3.55 2.1l.7 2.3h2.225q.35 0 .475.35t-.175.55L13.9 18.2l.725 2.3q.125.35-.175.563t-.6-.013zM11 4v7.05l1 .6l1-.6V4z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43060000    # 134.0f

    const v17, 0x4122aace

    const-string v9, "booster"

    const-string v10, "\u0411\u0443\u0441\u0442\u0435\u0440"

    const-string v11, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v12, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u043b \u043a\u0430\u043d\u0430\u043b \u0438\u043b\u0438 \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0431\u0443\u0441\u0442\u043e\u043c."

    const v13, -0x2f4301

    const v14, -0xd5eba8

    const-string v15, "M9 15H5.9q-.6 0-.888-.537t.063-1.038l7.475-10.75q.25-.35.65-.487t.825.012t.625.525t.15.8L14 10h3.875q.65 0 .913.575t-.163 1.075L10.4 21.5q-.275.325-.675.425t-.775-.075t-.587-.537t-.163-.788z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x430c0000    # 140.0f

    const v8, 0x411aaace

    const-string v0, "early"

    const-string v1, "\u0420\u0430\u043d\u043d\u0438\u0439 \u0434\u043e\u0441\u0442\u0443\u043f"

    const-string v2, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    const-string v3, "\u0421 \u043f\u0440\u043e\u0435\u043a\u0442\u043e\u043c \u0441 \u043f\u0435\u0440\u0432\u044b\u0445 \u0441\u0431\u043e\u0440\u043e\u043a."

    const v4, -0x511d01

    const v5, -0xf5d1ba

    const-string v6, "M6.125 12.15q.65-1.65 1.563-3.175T9.75 6.1l-1.3-.275q-.5-.1-.975.05t-.825.5L3.5 9.525q-.375.375-.288.9t.588.725zm14.7-9.75q-2.65-.125-5.037 1.025T11.525 6.45q-1.2 1.2-2.113 2.6T7.826 12q-.125.325-.125.663t.25.587l3.125 3.125q.25.25.588.25t.662-.125q1.55-.675 2.95-1.588t2.6-2.112q1.875-1.875 3.025-4.262T21.925 3.5q0-.2-.1-.4t-.25-.35t-.35-.25t-.4-.1M13.9 8.438q0-.838.575-1.413t1.413-.575t1.412.575t.575 1.413T17.3 9.85t-1.412.575t-1.413-.575t-.575-1.412M12.175 18.2l1 2.325q.2.5.725.6t.9-.275l3.15-3.15q.35-.35.5-.837t.05-.988l-.25-1.3q-1.375 1.15-2.887 2.063T12.175 18.2M4.05 16.05q.875-.875 2.125-.888t2.125.863t.875 2.125t-.875 2.125q-1.2 1.2-2.838 1.425t-3.287.45q.225-1.65.463-3.287T4.05 16.05"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const-string v9, "hermax"

    const-string v10, "HerMax"

    const-string v11, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v12, "\u0424\u0438\u0440\u043c\u0435\u043d\u043d\u044b\u0439 \u0437\u043d\u0430\u043a \u043a\u043b\u0438\u0435\u043d\u0442\u0430 HerMax."

    const v14, -0xd7ebab

    const-string v15, "R:184,172,36,168,18||R:292,172,36,168,18||R:184,238,144,36,18"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43100000    # 144.0f

    const v8, 0x41155532

    const-string v0, "hergram"

    const-string v1, "HerGram"

    const-string v2, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v3, "\u0423\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u043a\u043b\u0438\u0435\u043d\u0442\u0430 HerGram."

    const v4, -0xac7909

    const/4 v5, -0x1

    const-string v6, "M4.4 19.425q-.5.2-.95-.088T3 18.5V14l8-2l-8-2V5.5q0-.55.45-.837t.95-.088l15.4 6.5q.625.275.625.925t-.625.925z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const-string v9, "hertok"

    const-string v10, "HerTok"

    const-string v11, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v12, "\u0423\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u043c\u043e\u0434\u0430 HerTok."

    const v13, -0xd4dcc0

    const/16 v14, -0x613a

    const-string v15, "M279.8,327.3 L278.7,337.2 L275.5,346.8 L270.2,355.8 L263.1,364.0 L254.3,371.0 L244.1,376.7 L232.9,380.9 L220.8,383.5 L208.5,384.3 L196.1,383.5 L184.1,380.9 L172.8,376.7 L162.6,371.0 L153.9,364.0 L146.8,355.8 L141.4,346.8 L138.3,337.2 L137.2,327.3 L138.3,317.4 L141.4,307.8 L146.8,298.8 L153.9,290.6 L162.6,283.6 L172.8,277.9 L184.1,273.7 L196.1,271.1 L208.5,270.3 L220.8,271.1 L232.9,273.7 L244.1,277.9 L254.3,283.6 L263.1,290.6 L270.2,298.8 L275.5,307.8 L278.7,317.4 Z M237.0,146.7 L237.4,142.5 L238.7,138.5 L240.6,134.8 L243.2,131.5 L246.5,128.9 L250.2,126.9 L254.2,125.7 L258.4,125.3 L266.7,127.2 L274.8,129.4 L282.6,132.1 L290.3,135.1 L297.7,138.6 L305.0,142.4 L312.0,146.6 L318.7,151.3 L325.4,156.3 L331.7,161.6 L337.8,167.4 L343.8,173.5 L349.5,180.1 L355.0,187.1 L360.3,194.4 L365.3,202.1 L371.2,211.9 L370.5,219.7 L366.8,226.7 L360.7,231.8 L353.2,234.1 L345.4,233.4 L338.4,229.8 L333.3,223.7 L333.2,222.0 L329.5,218.3 L325.9,214.7 L322.2,211.3 L318.7,208.1 L315.0,205.1 L311.5,202.1 L307.9,199.4 L304.3,196.7 L300.8,194.4 L297.3,192.1 L293.7,189.9 L290.2,188.0 L286.7,186.2 L283.3,184.6 L279.8,183.1 L279.8,309.9 L278.1,318.0 L273.5,325.0 L266.5,329.6 L258.4,331.3 L250.2,329.6 L243.2,325.0 L238.7,318.0 L237.0,309.9 Z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const-string v0, "herstore"

    const-string v1, "HerStore"

    const-string v2, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    const-string v3, "\u0423\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0439 HerStore."

    const v4, -0x98af5c

    const-string v6, "R:172,172,72,72,18||R:268,172,72,72,18||R:172,268,72,72,18||R:268,268,72,72,18"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43080000    # 136.0f

    const/high16 v17, 0x41200000    # 10.0f

    const-string v9, "friend"

    const-string v10, "\u0414\u0440\u0443\u0433 @dlz10"

    const-string v11, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v12, "\u0411\u043b\u0438\u0437\u043a\u0438\u0439 \u0434\u0440\u0443\u0433 \u0430\u0432\u0442\u043e\u0440\u0430 \u043f\u0440\u043e\u0435\u043a\u0442\u0430."

    const v13, -0xbaca95

    const v14, -0x152201

    const-string v15, "M12.1 21q-.425 0-.712-.288T11.1 20q0-.175.075-.363t.225-.337l4.275-4.275q.15-.15.15-.363t-.15-.362t-.363-.138t-.362.163l-4.25 4.25q-.15.15-.325.225t-.375.075q-.425 0-.712-.288T9 17.876q0-.25.075-.413t.2-.287L13.55 12.9q.15-.15.15-.35t-.15-.35t-.35-.15t-.35.15l-4.275 4.25q-.15.15-.325.225t-.4.075q-.4 0-.7-.3t-.3-.7q0-.2.075-.375t.225-.325l4.25-4.25q.15-.15.15-.363t-.15-.362t-.35-.15t-.35.15L6.45 14.35q-.125.125-.3.2t-.425.075q-.425 0-.712-.288t-.288-.712q0-.2.075-.375t.225-.325l4.9-4.9q.275-.275.688-.25t.687.3l3.05 3.05q.275.275.65.438t.75.162q.8 0 1.4-.562t.6-1.438q0-.35-.125-.725t-.45-.7L13.75 4.875q-.275-.275-.363-.6t.088-.625q.225-.375.575-.55t.775-.175q.525 0 1.075.25t1 .7l4.225 4.25q.45.45.663 1T22 10.4q0 .5-.225 1.013t-.65.937L12.8 20.7q-.2.2-.35.25t-.35.05m-9.2-8.875q-.475-.35-.712-.837T1.95 10.25q0-.575.238-1.125t.687-1L7.1 3.875q.425-.425.938-.65T9.125 3q.625 0 1.213.225t1.012.65L16.475 9q.125.125.213.313t.087.387q0 .425-.287.713t-.713.287q-.2 0-.387-.087t-.313-.213L12 7.35q-.575-.575-1.412-.575t-1.413.575l-4.7 4.7q-.325.325-.762.338t-.813-.263"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x430c0000    # 140.0f

    const v8, 0x411aaace

    const-string v0, "kitty"

    const-string v1, "\u041a\u043e\u0442\u0438\u043a HerMax"

    const-string v2, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v3, "\u0425\u0440\u0430\u043d\u0438\u0442\u0435\u043b\u044c \u043c\u0430\u0441\u043a\u043e\u0442\u043e\u0432 HerKittyVault."

    const v4, -0x172108

    const v5, -0xcce1a4

    const-string v6, "M4.5 12.125q-1.05 0-1.775-.725T2 9.625t.725-1.775T4.5 7.125t1.775.725T7 9.625T6.275 11.4t-1.775.725M7.225 7.4Q6.5 6.675 6.5 5.625t.725-1.775T9 3.125t1.775.725t.725 1.775t-.725 1.775T9 8.125T7.225 7.4m6 0q-.725-.725-.725-1.775t.725-1.775T15 3.125t1.775.725t.725 1.775t-.725 1.775T15 8.125T13.225 7.4m6.275 4.725q-1.05 0-1.775-.725T17 9.625t.725-1.775t1.775-.725t1.775.725T22 9.625t-.725 1.775t-1.775.725m-12.85 10q-1.125 0-1.888-.862T4 19.225q0-1.3.888-2.275t1.762-1.925q.725-.775 1.25-1.687t1.25-1.713q.55-.65 1.275-1.075T12 10.125t1.575.4t1.275 1.05q.7.8 1.238 1.725t1.262 1.725q.875.95 1.762 1.925T20 19.225q0 1.175-.763 2.038t-1.887.862q-1.35 0-2.675-.225T12 21.675t-2.675.225t-2.675.225"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x430b0000    # 139.0f

    const/high16 v17, 0x411c0000    # 9.75f

    const-string v9, "heart"

    const-string v10, "\u041b\u044e\u0431\u0438\u043c\u0447\u0438\u043a"

    const-string v11, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v12, "\u0422\u0451\u043f\u043b\u044b\u0439 \u0438 \u0434\u0443\u0448\u0435\u0432\u043d\u044b\u0439 \u0443\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u0447\u0430\u0442\u0430."

    const v13, -0x26c790

    const/4 v14, -0x1

    const-string v15, "m12 21l-1.45-1.3q-2.525-2.275-4.175-3.925T3.75 12.812T2.388 10.4T2 8.15Q2 5.8 3.575 4.225T7.5 2.65q1.3 0 2.475.55T12 4.75q.85-1 2.025-1.55t2.475-.55q2.35 0 3.925 1.575T22 8.15q0 1.15-.387 2.25t-1.363 2.412t-2.625 2.963T13.45 19.7z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const-string v0, "flame"

    const-string v1, "\u041e\u0433\u043e\u043d\u0451\u043a"

    const-string v2, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v3, "\u0414\u0435\u0440\u0436\u0438\u0442 \u0434\u043b\u0438\u043d\u043d\u044b\u0435 \u0441\u0435\u0440\u0438\u0438 \u043e\u0431\u0449\u0435\u043d\u0438\u044f."

    const v4, -0x85d1

    const/16 v5, -0xb16

    const-string v6, "M265,146 C337,214 352,298 290,349 Q256,368 218,347 C160,307 174,237 227,202 Q220,239 249,232 C273,206 263,170 265,146 Z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/16 v16, 0x0

    const/high16 v17, 0x3f800000    # 1.0f

    const-string v9, "music"

    const-string v10, "\u041c\u0435\u043b\u043e\u043c\u0430\u043d"

    const-string v11, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v12, "\u0414\u0435\u043b\u0438\u0442\u0441\u044f \u0442\u0440\u0435\u043a\u0430\u043c\u0438 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435."

    const v13, -0xc1cf9b

    const v14, -0x1a2801

    const-string v15, "E:230,304,48,36||R:254,158,24,148,11||M254,158 Q348,184 334,250 Q306,210 268,204 Z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43090000    # 137.0f

    const v8, 0x411eaace

    const-string v0, "dj"

    const-string v1, "\u0412\u0430\u0439\u0431 / DJ"

    const-string v2, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v3, "\u0421\u043e\u0431\u0438\u0440\u0430\u0435\u0442 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442\u044b \u0438 \u0430\u0442\u043c\u043e\u0441\u0444\u0435\u0440\u0443."

    const v4, -0xdce2c8

    const v5, -0x2f4301

    const-string v6, "M7 21H5q-.825 0-1.412-.587T3 19v-7q0-1.875.713-3.512t1.924-2.85t2.85-1.925T12 3t3.513.713t2.85 1.924t1.925 2.85T21 12v7q0 .825-.587 1.413T19 21h-2q-.825 0-1.412-.587T15 19v-4q0-.825.588-1.412T17 13h2v-1q0-2.925-2.037-4.962T12 5T7.038 7.038T5 12v1h2q.825 0 1.413.588T9 15v4q0 .825-.587 1.413T7 21"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43060000    # 134.0f

    const v17, 0x4122aace

    const-string v9, "sound"

    const-string v10, "\u0410\u0443\u0434\u0438\u043e\u0444\u0438\u043b"

    const-string v11, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v12, "\u0426\u0435\u043d\u0438\u0442\u0435\u043b\u044c \u0437\u0432\u0443\u043a\u0430 \u0438 \u044d\u043a\u0432\u0430\u043b\u0430\u0439\u0437\u0435\u0440\u043e\u0432."

    const v13, -0x2f4301

    const v14, -0xd5eba8

    const-string v15, "M4.588 19.413Q4 18.825 4 18v-4q0-.825.588-1.412T6 12t1.413.588T8 14v4q0 .825-.587 1.413T6 20t-1.412-.587M12 20q-.825 0-1.412-.587T10 18V6q0-.825.588-1.412T12 4t1.413.588T14 6v12q0 .825-.587 1.413T12 20m4.588-.587Q16 18.825 16 18v-7q0-.825.588-1.412T18 9t1.413.588T20 11v7q0 .825-.587 1.413T18 20t-1.412-.587"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43020000    # 130.0f

    const/high16 v8, 0x41280000    # 10.5f

    const-string v0, "star"

    const-string v1, "\u0417\u0432\u0435\u0437\u0434\u0430"

    const-string v2, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v3, "\u0417\u0430\u043c\u0435\u0442\u043d\u044b\u0439 \u0443\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u043a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438."

    const/16 v4, -0x1f76

    const v5, -0xc1d900

    const-string v6, "m7.625 6.4l2.8-3.625q.3-.4.713-.587T12 2t.863.188t.712.587l2.8 3.625l4.25 1.425q.65.2 1.025.738t.375 1.187q0 .3-.088.6t-.287.575l-2.75 3.9l.1 4.1q.025.875-.575 1.475t-1.4.6q-.05 0-.55-.075L12 19.675l-4.475 1.25q-.125.05-.275.063T6.975 21q-.8 0-1.4-.6T5 18.925l.1-4.125l-2.725-3.875q-.2-.275-.288-.575T2 9.75q0-.625.363-1.162t1.012-.763z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x430c0000    # 140.0f

    const v17, 0x411aaace

    const-string v9, "gift"

    const-string v10, "\u041f\u043e\u0434\u0430\u0440\u043e\u0447\u043d\u044b\u0439"

    const-string v11, "\u041a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438"

    const-string v12, "\u041f\u043e\u043b\u0443\u0447\u0435\u043d \u043f\u043e \u043f\u043e\u0434\u0430\u0440\u043e\u0447\u043d\u043e\u043c\u0443 \u043a\u043e\u0434\u0443."

    const/16 v13, -0x271c

    const v14, -0xa0eecd

    const-string v15, "M4 17v2h16v-2zM4 6h2.2q-.125-.225-.162-.475T6 5q0-1.25.875-2.125T9 2q.75 0 1.388.388t1.112.962L12 4l.5-.65q.45-.6 1.1-.975T15 2q1.25 0 2.125.875T18 5q0 .275-.038.525T17.8 6H20q.825 0 1.412.588T22 8v11q0 .825-.587 1.413T20 21H4q-.825 0-1.412-.587T2 19V8q0-.825.588-1.412T4 6m0 8h16V8h-5.1l1.5 2.05q.25.35.2.738t-.4.637t-.737.188t-.638-.388L12 7.4l-2.825 3.825q-.25.325-.638.388t-.737-.188t-.412-.638t.187-.737L9.05 8H4zm5.713-8.287Q10 5.425 10 5t-.288-.712T9 4t-.712.288T8 5t.288.713T9 6t.713-.288M15 6q.425 0 .713-.288T16 5t-.288-.712T15 4t-.712.288T14 5t.288.713T15 6"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43090000    # 137.0f

    const v8, 0x411eaace

    const-string v0, "legend"

    const-string v1, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430"

    const-string v2, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v3, "\u0417\u0430 \u043e\u0441\u043e\u0431\u044b\u0439 \u0432\u043a\u043b\u0430\u0434 \u0438 \u0434\u043e\u043b\u0433\u0443\u044e \u0430\u043a\u0442\u0438\u0432\u043d\u043e\u0441\u0442\u044c."

    const v4, -0x73c201

    const/4 v5, -0x1

    const-string v6, "m19 9l-1.25-2.75L15 5l2.75-1.25L19 1l1.25 2.75L23 5l-2.75 1.25L19 9Zm0 14l-1.25-2.75L15 19l2.75-1.25L19 15l1.25 2.75L23 19l-2.75 1.25L19 23ZM9 20l-2.5-5.5L1 12l5.5-2.5L9 4l2.5 5.5L17 12l-5.5 2.5L9 20Z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x430b0000    # 139.0f

    const/high16 v17, 0x411c0000    # 9.75f

    const-string v9, "trophy"

    const-string v10, "\u0427\u0435\u043c\u043f\u0438\u043e\u043d"

    const-string v11, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v12, "\u041f\u043e\u0431\u0435\u0434\u0438\u0442\u0435\u043b\u044c \u0438\u0432\u0435\u043d\u0442\u0430 \u0438\u043b\u0438 \u0442\u0443\u0440\u043d\u0438\u0440\u0430."

    const/16 v13, -0x35a9

    const v14, -0xcce000

    const-string v15, "M7 10.8V7H5v1q0 .95.55 1.713T7 10.8m10 0q.9-.325 1.45-1.088T19 8V7h-2zM11 19v-3.1q-1.225-.275-2.187-1.037T7.4 12.95q-1.875-.225-3.137-1.637T3 8V7q0-.825.588-1.412T5 5h2q0-.825.588-1.412T9 3h6q.825 0 1.413.588T17 5h2q.825 0 1.413.588T21 7v1q0 1.9-1.263 3.313T16.6 12.95q-.45 1.15-1.412 1.913T13 15.9V19h3q.425 0 .713.288T17 20t-.288.713T16 21H8q-.425 0-.712-.288T7 20t.288-.712T8 19z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x430a0000    # 138.0f

    const v8, 0x411d5532

    const-string v0, "bug_hunter"

    const-string v1, "\u0411\u0430\u0433-\u0445\u0430\u043d\u0442\u0435\u0440"

    const-string v2, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v3, "\u041d\u0430\u0448\u0451\u043b \u0438 \u043f\u043e\u043c\u043e\u0433 \u0443\u0441\u0442\u0440\u0430\u043d\u0438\u0442\u044c \u0441\u043b\u043e\u0436\u043d\u044b\u0439 \u0431\u0430\u0433."

    const v4, -0x611948

    const v5, -0xf9cce5

    const-string v6, "M12 21q-1.625 0-3.012-.8T6.8 18H5q-.425 0-.712-.288T4 17t.288-.712T5 16h1.1q-.075-.5-.088-1T6 14H5q-.425 0-.713-.288T4 13t.288-.712T5 12h1q0-.5.013-1t.087-1H5q-.425 0-.712-.288T4 9t.288-.712T5 8h1.8q.35-.575.788-1.075T8.6 6.05l-.925-.95Q7.4 4.825 7.4 4.413t.3-.713q.275-.275.7-.275t.7.275l1.45 1.45q.7-.225 1.425-.225t1.425.225l1.5-1.475q.275-.275.687-.275t.713.3q.275.275.275.7t-.275.7l-.95.95q.575.375 1.037.863T17.2 8H19q.425 0 .713.288T20 9t-.288.713T19 10h-1.1q.075.5.088 1T18 12h1q.425 0 .712.288T20 13t-.288.713T19 14h-1q0 .5-.012 1t-.088 1H19q.425 0 .713.288T20 17t-.288.713T19 18h-1.8q-.8 1.4-2.187 2.2T12 21m-1-5h2q.425 0 .713-.288T14 15t-.288-.712T13 14h-2q-.425 0-.712.288T10 15t.288.713T11 16m0-4h2q.425 0 .713-.288T14 11t-.288-.712T13 10h-2q-.425 0-.712.288T10 11t.288.713T11 12"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const-string v9, "beta"

    const-string v10, "\u0411\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u0435\u0440"

    const-string v11, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v12, "\u0418\u0441\u043f\u044b\u0442\u044b\u0432\u0430\u0435\u0442 \u0441\u0431\u043e\u0440\u043a\u0438 \u0434\u043e \u043f\u0443\u0431\u043b\u0438\u0447\u043d\u043e\u0433\u043e \u0440\u0435\u043b\u0438\u0437\u0430."

    const v13, -0x511d01

    const v14, -0xf5d1ba

    const-string v15, "M5 21q-1.275 0-1.812-1.137t.262-2.113L9 11V5H8q-.425 0-.712-.288T7 4t.288-.712T8 3h8q.425 0 .713.288T17 4t-.288.713T16 5h-1v6l5.55 6.75q.8.975.263 2.113T19 21z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const-string v0, "designer"

    const-string v1, "\u0414\u0438\u0437\u0430\u0439\u043d\u0435\u0440"

    const-string v2, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v3, "\u0421\u043e\u0437\u0434\u0430\u0451\u0442 \u043f\u0430\u043b\u0438\u0442\u0440\u044b, \u0438\u043a\u043e\u043d\u043a\u0438 \u0438 \u0432\u0438\u0437\u0443\u0430\u043b."

    const/16 v4, -0x271c

    const v5, -0xa0eecd

    const-string v6, "M12 22q-2.05 0-3.875-.788t-3.187-2.15t-2.15-3.187T2 12q0-2.075.813-3.9t2.2-3.175T8.25 2.788T12.2 2q2 0 3.775.688t3.113 1.9t2.125 2.875T22 11.05q0 2.875-1.75 4.413T16 17h-1.85q-.225 0-.312.125t-.088.275q0 .3.375.863t.375 1.287q0 1.25-.687 1.85T12 22m-4.425-9.425Q8 12.15 8 11.5t-.425-1.075T6.5 10t-1.075.425T5 11.5t.425 1.075T6.5 13t1.075-.425m3-4Q11 8.15 11 7.5t-.425-1.075T9.5 6t-1.075.425T8 7.5t.425 1.075T9.5 9t1.075-.425m5 0Q16 8.15 16 7.5t-.425-1.075T14.5 6t-1.075.425T13 7.5t.425 1.075T14.5 9t1.075-.425m3 4Q19 12.15 19 11.5t-.425-1.075T17.5 10t-1.075.425T16 11.5t.425 1.075T17.5 13t1.075-.425"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x43090000    # 137.0f

    const v17, 0x411eaace

    const-string v9, "media"

    const-string v10, "\u041a\u043e\u043d\u0442\u0435\u043d\u0442-\u043c\u0435\u0439\u043a\u0435\u0440"

    const-string v11, "\u0420\u0435\u0434\u043a\u0438\u0435"

    const-string v12, "\u0414\u0435\u043b\u0430\u0435\u0442 \u0432\u0438\u0434\u0435\u043e \u0438 \u043e\u0431\u0437\u043e\u0440\u044b \u044d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u044b."

    const v13, -0x2f4301

    const v14, -0xd7ebab

    const-string v15, "M4 20q-.825 0-1.412-.587T2 18V6q0-.825.588-1.412T4 4h12q.825 0 1.413.588T18 6v4.5l3.15-3.15q.25-.25.55-.125t.3.475v8.6q0 .35-.3.475t-.55-.125L18 13.5V18q0 .825-.587 1.413T16 20z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x430c0000    # 140.0f

    const v8, 0x411aaace

    const-string v0, "night"

    const-string v1, "AMOLED"

    const-string v2, "\u0421\u0442\u0438\u043b\u044c"

    const-string v3, "\u0413\u043b\u0443\u0431\u043e\u043a\u0430\u044f \u0447\u0451\u0440\u043d\u0430\u044f \u0442\u0435\u043c\u0430 \u0438 \u0447\u0438\u0441\u0442\u044b\u0439 \u043a\u043e\u043d\u0442\u0440\u0430\u0441\u0442."

    const v4, -0xe1e6d5

    const v5, -0x273901

    const-string v6, "M12.1 22q-2.1 0-3.937-.8t-3.2-2.162t-2.163-3.2T2 11.9q0-3.2 1.8-5.8t4.825-3.65q.55-.2 1.025.138t.45.912q-.075 2.125.675 4.05t2.25 3.425t3.425 2.25t4.05.675q.65-.025.963.438t.112 1.037q-1.1 3-3.687 4.813T12.1 22"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x430e0000    # 142.0f

    const/high16 v17, 0x41180000    # 9.5f

    const-string v9, "ghost"

    const-string v10, "\u041f\u0440\u0438\u0437\u0440\u0430\u043a"

    const-string v11, "\u0421\u0442\u0438\u043b\u044c"

    const-string v12, "\u0420\u0435\u0436\u0438\u043c \u0442\u0438\u0448\u0438\u043d\u044b \u0438 \u043f\u0440\u0438\u0432\u0430\u0442\u043d\u043e\u0441\u0442\u0438."

    const v13, -0xdadfc8

    const v14, -0x2f4301

    const-string v15, "m19.1 21.9l-3.5-3.45q-.875.275-1.775.413T12 19q-3.35 0-6.125-1.8t-4.35-4.75q-.125-.225-.187-.462t-.063-.488t.063-.488t.187-.462q.55-.975 1.175-1.9T4.15 7L2.075 4.9Q1.8 4.625 1.8 4.213t.3-.713q.275-.275.7-.275t.7.275l17 17q.275.275.288.688t-.288.712q-.275.275-.7.275t-.7-.275M12 16q.275 0 .525-.025t.5-.1l-5.4-5.4q-.075.25-.1.5T7.5 11.5q0 1.875 1.313 3.188T12 16m0-12q3.35 0 6.138 1.813t4.362 4.762q.125.2.188.438t.062.487t-.05.488t-.175.437q-.475.925-1.062 1.75t-1.313 1.55q-.35.35-.825.325t-.825-.375l-2-2q-.175-.175-.225-.413t.025-.487q.1-.325.15-.625t.05-.65q0-1.875-1.312-3.187T12 7q-.35 0-.65.05t-.625.15q-.25.075-.5.025T9.8 7l-.825-.825q-.475-.475-.312-1.1t.787-.8q.625-.125 1.263-.2T12 4m1.975 5.65q.275.325.462.713t.238.812q.025.2-.15.275t-.325-.075l-2.05-2.05Q12 9.175 12.088 9t.287-.175q.475.05.875.263t.725.562"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v7, 0x43070000    # 135.0f

    const v8, 0x41215532

    const-string v0, "gamer"

    const-string v1, "\u0413\u0435\u0439\u043c\u0435\u0440"

    const-string v2, "\u0421\u0442\u0438\u043b\u044c"

    const-string v3, "\u0423\u0447\u0430\u0441\u0442\u043d\u0438\u043a \u0438\u0433\u0440\u043e\u0432\u043e\u0433\u043e \u043a\u043e\u043c\u044c\u044e\u043d\u0438\u0442\u0438."

    const v4, -0xc6d4a8

    const v5, -0x152201

    const-string v6, "M4.55 19q-1.275 0-1.975-.888T2.05 15.95l1.05-7.5q.225-1.5 1.338-2.475T7.05 5h9.9q1.5 0 2.613.975T20.9 8.45l1.05 7.5q.175 1.275-.525 2.163T19.45 19q-.525 0-.975-.187t-.825-.563L15.4 16H8.6l-2.25 2.25q-.375.375-.825.563T4.55 19m13.163-6.288Q18 12.425 18 12t-.288-.712T17 11t-.712.288T16 12t.288.713T17 13t.713-.288m-2-3Q16 9.426 16 9t-.288-.712T15 8t-.712.288T14 9t.288.713T15 10t.713-.288M7.75 11.25v1q0 .325.213.538T8.5 13t.538-.213t.212-.537v-1h1q.325 0 .538-.213T11 10.5t-.213-.537t-.537-.213h-1v-1q0-.325-.213-.537T8.5 8t-.537.213t-.213.537v1h-1q-.325 0-.537.213T6 10.5t.213.538t.537.212z"

    invoke-static/range {v0 .. v8}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    const/high16 v16, 0x430c0000    # 140.0f

    const v17, 0x411aaace

    const-string v9, "chill"

    const-string v10, "\u0427\u0438\u043b\u043b"

    const-string v11, "\u0421\u0442\u0438\u043b\u044c"

    const-string v12, "\u0421\u043f\u043e\u043a\u043e\u0439\u043d\u044b\u0439 \u0440\u0438\u0442\u043c \u0438 \u0443\u044e\u0442\u043d\u044b\u0435 \u0434\u0438\u0430\u043b\u043e\u0433\u0438."

    const v13, -0x27192b

    const v14, -0xecd2e5

    const-string v15, "M11 18q-2.925 0-4.962-2.037T4 11V5q0-.825.588-1.412T6 3h12.5q1.45 0 2.475 1.025T22 6.5t-1.025 2.475T18.5 10H18v1q0 2.925-2.037 4.963T11 18M6 8h10V5H6zm12 0h.5q.625 0 1.063-.437T20 6.5t-.437-1.062T18.5 5H18zM5 21q-.425 0-.712-.288T4 20t.288-.712T5 19h14q.425 0 .713.288T20 20t-.288.713T19 21z"

    invoke-static/range {v9 .. v17}, Lher/mod/HerBadgesCatalog;->reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "creator"

    const-string v2, "owner"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "developer"

    const-string v3, "dev"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "donor_kitty"

    const-string v3, "kitty"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "patron"

    const-string v3, "donor"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "verify"

    const-string v3, "verified"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "verif"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "friend_dlz10"

    const-string v3, "friend"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "channel"

    const-string v3, "partner"

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    const-string v1, "dlz10"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerBadgesCatalog;->resolveTier(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic access$100(IF)I
    .locals 0

    invoke-static {p0, p1}, Lher/mod/HerBadgesCatalog;->shiftDepth(IF)I

    move-result p0

    return p0
.end method

.method public static get(Ljava/lang/String;)Lher/mod/HerBadgesCatalog$BadgeDef;
    .locals 1

    invoke-static {p0}, Lher/mod/HerBadgesCatalog;->normalizeId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    sget-object v0, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lher/mod/HerBadgesCatalog$BadgeDef;

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public static normalizeId(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lher/mod/HerBadgesCatalog;->ALIASES:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    move-object p0, v1

    :cond_1
    sget-object v1, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v0, p0

    :cond_2
    return-object v0
.end method

.method private static reg(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V
    .locals 12

    sget-object v0, Lher/mod/HerBadgesCatalog;->BADGES:Ljava/util/LinkedHashMap;

    new-instance v11, Lher/mod/HerBadgesCatalog$BadgeDef;

    move-object v1, v11

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    invoke-direct/range {v1 .. v10}, Lher/mod/HerBadgesCatalog$BadgeDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;FF)V

    move-object v1, p0

    invoke-virtual {v0, p0, v11}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method private static resolveTier(Ljava/lang/String;Ljava/lang/String;)I
    .locals 1

    const-string v0, "owner"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "dev"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "legend"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "sponsor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "\u041e\u0444\u0438\u0446\u0438\u0430\u043b\u044c\u043d\u044b\u0435"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "vip"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "donor"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const-string p0, "\u0420\u0435\u0434\u043a\u0438\u0435"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "\u042d\u043a\u043e\u0441\u0438\u0441\u0442\u0435\u043c\u0430"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_0
    const/4 p0, 0x2

    return p0

    :cond_4
    :goto_1
    const/4 p0, 0x3

    return p0

    :cond_5
    :goto_2
    const/4 p0, 0x4

    return p0
.end method

.method private static shiftDepth(IF)I
    .locals 6

    const/4 v0, 0x3

    new-array v0, v0, [F

    const/high16 v1, -0x1000000

    or-int/2addr p0, v1

    invoke-static {p0, v0}, Landroid/graphics/Color;->colorToHSV(I[F)V

    const/4 p0, 0x0

    cmpg-float v1, p1, p0

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/high16 v4, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    aget p0, v0, v2

    const v1, 0x3f8f5c29    # 1.12f

    mul-float/2addr p0, v1

    invoke-static {v4, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    aput p0, v0, v2

    aget p0, v0, v3

    add-float/2addr p1, v4

    mul-float/2addr p0, p1

    const p1, 0x3da3d70a    # 0.08f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    aput p0, v0, v3

    goto :goto_0

    :cond_0
    aget v1, v0, v2

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, p1

    sub-float v5, v4, v5

    mul-float/2addr v1, v5

    invoke-static {p0, v1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    aput p0, v0, v2

    aget p0, v0, v3

    aget v1, v0, v3

    sub-float v1, v4, v1

    mul-float/2addr v1, p1

    add-float/2addr p0, v1

    invoke-static {v4, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    aput p0, v0, v3

    :goto_0
    const/16 p0, 0xff

    invoke-static {p0, v0}, Landroid/graphics/Color;->HSVToColor(I[F)I

    move-result p0

    return p0
.end method
