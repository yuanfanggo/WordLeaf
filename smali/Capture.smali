.class public Lapp/wordleaf/dictionary/Capture;
.super Ljava/lang/Object;
.field recorder:Landroid/media/AudioRecord;
.field buffer:[B
.method public constructor <init>()V
 .locals 7
 invoke-direct {p0},Ljava/lang/Object;-><init>()V
 const/16 v2,16000
 const/16 v3,16
 const/4 v4,2
 invoke-static {v2,v3,v4},Landroid/media/AudioRecord;->getMinBufferSize(III)I
 move-result v5
 const/16 v6,8192
 invoke-static {v5,v6},Ljava/lang/Math;->max(II)I
 move-result v5
 new-array v6,v5,[B
 iput-object v6,p0,Lapp/wordleaf/dictionary/Capture;->buffer:[B
 const/4 v1,1
 new-instance v0,Landroid/media/AudioRecord;
 invoke-direct/range {v0 .. v5},Landroid/media/AudioRecord;-><init>(IIIII)V
 iput-object v0,p0,Lapp/wordleaf/dictionary/Capture;->recorder:Landroid/media/AudioRecord;
 :start
 invoke-virtual {v0},Landroid/media/AudioRecord;->startRecording()V
 invoke-virtual {v0},Landroid/media/AudioRecord;->getRecordingState()I
 move-result v1
 const/4 v2,3
 if-eq v1,v2,:ok
 new-instance v1,Ljava/lang/IllegalStateException;
 invoke-direct {v1},Ljava/lang/IllegalStateException;-><init>()V
 throw v1
 :end
 .catch Ljava/lang/RuntimeException; {:start .. :end} :fail
 :fail
 move-exception v1
 invoke-virtual {v0},Landroid/media/AudioRecord;->release()V
 throw v1
 :ok
 return-void
.end method
.method public read()Ljava/lang/String;
 .locals 6
 iget-object v0,p0,Lapp/wordleaf/dictionary/Capture;->recorder:Landroid/media/AudioRecord;
 iget-object v1,p0,Lapp/wordleaf/dictionary/Capture;->buffer:[B
 const/4 v2,0
 array-length v3,v1
 const/4 v4,1
 invoke-virtual {v0,v1,v2,v3,v4},Landroid/media/AudioRecord;->read([BIII)I
 move-result v3
 if-ltz v3,:fail
 const/4 v4,2
 invoke-static {v1,v2,v3,v4},Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;
 move-result-object v5
 return-object v5
 :fail
 const-string v5,"unavailable"
 return-object v5
.end method
.method public close()V
 .locals 1
 iget-object v0,p0,Lapp/wordleaf/dictionary/Capture;->recorder:Landroid/media/AudioRecord;
 invoke-virtual {v0},Landroid/media/AudioRecord;->release()V
 return-void
.end method
