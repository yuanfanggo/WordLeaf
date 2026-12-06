.class public Lapp/wordleaf/dictionary/Main;
.super Landroid/app/Activity;
.implements Landroid/speech/tts/TextToSpeech$OnInitListener;
.field web:Landroid/webkit/WebView;
.field speech:Landroid/speech/tts/TextToSpeech;
.field ready:Z
.field capture:Lapp/wordleaf/dictionary/Capture;
.field source:Landroid/os/ParcelFileDescriptor;
.field recognizer:Landroid/speech/SpeechRecognizer;
.field queued:Landroid/content/Intent;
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
 const-string v1,"file:///android_asset/index.html"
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
 invoke-virtual {p0},Lapp/wordleaf/dictionary/Main;->closeMic()V
 invoke-super {p0},Landroid/app/Activity;->onDestroy()V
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

.method public closeMic()V
 .locals 2
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->capture:Lapp/wordleaf/dictionary/Capture;
 if-eqz v0,:descriptor
 invoke-virtual {v0},Lapp/wordleaf/dictionary/Capture;->close()V
 const/4 v1,0
 iput-object v1,p0,Lapp/wordleaf/dictionary/Main;->capture:Lapp/wordleaf/dictionary/Capture;
 :descriptor
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->source:Landroid/os/ParcelFileDescriptor;
 if-eqz v0,:service
 invoke-virtual {v0},Landroid/os/ParcelFileDescriptor;->close()V
 const/4 v1,0
 iput-object v1,p0,Lapp/wordleaf/dictionary/Main;->source:Landroid/os/ParcelFileDescriptor;
 :service
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->recognizer:Landroid/speech/SpeechRecognizer;
 if-eqz v0,:end
 const/4 v1,0
 iput-object v1,p0,Lapp/wordleaf/dictionary/Main;->recognizer:Landroid/speech/SpeechRecognizer;
 invoke-virtual {v0},Landroid/speech/SpeechRecognizer;->destroy()V
 :end
 return-void
.end method

.method public listen(Landroid/content/Intent;)V
 .locals 4
 invoke-virtual {p0},Lapp/wordleaf/dictionary/Main;->closeMic()V
 const-string v0,"android.permission.RECORD_AUDIO"
 invoke-virtual {p0,v0},Landroid/app/Activity;->checkSelfPermission(Ljava/lang/String;)I
 move-result v1
 if-eqz v1,:start
 iput-object p1,p0,Lapp/wordleaf/dictionary/Main;->queued:Landroid/content/Intent;
 const/4 v1,1
 new-array v1,v1,[Ljava/lang/String;
 const/4 v2,0
 aput-object v0,v1,v2
 const/16 v2,83
 invoke-virtual {p0,v1,v2},Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V
 return-void
 :start
 :try_start
 const-string v1,"capture"
 invoke-virtual {p1,v1},Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z
 move-result v2
 if-eqz v2,:recognize
 new-instance v0,Lapp/wordleaf/dictionary/Capture;
 invoke-direct {v0},Lapp/wordleaf/dictionary/Capture;-><init>()V
 iput-object v0,p0,Lapp/wordleaf/dictionary/Main;->capture:Lapp/wordleaf/dictionary/Capture;
 const-string v0,"window.captureReady()"
 invoke-virtual {p0,v0},Lapp/wordleaf/dictionary/Main;->notifyPage(Ljava/lang/String;)V
 return-void
 :recognize
 const-string v1,"android.speech.extra.AUDIO_SOURCE"
 invoke-virtual {p1,v1},Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;
 move-result-object v2
 check-cast v2,Landroid/os/ParcelFileDescriptor;
 iput-object v2,p0,Lapp/wordleaf/dictionary/Main;->source:Landroid/os/ParcelFileDescriptor;
 invoke-static {p0},Landroid/speech/SpeechRecognizer;->createSpeechRecognizer(Landroid/content/Context;)Landroid/speech/SpeechRecognizer;
 move-result-object v0
 iput-object v0,p0,Lapp/wordleaf/dictionary/Main;->recognizer:Landroid/speech/SpeechRecognizer;
 new-instance v1,Lapp/wordleaf/dictionary/MicListener;
 invoke-direct {v1,p0,v0},Lapp/wordleaf/dictionary/MicListener;-><init>(Lapp/wordleaf/dictionary/Main;Landroid/speech/SpeechRecognizer;)V
 invoke-virtual {v0,v1},Landroid/speech/SpeechRecognizer;->setRecognitionListener(Landroid/speech/RecognitionListener;)V
 invoke-virtual {v0,p1},Landroid/speech/SpeechRecognizer;->startListening(Landroid/content/Intent;)V
 :try_end
 return-void
 .catch Ljava/lang/RuntimeException; {:try_start .. :try_end} :failed
 :failed
 move-exception v1
 invoke-virtual {p0},Lapp/wordleaf/dictionary/Main;->closeMic()V
 const-string v0,"window.micError(5)"
 invoke-virtual {p0,v0},Lapp/wordleaf/dictionary/Main;->notifyPage(Ljava/lang/String;)V
 return-void
.end method

.method public notifyPage(Ljava/lang/String;)V
 .locals 2
 iget-object v0,p0,Lapp/wordleaf/dictionary/Main;->web:Landroid/webkit/WebView;
 const/4 v1,0
 invoke-virtual {v0,p1,v1},Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
 return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
 .locals 2
 invoke-super {p0,p1,p2,p3},Landroid/app/Activity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V
 const/16 v0,83
 if-ne p1,v0,:end
 iget-object v1,p0,Lapp/wordleaf/dictionary/Main;->queued:Landroid/content/Intent;
 const/4 v0,0
 iput-object v0,p0,Lapp/wordleaf/dictionary/Main;->queued:Landroid/content/Intent;
 if-eqz v1,:end
 array-length v0,p3
 if-eqz v0,:denied
 const/4 v0,0
 aget v0,p3,v0
 if-nez v0,:denied
 invoke-virtual {p0,v1},Lapp/wordleaf/dictionary/Main;->listen(Landroid/content/Intent;)V
 goto :end
 :denied
 const-string v0,"window.micError(9)"
 invoke-virtual {p0,v0},Lapp/wordleaf/dictionary/Main;->notifyPage(Ljava/lang/String;)V
 :end
 return-void
.end method
.method protected onStop()V
 .locals 0
 invoke-virtual {p0},Lapp/wordleaf/dictionary/Main;->closeMic()V
 invoke-super {p0},Landroid/app/Activity;->onStop()V
 return-void
.end method
