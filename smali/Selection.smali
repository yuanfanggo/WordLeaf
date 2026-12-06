.class public Lapp/wordleaf/dictionary/Selection;
.super Lapp/wordleaf/dictionary/Main;
.method public constructor <init>()V
 .locals 0
 invoke-direct {p0},Lapp/wordleaf/dictionary/Main;-><init>()V
 return-void
.end method

.method public initialUrl()Ljava/lang/String;
 .locals 5
 const-string v0,"file:///android_asset/index.html"
 invoke-virtual {p0},Landroid/app/Activity;->getIntent()Landroid/content/Intent;
 move-result-object v1
 invoke-virtual {v1},Landroid/content/Intent;->getAction()Ljava/lang/String;
 move-result-object v2
 const-string v3,"android.intent.action.PROCESS_TEXT"
 invoke-virtual {v3,v2},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v3
 if-eqz v3,:share
 const-string v2,"android.intent.extra.PROCESS_TEXT"
 goto :read
 :share
 const-string v3,"android.intent.action.SEND"
 invoke-virtual {v3,v2},Ljava/lang/String;->equals(Ljava/lang/Object;)Z
 move-result v3
 if-eqz v3,:end
 const-string v2,"android.intent.extra.TEXT"
 :read
 invoke-virtual {v1,v2},Landroid/content/Intent;->getCharSequenceExtra(Ljava/lang/String;)Ljava/lang/CharSequence;
 move-result-object v2
 if-eqz v2,:end
 invoke-interface {v2},Ljava/lang/CharSequence;->length()I
 move-result v3
 const/16 v4,100
 invoke-static {v3,v4},Ljava/lang/Math;->min(II)I
 move-result v3
 const/4 v4,0
 invoke-interface {v2,v4,v3},Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
 move-result-object v2
 invoke-interface {v2},Ljava/lang/CharSequence;->toString()Ljava/lang/String;
 move-result-object v2
 invoke-static {v2},Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v2
 const-string v1,"file:///android_asset/index.html#lookup="
 invoke-virtual {v1,v2},Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;
 move-result-object v0
 :end
 return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
 .locals 3
 invoke-super {p0,p1},Lapp/wordleaf/dictionary/Main;->onCreate(Landroid/os/Bundle;)V
 invoke-virtual {p0},Landroid/app/Activity;->getWindow()Landroid/view/Window;
 move-result-object v0
 invoke-virtual {p0},Landroid/app/Activity;->getResources()Landroid/content/res/Resources;
 move-result-object v1
 invoke-virtual {v1},Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;
 move-result-object v1
 iget v2,v1,Landroid/util/DisplayMetrics;->heightPixels:I
 mul-int/lit8 v2,v2,2
 div-int/lit8 v2,v2,3
 const/4 v1,-1
 invoke-virtual {v0,v1,v2},Landroid/view/Window;->setLayout(II)V
 return-void
.end method
