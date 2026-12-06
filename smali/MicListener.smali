.class public Lapp/wordleaf/dictionary/MicListener;
.super Ljava/lang/Object;
.implements Landroid/speech/RecognitionListener;
.field owner:Lapp/wordleaf/dictionary/Main;
.field session:Landroid/speech/SpeechRecognizer;
.method public constructor <init>(Lapp/wordleaf/dictionary/Main;Landroid/speech/SpeechRecognizer;)V
 .locals 0
 invoke-direct {p0},Ljava/lang/Object;-><init>()V
 iput-object p1,p0,Lapp/wordleaf/dictionary/MicListener;->owner:Lapp/wordleaf/dictionary/Main;
 iput-object p2,p0,Lapp/wordleaf/dictionary/MicListener;->session:Landroid/speech/SpeechRecognizer;
 return-void
.end method
.method private send(Ljava/lang/String;Z)V
 .locals 3
 iget-object v0,p0,Lapp/wordleaf/dictionary/MicListener;->owner:Lapp/wordleaf/dictionary/Main;
 iget-object v1,p0,Lapp/wordleaf/dictionary/MicListener;->session:Landroid/speech/SpeechRecognizer;
 iget-object v2,v0,Lapp/wordleaf/dictionary/Main;->recognizer:Landroid/speech/SpeechRecognizer;
 if-ne v1,v2,:end
 invoke-virtual {v0,p1},Lapp/wordleaf/dictionary/Main;->notifyPage(Ljava/lang/String;)V
 if-eqz p2,:end
 invoke-virtual {v0},Lapp/wordleaf/dictionary/Main;->closeMic()V
 :end
 return-void
.end method
.method public onBeginningOfSpeech()V
 .locals 0
 return-void
.end method
.method public onPartialResults(Landroid/os/Bundle;)V
 .locals 0
 return-void
.end method
.method public onBufferReceived([B)V
 .locals 0
 return-void
.end method
.method public onEvent(ILandroid/os/Bundle;)V
 .locals 0
 return-void
.end method
.method public onReadyForSpeech(Landroid/os/Bundle;)V
 .locals 2
 const-string v0,"window.micReady()"
 const/4 v1,0
 invoke-direct {p0,v0,v1},Lapp/wordleaf/dictionary/MicListener;->send(Ljava/lang/String;Z)V
 return-void
.end method
.method public onEndOfSpeech()V
 .locals 2
 const-string v0,"window.micEnd()"
 const/4 v1,0
 invoke-direct {p0,v0,v1},Lapp/wordleaf/dictionary/MicListener;->send(Ljava/lang/String;Z)V
 return-void
.end method
.method public onRmsChanged(F)V
 .locals 3
 invoke-static {p1},Ljava/lang/String;->valueOf(F)Ljava/lang/String;
 move-result-object v0
 const-string v1,"window.micLevel("
 invoke-virtual {v1,v0},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const-string v2,")"
 invoke-virtual {v1,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const/4 v2,0
 invoke-direct {p0,v1,v2},Lapp/wordleaf/dictionary/MicListener;->send(Ljava/lang/String;Z)V
 return-void
.end method
.method public onError(I)V
 .locals 3
 invoke-static {p1},Ljava/lang/String;->valueOf(I)Ljava/lang/String;
 move-result-object v0
 const-string v1,"window.micError("
 invoke-virtual {v1,v0},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const-string v2,")"
 invoke-virtual {v1,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const/4 v2,1
 invoke-direct {p0,v1,v2},Lapp/wordleaf/dictionary/MicListener;->send(Ljava/lang/String;Z)V
 return-void
.end method
.method public onResults(Landroid/os/Bundle;)V
 .locals 3
 const-string v0,""
 if-eqz p1,:got
 const-string v1,"results_recognition"
 invoke-virtual {p1,v1},Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;
 move-result-object v1
 if-eqz v1,:got
 invoke-virtual {v1},Ljava/util/ArrayList;->isEmpty()Z
 move-result v2
 if-nez v2,:got
 const/4 v2,0
 invoke-virtual {v1,v2},Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
 move-result-object v0
 check-cast v0,Ljava/lang/String;
 :got
 invoke-static {v0},Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v0
 const-string v1,"window.reportSpeech("
 invoke-virtual {v1,v0},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const-string v2,")"
 invoke-virtual {v1,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const/4 v2,1
 invoke-direct {p0,v1,v2},Lapp/wordleaf/dictionary/MicListener;->send(Ljava/lang/String;Z)V
 return-void
.end method
