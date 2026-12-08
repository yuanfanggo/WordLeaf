.class public Lapp/wordleaf/dictionary/Main;
.super Landroid/app/Activity;
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;
.field web:Landroid/webkit/WebView;
.field speech:Landroid/speech/tts/TextToSpeech;
.field ready:Z
.method public constructor <init>()V
 .locals 0
 invoke-direct {p0}, Landroid/app/Activity;-><init>()V
 return-void
.end method
.method protected onCreate(Landroid/os/Bundle;)V
 .locals 3
 invoke-super {p0,p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V
 new-instance v0,Landroid/webkit/WebView;
 invoke-direct {v0,p0},Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V
 invoke-virtual {v0},Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;
 move-result-object v1
 const/4 v2,1
 invoke-virtual {v1,v2},Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V
 const/4 v2,0
 invoke-virtual {v1,v2},Landroid/webkit/WebSettings;->setMediaPlaybackRequiresUserGesture(Z)V
 iput-object v0,p0,Lapp/wordleaf/dictionary/Main;->web:Landroid/webkit/WebView;
 new-instance v1,Lapp/wordleaf/dictionary/SpeechControls;
 invoke-direct {v1,p0},Lapp/wordleaf/dictionary/SpeechControls;-><init>(Lapp/wordleaf/dictionary/Main;)V
 invoke-virtual {v0,v1},Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V
 new-instance v1,Landroid/speech/tts/TextToSpeech;
 invoke-direct {v1,p0,p0},Landroid/speech/tts/TextToSpeech;-><init>(Landroid/content/Context;Landroid/speech/tts/TextToSpeech$OnInitListener;)V
 iput-object v1,p0,Lapp/wordleaf/dictionary/Main;->speech:Landroid/speech/tts/TextToSpeech;
 invoke-virtual {p0,v0},Landroid/app/Activity;->setContentView(Landroid/view/View;)V
 invoke-virtual {p0},Lapp/wordleaf/dictionary/Main;->initialUrl()Ljava/lang/String;
 move-result-object v1
 invoke-virtual {v0,v1},Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
 return-void
.end method
.method public onInit(I)V
 .locals 1
 if-nez p1,:end
 const/4 v0,1
 iput-boolean v0,p0,Lapp/wordleaf/dictionary/Main;->ready:Z
 :end
 return-void
.end method

.method protected onDestroy()V
 .locals 1
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->speech:Landroid/speech/tts/TextToSpeech;
 if-eqz v0,:end
 invoke-virtual {v0},Landroid/speech/tts/TextToSpeech;->shutdown()V
 :end
 invoke-super {p0},Landroid/app/Activity;->onDestroy()V
 return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
 .locals 4
 invoke-super {p0,p1,p2,p3},Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
 const/16 v0,82
 if-eq p1,v0,:read_result
 const/16 v0,83
 if-ne p1,v0,:end
 :read_result
 const-string v0,""
 const/4 v1,-1
 if-ne p2,v1,:report
 if-eqz p3,:report
 const-string v1,"android.speech.extra.RESULTS"
 invoke-virtual {p3,v1},Landroid/content/Intent;->getStringArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;
 move-result-object v1
 if-eqz v1,:report
 invoke-virtual {v1},Ljava/util/ArrayList;->isEmpty()Z
 move-result v2
 if-nez v2,:report
 const/4 v2,0
 invoke-virtual {v1,v2},Ljava/util/ArrayList;->get(I)Ljava/lang/Object;
 move-result-object v0
 check-cast v0,Ljava/lang/String;
 :report
 invoke-static {v0},Lorg/json/JSONObject;->quote(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v0
 const-string v1,"window.reportSpeech && window.reportSpeech("
 const/16 v2,83
 if-ne p1,v2,:callback
 const-string v1,"window.receiveDictation && window.receiveDictation("
 :callback
 invoke-virtual {v1,v0},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 const-string v2,")"
 invoke-virtual {v1,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v1
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->web:Landroid/webkit/WebView;
 const/4 v2,0
 invoke-virtual {v0,v1,v2},Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
 :end
 return-void
.end method

.method public onBackPressed()V
 .locals 2
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->web:Landroid/webkit/WebView;
 invoke-virtual {v0},Landroid/webkit/WebView;->canGoBack()Z
 move-result v1
 if-eqz v1,:exit
 invoke-virtual {v0},Landroid/webkit/WebView;->goBack()V
 return-void
 :exit
 invoke-super {p0},Landroid/app/Activity;->onBackPressed()V
 return-void
.end method
.method public initialUrl()Ljava/lang/String;
 .locals 1
 const-string v0,"file:///android_asset/index.html"
 return-object v0
.end method
