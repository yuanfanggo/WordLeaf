.class public Lapp/wordleaf/dictionary/SpeechControls;
.super Landroid/webkit/WebChromeClient;
.field private owner:Lapp/wordleaf/dictionary/Main;
.method public constructor <init>(Lapp/wordleaf/dictionary/Main;)V
 .locals 0
 invoke-direct {p0},Landroid/webkit/WebChromeClient;-><init>()V
 iput-object p1,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 return-void
.end method

.method public onJsPrompt(Landroid/webkit/WebView;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/webkit/JsPromptResult;)Z
 .locals 8
 const-string v0,"file:///android_asset/index.html"
 invoke-virtual {v0,p2},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:deny
 :try_start
 new-instance v0,Lorg/json/JSONObject;
 invoke-direct {v0,p4},Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
 const-string v1,"lang"
 invoke-virtual {v0,v1},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const-string v2,"text"
 invoke-virtual {v0,v2},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 iget-object v3,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 iget-object v4,v3,Lapp/wordleaf/dictionary/Main;->speech:Landroid/speech/tts/TextToSpeech;
 const-string v5,"listen"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-eqz v5,:speak
 invoke-virtual {v4},Landroid/speech/tts/TextToSpeech;->stop()I
 new-instance v4,Landroid/content/Intent;
 const-string v5,"android.speech.action.RECOGNIZE_SPEECH"
 invoke-direct {v4,v5},Landroid/content/Intent;-><init>(Ljava/lang/String;)V
 const-string v5,"android.speech.extra.LANGUAGE_MODEL"
 const-string v6,"free_form"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 const-string v5,"android.speech.extra.LANGUAGE"
 invoke-virtual {v4,v5,v1},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 const-string v5,"android.speech.extra.PROMPT"
 invoke-virtual {v4,v5,v2},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 const/16 v5,82
 invoke-virtual {v3,v4,v5},Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
 goto :ok
 :speak
 iget-boolean v5,v3,Lapp/wordleaf/dictionary/Main;->ready:Z
 if-eqz v5,:failed
 invoke-static {v1},Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;
 move-result-object v1
 invoke-virtual {v4,v1},Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I
 move-result v5
 if-ltz v5,:failed
 const-string v5,"slow"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 const/high16 v6,0x3f800000
 if-eqz v5,:rate
 const v6,0x3f333333
 :rate
 invoke-virtual {v4,v6},Landroid/speech/tts/TextToSpeech;->setSpeechRate(F)I
 move-result v5
 if-ltz v5,:failed
 const/4 v5,0
 const/4 v6,0
 const-string v7,"wordleaf"
 invoke-virtual {v4,v2,v5,v6,v7},Landroid/speech/tts/TextToSpeech;->speak(Ljava/lang/CharSequence;ILandroid/os/Bundle;Ljava/lang/String;)I
 move-result v5
 if-ltz v5,:failed
 :ok
 const-string v0,"ok"
 :try_end
 goto :send
 .catch Ljava/lang/Exception; {:try_start .. :try_end} :caught
 :caught
 move-exception v0
 :failed
 const-string v0,"unavailable"
 :send
 invoke-virtual {p5,v0},Landroid/webkit/JsPromptResult;->confirm(Ljava/lang/String;)V
 const/4 v0,1
 return v0
 :deny
 invoke-virtual {p5},Landroid/webkit/JsPromptResult;->cancel()V
 const/4 v0,1
 return v0
.end method
