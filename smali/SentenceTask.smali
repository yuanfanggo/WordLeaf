.class public Lapp/wordleaf/dictionary/SentenceTask;
.super Landroid/os/AsyncTask;
.field activity:Lapp/wordleaf/dictionary/Main;
.field request:Lorg/json/JSONObject;
.field error:Ljava/lang/String;
.method public constructor <init>(Lapp/wordleaf/dictionary/Main;Ljava/lang/String;)V
 .locals 1
 invoke-direct {p0},Landroid/os/AsyncTask;-><init>()V
 iput-object p1,p0,Lapp/wordleaf/dictionary/SentenceTask;->activity:Lapp/wordleaf/dictionary/Main;
 new-instance v0,Lorg/json/JSONObject;
 invoke-direct {v0,p2},Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
 iput-object v0,p0,Lapp/wordleaf/dictionary/SentenceTask;->request:Lorg/json/JSONObject;
 const-string v0,""
 iput-object v0,p0,Lapp/wordleaf/dictionary/SentenceTask;->error:Ljava/lang/String;
 return-void
.end method
.method protected doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
 .locals 9
 const/4 v0,0
 :start
 iget-object v1,p0,Lapp/wordleaf/dictionary/SentenceTask;->request:Lorg/json/JSONObject;
 iget-object v8,p0,Lapp/wordleaf/dictionary/SentenceTask;->activity:Lapp/wordleaf/dictionary/Main;
 invoke-static {v8},Lapp/wordleaf/dictionary/TokenStore;->load(Landroid/content/Context;)Lorg/json/JSONObject;
 move-result-object v8
 const-string v2,"url"
 invoke-virtual {v8,v2},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 new-instance v3,Ljava/net/URL;
 invoke-direct {v3,v2},Ljava/net/URL;-><init>(Ljava/lang/String;)V
 invoke-virtual {v3},Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
 move-result-object v3
 check-cast v3,Ljavax/net/ssl/HttpsURLConnection;
 move-object v0,v3
 const/4 v2,0
 invoke-virtual {v0,v2},Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V
 const/16 v2,15000
 invoke-virtual {v0,v2},Ljava/net/URLConnection;->setConnectTimeout(I)V
 const v2,120000
 invoke-virtual {v0,v2},Ljava/net/URLConnection;->setReadTimeout(I)V
 const/4 v2,1
 invoke-virtual {v0,v2},Ljava/net/URLConnection;->setDoOutput(Z)V
 const-string v2,"POST"
 invoke-virtual {v0,v2},Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
 const-string v2,"Content-Type"
 const-string v3,"application/json; charset=utf-8"
 invoke-virtual {v0,v2,v3},Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
 const-string v2,"token"
 invoke-virtual {v8,v2},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 const-string v3,"Bearer "
 invoke-virtual {v3,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v3
 const-string v2,"Authorization"
 invoke-virtual {v0,v2,v3},Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V
 const-string v2,"body"
 invoke-virtual {v1,v2},Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 const-string v3,"UTF-8"
 invoke-virtual {v2,v3},Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
 move-result-object v2
 invoke-virtual {v0},Ljava/net/URLConnection;->getOutputStream()Ljava/io/OutputStream;
 move-result-object v4
 invoke-virtual {v4,v2},Ljava/io/OutputStream;->write([B)V
 invoke-virtual {v4},Ljava/io/OutputStream;->close()V
 invoke-virtual {v0},Ljava/net/HttpURLConnection;->getResponseCode()I
 move-result v4
 const/16 v5,200
 if-ne v4,v5,:http_error
 invoke-virtual {v0},Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;
 move-result-object v4
 new-instance v5,Ljava/io/InputStreamReader;
 invoke-direct {v5,v4,v3},Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V
 new-instance v6,Ljava/io/BufferedReader;
 invoke-direct {v6,v5},Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
 new-instance v7,Ljava/lang/StringBuilder;
 invoke-direct {v7},Ljava/lang/StringBuilder;-><init>()V
 :line
 invoke-virtual {v6},Ljava/io/BufferedReader;->readLine()Ljava/lang/String;
 move-result-object v8
 if-eqz v8,:done
 invoke-virtual {v7,v8},Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
 goto :line
 :done
 invoke-virtual {v6},Ljava/io/BufferedReader;->close()V
 invoke-virtual {v7},Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
 move-result-object v1
 goto :cleanup
 :http_error
 const/16 v5,404
 if-ne v4,v5,:other_http_error
 const-string v2,"接口或模型不可用（404），请确认此账号可以通过 Chat Completions 调用 gpt-6.2-sol。"
 iput-object v2,p0,Lapp/wordleaf/dictionary/SentenceTask;->error:Ljava/lang/String;
 goto :end
 :other_http_error
 invoke-static {v4},Ljava/lang/String;->valueOf(I)Ljava/lang/String;
 move-result-object v2
 const-string v3,"请检查 Token、模型访问权限和账户额度。服务状态码 "
 invoke-virtual {v3,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 iput-object v2,p0,Lapp/wordleaf/dictionary/SentenceTask;->error:Ljava/lang/String;
 :end
 const-string v1,""
 goto :cleanup
 .catch Ljava/lang/Exception; {:start .. :end} :failed
 :failed
 move-exception v2
 const-string v2,"无法连接翻译服务或请求已超时，请检查网络和接口地址。"
 iput-object v2,p0,Lapp/wordleaf/dictionary/SentenceTask;->error:Ljava/lang/String;
 const-string v1,""
 :cleanup
 if-eqz v0,:return
 invoke-virtual {v0},Ljava/net/HttpURLConnection;->disconnect()V
 :return
 return-object v1
.end method
.method protected onPostExecute(Ljava/lang/Object;)V
 .locals 5
 iget-object v0,p0,Lapp/wordleaf/dictionary/SentenceTask;->activity:Lapp/wordleaf/dictionary/Main;
 invoke-virtual {v0},Landroid/app/Activity;->isDestroyed()Z
 move-result v1
 if-nez v1,:end
 new-instance v1,Lorg/json/JSONArray;
 invoke-direct {v1},Lorg/json/JSONArray;-><init>()V
 iget-object v2,p0,Lapp/wordleaf/dictionary/SentenceTask;->request:Lorg/json/JSONObject;
 const-string v3,"id"
 invoke-virtual {v2,v3},Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I
 move-result v2
 invoke-virtual {v1,v2},Lorg/json/JSONArray;->put(I)Lorg/json/JSONArray;
 iget-object v2,p0,Lapp/wordleaf/dictionary/SentenceTask;->error:Ljava/lang/String;
 invoke-virtual {v1,v2},Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
 invoke-virtual {v1,p1},Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;
 invoke-virtual {v1},Lorg/json/JSONArray;->toString()Ljava/lang/String;
 move-result-object v1
 const-string v2,"window.finishSentence && window.finishSentence.apply(null,"
 invoke-virtual {v2,v1},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 const-string v1,")"
 invoke-virtual {v2,v1},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 iget-object v0,v0,Lapp/wordleaf/dictionary/Main;->web:Landroid/webkit/WebView;
 const/4 v1,0
 invoke-virtual {v0,v2,v1},Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V
 :end
 return-void
.end method
