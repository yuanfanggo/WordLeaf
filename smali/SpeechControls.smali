.class public Lapp/wordleaf/dictionary/SpeechControls;
.super Landroid/webkit/WebChromeClient;
.field private owner:Lapp/wordleaf/dictionary/Main;
.field file:Ljava/io/File;
.field render:Lapp/wordleaf/dictionary/RenderStatus;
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
 const-string v1,"audio"
 invoke-virtual {v1,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v1
 if-eqz v1,:request
 iget-object v1,p0,Lapp/wordleaf/dictionary/SpeechControls;->render:Lapp/wordleaf/dictionary/RenderStatus;
 if-eqz v1,:failed
 iget v2,v1,Lapp/wordleaf/dictionary/RenderStatus;->state:I
 if-ltz v2,:failed
 const-string v0,"pending"
 if-eqz v2,:send
 iget-object v2,p0,Lapp/wordleaf/dictionary/SpeechControls;->file:Ljava/io/File;
 invoke-virtual {v2},Ljava/io/File;->length()J
 move-result-wide v3
 long-to-int v3,v3
 if-lez v3,:failed
 const v4,0x800000
 if-gt v3,v4,:failed
 new-array v3,v3,[B
 new-instance v4,Ljava/io/FileInputStream;
 invoke-direct {v4,v2},Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
 new-instance v5,Ljava/io/DataInputStream;
 invoke-direct {v5,v4},Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
 :read_start
 invoke-virtual {v5,v3},Ljava/io/DataInputStream;->readFully([B)V
 :read_end
 invoke-virtual {v5},Ljava/io/DataInputStream;->close()V
 invoke-virtual {v2},Ljava/io/File;->delete()Z
 const/4 v4,2
 invoke-static {v3,v4},Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;
 move-result-object v0
 goto :send
 :request
 const-string v1,"samples"
 invoke-virtual {v1,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v1
 if-eqz v1,:cancel
 iget-object v3,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 iget-object v3,v3,Lapp/wordleaf/dictionary/Main;->capture:Lapp/wordleaf/dictionary/Capture;
 if-eqz v3,:failed
 invoke-virtual {v3},Lapp/wordleaf/dictionary/Capture;->read()Ljava/lang/String;
 move-result-object v0
 goto :send
 :cancel
 const-string v1,"cancelMic"
 invoke-virtual {v1,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v1
 if-eqz v1,:parse
 iget-object v3,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 invoke-virtual {v3},Lapp/wordleaf/dictionary/Main;->closeMic()V
 const/4 v1,0
 iput-object v1,v3,Lapp/wordleaf/dictionary/Main;->queued:Landroid/content/Intent;
 goto :ok
 :parse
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
 const-string v5,"capture"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v6
 if-eqz v6,:check_transcribe
 new-instance v0,Landroid/content/Intent;
 invoke-direct {v0},Landroid/content/Intent;-><init>()V
 const/4 v6,1
 invoke-virtual {v0,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
 invoke-virtual {v3,v0},Lapp/wordleaf/dictionary/Main;->listen(Landroid/content/Intent;)V
 goto :ok
 :check_transcribe
 const-string v5,"transcribe"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-nez v5,:listen
 const-string v5,"listen"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-eqz v5,:speak
 :listen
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
 const-string v5,"transcribe"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-eqz v5,:run_recognition
 sget v5,Landroid/os/Build$VERSION;->SDK_INT:I
 const/16 v6,33
 if-lt v5,v6,:legacy
 const-string v5,"pcm"
 invoke-virtual {v0,v5},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v0
 const/4 v5,2
 invoke-static {v0,v5},Landroid/util/Base64;->decode(Ljava/lang/String;I)[B
 move-result-object v0
 invoke-virtual {v3},Landroid/app/Activity;->getCacheDir()Ljava/io/File;
 move-result-object v5
 const-string v6,"practice-"
 const-string v7,".pcm"
 invoke-static {v6,v7,v5},Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
 move-result-object v5
 new-instance v6,Ljava/io/FileOutputStream;
 invoke-direct {v6,v5},Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
 invoke-virtual {v6,v0},Ljava/io/FileOutputStream;->write([B)V
 invoke-virtual {v6},Ljava/io/FileOutputStream;->close()V
 const/high16 v6,0x10000000
 invoke-static {v5,v6},Landroid/os/ParcelFileDescriptor;->open(Ljava/io/File;I)Landroid/os/ParcelFileDescriptor;
 move-result-object v6
 invoke-virtual {v5},Ljava/io/File;->delete()Z
 const-string v5,"android.speech.extra.AUDIO_SOURCE"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;
 goto :run_recognition
 :legacy
 const-string v0,"legacy"
 goto :send
 :run_recognition
 invoke-virtual {v3,v4},Lapp/wordleaf/dictionary/Main;->listen(Landroid/content/Intent;)V
 goto :ok
 :speak
 iget-boolean v5,v3,Lapp/wordleaf/dictionary/Main;->ready:Z
 if-eqz v5,:failed
 invoke-static {v1},Ljava/util/Locale;->forLanguageTag(Ljava/lang/String;)Ljava/util/Locale;
 move-result-object v1
 invoke-virtual {v4,v1},Landroid/speech/tts/TextToSpeech;->setLanguage(Ljava/util/Locale;)I
 move-result v5
 if-ltz v5,:failed
 invoke-virtual {v4},Landroid/speech/tts/TextToSpeech;->stop()I
 iget-object v5,p0,Lapp/wordleaf/dictionary/SpeechControls;->file:Ljava/io/File;
 if-eqz v5,:new_file
 invoke-virtual {v5},Ljava/io/File;->delete()Z
 :new_file
 invoke-virtual {v3},Landroid/app/Activity;->getCacheDir()Ljava/io/File;
 move-result-object v3
 const-string v5,"voice-"
 const-string v6,".wav"
 invoke-static {v5,v6,v3},Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;
 move-result-object v5
 iput-object v5,p0,Lapp/wordleaf/dictionary/SpeechControls;->file:Ljava/io/File;
 invoke-virtual {v5},Ljava/io/File;->getName()Ljava/lang/String;
 move-result-object v7
 new-instance v6,Lapp/wordleaf/dictionary/RenderStatus;
 invoke-direct {v6,v7},Lapp/wordleaf/dictionary/RenderStatus;-><init>(Ljava/lang/String;)V
 iput-object v6,p0,Lapp/wordleaf/dictionary/SpeechControls;->render:Lapp/wordleaf/dictionary/RenderStatus;
 invoke-virtual {v4,v6},Landroid/speech/tts/TextToSpeech;->setOnUtteranceProgressListener(Landroid/speech/tts/UtteranceProgressListener;)I
 const/4 v6,0
 invoke-virtual {v4,v2,v6,v5,v7},Landroid/speech/tts/TextToSpeech;->synthesizeToFile(Ljava/lang/CharSequence;Landroid/os/Bundle;Ljava/io/File;Ljava/lang/String;)I
 move-result v5
 if-ltz v5,:failed
 :ok
 const-string v0,"ok"
 :try_end
 goto :send
 .catch Ljava/lang/Exception; {:try_start .. :try_end} :caught
 .catchall {:read_start .. :read_end} :close_failed
 :close_failed
 move-exception v0
 invoke-virtual {v5},Ljava/io/DataInputStream;->close()V
 goto :failed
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
