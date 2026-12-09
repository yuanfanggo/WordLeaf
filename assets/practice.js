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
window.reportSpeech=function(heard){
 const target=pendingPractice;
 pendingPractice=null;
 if(!target)return;
 const {text,status,guide}=target;
 if(!heard){status.textContent='未收到语音结果，可以重新跟读。';return}
 if(normalized(text)===normalized(heard)){
  status.textContent='识别为「'+heard+'」，与目标一致。可再听一遍，对照重音或声调。';return;
 }
 status.textContent='识别为「'+heard+'」，目标是「'+text+'」。先听慢速示范，再跟读。\n'+guide;
};
const voicePlayer=new Audio();
const phonemePlayer=new Audio();
let phonemeTimer;
let playbackRequest=0;
let cachedVoice=null;
let playbackStatus=null;
function stopPlayback(){
 playbackRequest++;
 clearTimeout(phonemeTimer);
 phonemePlayer.onended=null;
 phonemePlayer.onerror=null;
 phonemePlayer.pause();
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
function phonemeSequence(text){
 const words=text.trim().toLowerCase().split(/[\s-]+/);
 if(!words.every(word=>Object.prototype.hasOwnProperty.call(phones,word)))return [];
 return words.flatMap(word=>phones[word].split(' ').map(id=>
  id==='AH0'||id==='ER0'?id:id.replace(/\d/g,'')));
}
function playPhonemes(sequence,status){
 stopPlayback();
 playbackStatus=status;
 const request=playbackRequest;
 const marks=sequence.map(id=>{
  const mark=document.createElement('span');
  mark.textContent=id==='AH0'?'ə':id==='ER0'?'ɚ':ipa[id];
  return mark;
 });
 status.replaceChildren(...marks.flatMap(mark=>[mark,' ']));
 function failed(){
  if(request===playbackRequest)status.textContent='音标播放失败，请重试。';
 }
 function play(index){
  if(request!==playbackRequest)return;
  marks.forEach((mark,i)=>mark.style.backgroundColor=i===index?'#ffe495':'');
  if(index===marks.length)return;
  phonemePlayer.src='phonemes/'+sequence[index]+'.wav';
  phonemePlayer.onerror=failed;
  phonemePlayer.onended=()=>{phonemeTimer=setTimeout(()=>play(index+1),300)};
  phonemePlayer.play().catch(failed);
 }
 play(0);
}
function practice(card,text,lang,pinyin){
 const panel=document.createElement('details');
 const title=document.createElement('summary');
 title.textContent=(lang==='zh-CN'?'中文':'英文')+'发音 · '+text;
 panel.appendChild(title);
 const guide=lang==='zh-CN'?chineseGuide(pinyin):englishGuide(text);
 const note=document.createElement('p');note.textContent=guide;panel.appendChild(note);
 const status=document.createElement('p');status.setAttribute('role','status');
 const sequence=lang==='en-US'?phonemeSequence(text):[];
 const actions=[['speak','听发音'],['slow','慢速 ×0.6']];
 if(sequence.length)actions.push(['phonemes','逐音标读']);
 actions.push(['listen','跟读纠正']);
 for(const [action,label] of actions){
  const button=document.createElement('button');button.textContent=label;
  button.onclick=()=>{
   if(action==='phonemes'){playPhonemes(sequence,status);return}
   if(action!=='listen'){demonstrate(text,lang,action==='slow',status);return}
   stopPlayback();
   pendingPractice={text,status,guide};
   const result=window.prompt(action,JSON.stringify({lang,text}));
   if(result!=='ok'){
    pendingPractice=null;
    status.textContent='无法启动系统语音识别，请检查手机的语音输入服务。';
   }else status.textContent='请在系统语音界面跟读，识别服务可能使用网络。';
  };
  panel.appendChild(button);
 }
 panel.appendChild(status);card.appendChild(panel);
}
function addPractice(card,zh,pinyin,en){
 practice(card,zh,'zh-CN',pinyin);
 if(en)practice(card,en,'en-US','');
}
