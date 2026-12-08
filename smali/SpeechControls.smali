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
 invoke-static {p2},Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;
 move-result-object v1
 invoke-virtual {v1},Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;
 move-result-object v1
 const/4 v2,0
 invoke-virtual {v1,v2},Landroid/net/Uri$Builder;->fragment(Ljava/lang/String;)Landroid/net/Uri$Builder;
 invoke-virtual {v1},Landroid/net/Uri$Builder;->toString()Ljava/lang/String;
 move-result-object v1
 invoke-virtual {v0,v1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:deny
 :try_start
 iget-object v1,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 const-string v0,"credentialInfo"
 invoke-virtual {v0,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:check_clear
 invoke-static {v1},Lapp/wordleaf/dictionary/TokenStore;->load(Landroid/content/Context;)Lorg/json/JSONObject;
 move-result-object v0
 const-string v1,"token"
 invoke-virtual {v0,v1},Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;
 invoke-virtual {v0},Lorg/json/JSONObject;->toString()Ljava/lang/String;
 move-result-object v0
 goto :send
 :check_clear
 const-string v0,"credentialClear"
 invoke-virtual {v0,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:check_save
 invoke-static {v1},Lapp/wordleaf/dictionary/TokenStore;->clear(Landroid/content/Context;)V
 goto :ok
 :check_save
 const-string v0,"credentialSave"
 invoke-virtual {v0,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:normal
 invoke-static {v1,p4},Lapp/wordleaf/dictionary/TokenStore;->save(Landroid/content/Context;Ljava/lang/String;)V
 goto :ok
 :normal
 const-string v0,"sentence"
 invoke-virtual {v0,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v0
 if-eqz v0,:voice
 new-instance v0,Lapp/wordleaf/dictionary/SentenceTask;
 iget-object v1,p0,Lapp/wordleaf/dictionary/SpeechControls;->owner:Lapp/wordleaf/dictionary/Main;
 invoke-direct {v0,v1,p4},Lapp/wordleaf/dictionary/SentenceTask;-><init>(Lapp/wordleaf/dictionary/Main;Ljava/lang/String;)V
 const/4 v1,0
 new-array v1,v1,[Ljava/lang/Object;
 invoke-virtual {v0,v1},Landroid/os/AsyncTask;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;
 goto :ok
 :voice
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
 const-string v7,"dictate"
 invoke-virtual {v7,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v7
 if-nez v7,:recognize
 const-string v5,"listen"
 invoke-virtual {v5,p3},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-eqz v5,:speak
 :recognize
 invoke-virtual {v4},Landroid/speech/tts/TextToSpeech;->stop()I
 new-instance v4,Landroid/content/Intent;
 const-string v5,"android.speech.action.RECOGNIZE_SPEECH"
 invoke-direct {v4,v5},Landroid/content/Intent;-><init>(Ljava/lang/String;)V
 const-string v5,"android.speech.extra.LANGUAGE_MODEL"
 const-string v6,"free_form"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 if-eqz v7,:fixed_language
 const-string v5,"auto"
 invoke-virtual {v5,v1},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v5
 if-eqz v5,:fixed_language
 sget v5,Landroid/os/Build$VERSION;->SDK_INT:I
 const/16 v6,34
 if-ge v5,v6,:auto_language
 const-string v0,"manual"
 goto :send
 :auto_language
 const-string v5,"android.speech.extra.ENABLE_LANGUAGE_DETECTION"
 const/4 v6,1
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;
 const-string v5,"android.speech.extra.ENABLE_LANGUAGE_SWITCH"
 const-string v6,"balanced"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 new-instance v6,Ljava/util/ArrayList;
 invoke-direct {v6},Ljava/util/ArrayList;-><init>()V
 const-string v5,"zh-CN"
 invoke-virtual {v6,v5},Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 const-string v5,"en-US"
 invoke-virtual {v6,v5},Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
 const-string v5,"android.speech.extra.LANGUAGE_DETECTION_ALLOWED_LANGUAGES"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;
 const-string v5,"android.speech.extra.LANGUAGE_SWITCH_ALLOWED_LANGUAGES"
 invoke-virtual {v4,v5,v6},Landroid/content/Intent;->putStringArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;
 goto :prompt_language
 :fixed_language
 const-string v5,"android.speech.extra.LANGUAGE"
 invoke-virtual {v4,v5,v1},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 :prompt_language
 const-string v5,"android.speech.extra.PROMPT"
 invoke-virtual {v4,v5,v2},Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
 const/16 v5,82
 if-eqz v7,:launch
 const/16 v5,83
 :launch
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
