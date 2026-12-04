.class public final Lher/mod/HerPrivacy$HiddenChatSummary;
.super Ljava/lang/Object;
.source "HerPrivacy.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lher/mod/HerPrivacy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "HiddenChatSummary"
.end annotation


# instance fields
.field public final chatId:J

.field public subtitle:Ljava/lang/String;

.field public title:Ljava/lang/String;

.field public unread:I


# direct methods
.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lher/mod/HerPrivacy$HiddenChatSummary;->chatId:J

    if-nez p3, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0427\u0430\u0442 "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_0
    iput-object p3, p0, Lher/mod/HerPrivacy$HiddenChatSummary;->title:Ljava/lang/String;

    if-nez p4, :cond_1

    const-string p4, ""

    :cond_1
    iput-object p4, p0, Lher/mod/HerPrivacy$HiddenChatSummary;->subtitle:Ljava/lang/String;

    iput p5, p0, Lher/mod/HerPrivacy$HiddenChatSummary;->unread:I

    return-void
.end method
