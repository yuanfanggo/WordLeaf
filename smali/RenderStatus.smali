.class public Lapp/wordleaf/dictionary/RenderStatus;
.super Landroid/speech/tts/UtteranceProgressListener;
.field final id:Ljava/lang/String;
.field volatile state:I
.method public constructor <init>(Ljava/lang/String;)V
 .locals 0
 invoke-direct {p0},Landroid/speech/tts/UtteranceProgressListener;-><init>()V
 iput-object p1,p0,Lapp/wordleaf/dictionary/RenderStatus;->id:Ljava/lang/String;
 return-void
.end method
.method public onStart(Ljava/lang/String;)V
 .locals 0
 return-void
.end method
.method public onDone(Ljava/lang/String;)V
 .locals 1
 iget-object v0,p0,Lapp/wordleaf/dictionary/RenderStatus;->id:Ljava/lang/String;
 invoke-virtual {v0,p1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:end
 const/4 v0,1
 iput v0,p0,Lapp/wordleaf/dictionary/RenderStatus;->state:I
 :end
 return-void
.end method
.method public onError(Ljava/lang/String;)V
 .locals 1
 iget-object v0,p0,Lapp/wordleaf/dictionary/RenderStatus;->id:Ljava/lang/String;
 invoke-virtual {v0,p1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:end
 const/4 v0,-1
 iput v0,p0,Lapp/wordleaf/dictionary/RenderStatus;->state:I
 :end
 return-void
.end method
