const ipa = {AA:'ɑ',AE:'æ',AH:'ʌ',AO:'ɔ',AW:'aʊ',AY:'aɪ',B:'b',CH:'tʃ',D:'d',DH:'ð',EH:'ɛ',ER:'ɝ',EY:'eɪ',F:'f',G:'ɡ',HH:'h',IH:'ɪ',IY:'i',JH:'dʒ',K:'k',L:'l',M:'m',N:'n',NG:'ŋ',OW:'oʊ',OY:'ɔɪ',P:'p',R:'ɹ',S:'s',SH:'ʃ',T:'t',TH:'θ',UH:'ʊ',UW:'u',V:'v',W:'w',Y:'j',Z:'z',ZH:'ʒ'};
const hints = {AE:'嘴巴张开，舌位靠前，读 /æ/。',TH:'舌尖轻触上下齿间，送气读 /θ/。',DH:'舌尖轻触齿间，同时振动声带读 /ð/。',V:'上齿轻触下唇，振动声带读 /v/。',R:'舌尖向后收，避免碰到上颚。',NG:'舌后部贴近软腭，让气流从鼻腔通过。',IH:'嘴唇放松，短促地读 /ɪ/。'};
const toneNames=['轻声·轻短','一声·高平','二声·上扬','三声·低转','四声·下降'];
function chineseGuide(pinyin){
 return pinyin.split(/\s+/).map(s=>{
  const marks=['','\u0304','\u0301','\u030c','\u0300'];
  const tone=marks.slice(1).findIndex(m=>s.normalize('NFD').includes(m))+1;
  return s+'（'+toneNames[tone]+'）';
 }).join(' ');
}
function englishGuide(text){
 return text.toLowerCase().split(/[^a-z']+/).filter(Boolean).map(w=>{
  const entry=Object.prototype.hasOwnProperty.call(phones,w)&&phones[w];
  if(!entry)return w+'：听慢速示范，留意元音和词尾。';
  const ids=entry.split(' ');
  const sounds=ids.map(id=>{
   const base=id.replace(/\d/g,'');
   const sound=id==='AH0'?'ə':id==='ER0'?'ɚ':ipa[base]||base;
   return id.endsWith('1')?'【'+sound+'】':sound;
  });
  const tip=ids.map(id=>hints[id.replace(/\d/g,'')]).find(Boolean)||'听慢速示范，按顺序连接各个音。';
  return w+'：'+sounds.join(' ')+'。'+(ids.some(id=>id.endsWith('1'))?'【】标出重读元音。':'')+tip;
 }).join('\n');
}
function normalized(s){return s.toLowerCase().replace(/[\s.,!?。，！？‘’'“”"、-]/g,'')}
let pendingPractice=null;
function drawPcm(wave,levels,pcm){
 const view=new DataView(pcm.buffer,pcm.byteOffset,pcm.byteLength);
 const count=Math.floor(pcm.length/2);
 let energy=0;
 for(let i=0;i<count;i++){const v=view.getInt16(i*2,true)/32768;energy+=v*v}
 const rms=Math.sqrt(energy/Math.max(1,count));
 const level=Math.max(0,Math.min(1,(20*Math.log10(Math.max(rms,0.0001))+65)/55));
 levels.shift();levels.push(level);
 const ctx=wave.getContext('2d');ctx.clearRect(0,0,wave.width,wave.height);
 ctx.fillStyle='#286456';
 levels.forEach((v,i)=>{const h=2+v*(wave.height-4);ctx.fillRect(i*5,(wave.height-h)/2,3,h)});
 return rms;
}
function stopCaptureClock(target){
 clearInterval(target.timer);
 if(target.button)target.button.textContent='跟读纠正';
}
function finishCapture(t){
 if(t!==pendingPractice)return;
 stopCaptureClock(t);window.prompt('cancelMic','');
 t.recording=false;
 if(!t.chunks.length){window.micError(3);return}
 const pcm=btoa(t.chunks.join(''));t.chunks=[];
 t.status.textContent='录音结束，正在识别…';
 const result=window.prompt('transcribe',JSON.stringify({text:t.text,lang:t.lang,pcm}));
 if(result!=='ok'){
  t.status.textContent='跟读完成。点「系统识别」再读一次可获取文字反馈。';
  t.retry.hidden=false;pendingPractice=null;
 }
}
window.captureReady=()=>{
 const t=pendingPractice;
 if(!t || !t.button)return;
 t.recording=true;t.chunks=[];t.button.textContent='结束跟读';
 t.status.textContent='请跟读，波形随声音变化。';
 const start=performance.now();let lastSpeech=start,spoken=false;
 t.timer=setInterval(()=>{
  if(t!==pendingPractice){stopCaptureClock(t);return}
  const data=window.prompt('samples',''),now=performance.now();
  if(data===null || data==='unavailable'){
   window.prompt('cancelMic','');window.micError(3);return;
  }
  if(data){
   const raw=atob(data);t.chunks.push(raw);
   const rms=drawPcm(t.wave,t.levels,Uint8Array.from(raw,c=>c.charCodeAt(0)));
   if(rms>0.012){spoken=true;lastSpeech=now}
  }
  if(now-start>12000 || (spoken && now-lastSpeech>1400))finishCapture(t);
 },40);
};
function cancelPractice(){
 if(!pendingPractice)return;
 stopCaptureClock(pendingPractice);
 window.prompt('cancelMic','');
 pendingPractice.status.textContent='跟读已停止。';
 pendingPractice=null;
}
window.micReady=()=>{
 if(pendingPractice && pendingPractice.system)pendingPractice.status.textContent='正在听，请开始跟读。';
};
window.micEnd=()=>{
 if(pendingPractice)pendingPractice.status.textContent='跟读结束，正在识别…';
};
window.micError=code=>{
 if(!pendingPractice)return;
 stopCaptureClock(pendingPractice);
 if(pendingPractice.retry && code!==9)pendingPractice.retry.hidden=false;
 const messages={1:'识别服务连接超时。',2:'语音识别需要网络，请检查连接。',3:'麦克风暂不可用。',6:'没有听到声音，请重新跟读。',7:'没有识别清楚，请靠近麦克风再试一次。',8:'语音服务正忙，请稍后重试。',9:'需要麦克风权限才能显示波形和识别跟读。'};
 pendingPractice.status.textContent=messages[code]||'语音识别不可用，请检查系统语音输入服务。';
 pendingPractice=null;
};
window.micLevel=db=>{
 if(!pendingPractice||!pendingPractice.system||!Number.isFinite(db))return;
 const {wave,levels}=pendingPractice;
 levels.shift();levels.push(Math.max(0,Math.min(1,(db+2)/14)));
 const ctx=wave.getContext('2d');
 ctx.clearRect(0,0,wave.width,wave.height);
 ctx.fillStyle='#286456';
 levels.forEach((level,i)=>{
  const height=1+level*(wave.height-5);
  ctx.fillRect(i*5,(wave.height-height)/2,3,height);
 });
};
function compareSpeech(text,heard){
 const tokens=s=>s.toLowerCase().replace(/[’']/g,'').match(/[a-z0-9]+|[\u3400-\u9fff]/g)||[];
 const expected=tokens(text),actual=tokens(heard);
 if(!expected.length || !actual.length)return '';
 // Align words (or Chinese characters) so a missed word does not shift the rest.
 const rows=Array.from({length:expected.length+1},()=>new Uint16Array(actual.length+1));
 for(let i=expected.length-1;i>=0;i--)for(let j=actual.length-1;j>=0;j--)
  rows[i][j]=expected[i]===actual[j]?1+rows[i+1][j+1]:Math.max(rows[i+1][j],rows[i][j+1]);
 const missing=[],extra=[];
 let i=0,j=0;
 while(i<expected.length || j<actual.length){
  if(i<expected.length && j<actual.length && expected[i]===actual[j]){i++;j++}
  else if(i<expected.length && (j===actual.length || rows[i+1][j]>=rows[i][j+1]))missing.push(expected[i++]);
  else extra.push(actual[j++]);
 }
 const unit=/[\u3400-\u9fff]/.test(text)?'字词':'词';
 return [unit+'匹配 '+rows[0][0]+' / '+expected.length+'。',missing.length?'优先练习「'+missing.join('、')+'」。':'',extra.length?'识别结果中还出现了「'+extra.join('、')+'」。':''].filter(Boolean).join(' ');
}
window.reportSpeech=function(heard){
 const target=pendingPractice;
 pendingPractice=null;
 if(!target)return;
 const {text,status,guide}=target;
 if(!heard){status.textContent='未收到语音结果，可以重新跟读。';return}
 if(normalized(text)===normalized(heard)){
  status.textContent='识别为「'+heard+'」，与目标一致。可再听一遍，对照重音或声调。';return;
 }
 status.textContent='识别为「'+heard+'」，目标是「'+text+'」。\n'+compareSpeech(text,heard)+'\n先听慢速示范，再跟读。\n'+guide;
};
const voicePlayer=new Audio();
let playbackRequest=0;
let cachedVoice=null;
let playbackStatus=null;
function stopPlayback(){
 playbackRequest++;
 voicePlayer.onended=null;
 voicePlayer.pause();
 if(playbackStatus)playbackStatus.textContent='';
 playbackStatus=null;
}
window.addEventListener('pagehide',stopPlayback);
document.addEventListener('visibilitychange',()=>{if(document.hidden)stopPlayback()});
async function demonstrate(text,lang,slow,status){
 stopPlayback();
 const request=playbackRequest;
 playbackStatus=status;
 const key=JSON.stringify({text,lang});
 status.textContent='正在准备发音…';
 try{
  if(!cachedVoice || cachedVoice.key!==key){
   if(window.prompt('render',key)!=='ok')throw Error();
   const deadline=Date.now()+20000;
   let data;
   do{
    await new Promise(resolve=>setTimeout(resolve,80));
    if(request!==playbackRequest)return;
    data=window.prompt('audio','');
    if(!data || data==='unavailable' || Date.now()>deadline)throw Error();
   }while(data==='pending');
   cachedVoice={key,url:'data:audio/wav;base64,'+data};
   voicePlayer.src=cachedVoice.url;
  }
  voicePlayer.currentTime=0;
  voicePlayer.preservesPitch=true;
  voicePlayer.playbackRate=slow?0.6:1;
  voicePlayer.onended=()=>{if(request===playbackRequest)status.textContent='播放完毕。'};
  await voicePlayer.play();
  if(request===playbackRequest)status.textContent=(slow?'正在慢速示范（0.6 倍）':'正在示范（正常速度）')+'「'+text+'」。';
 }catch{
  if(request===playbackRequest){cachedVoice=null;status.textContent='无法播放，请重试并检查系统语音包。'}
 }
}
function practice(card,text,lang,pinyin){
 const panel=document.createElement('details');
 const title=document.createElement('summary');
 title.textContent=(lang==='zh-CN'?'中文':'英文')+'发音 · '+text;
 panel.appendChild(title);
 const guide=lang==='zh-CN'?chineseGuide(pinyin):englishGuide(text);
 const note=document.createElement('p');note.textContent=guide;panel.appendChild(note);
 const status=document.createElement('p');status.setAttribute('role','status');
 const wave=document.createElement('canvas');wave.width=240;wave.height=44;wave.hidden=true;
 wave.setAttribute('aria-label','跟读麦克风音量波形');
 const retry=document.createElement('button');retry.textContent='系统识别';retry.hidden=true;
 retry.onclick=()=>{cancelPractice();stopPlayback();pendingPractice={text,status,guide,wave,levels:Array(48).fill(0),system:true};
  status.textContent='请再跟读一次。';if(window.prompt('listen',JSON.stringify({lang,text}))!=='ok')window.micError(5);
 };
 for(const [action,label] of [['speak','听发音'],['slow','慢速 ×0.6'],['listen','跟读纠正']]){
  const button=document.createElement('button');button.textContent=label;
  button.onclick=()=>{
   if(action!=='listen'){cancelPractice();demonstrate(text,lang,action==='slow',status);return}
   stopPlayback();
   if(pendingPractice && pendingPractice.status===status && pendingPractice.recording){finishCapture(pendingPractice);return}
   cancelPractice();
   wave.hidden=false;wave.getContext('2d').clearRect(0,0,wave.width,wave.height);
   retry.hidden=true;pendingPractice={text,lang,status,guide,wave,button,retry,levels:Array(48).fill(0)};
   drawPcm(wave,pendingPractice.levels,new Uint8Array(0));
   const result=window.prompt('capture',JSON.stringify({lang,text}));
   if(result!=='ok'){
    pendingPractice=null;
    status.textContent='无法启动系统语音识别，请检查手机的语音输入服务。';
   }else status.textContent='正在启动麦克风…';
  };
  panel.appendChild(button);
 }
 panel.appendChild(retry);panel.appendChild(wave);panel.appendChild(status);card.appendChild(panel);
}
function addPractice(card,zh,pinyin,en){
 practice(card,zh,'zh-CN',pinyin);
 if(en)practice(card,en,'en-US','');
}
