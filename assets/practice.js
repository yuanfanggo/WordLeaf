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
function practice(card,text,lang,pinyin){
 const panel=document.createElement('details');
 const title=document.createElement('summary');
 title.textContent=(lang==='zh-CN'?'中文':'英文')+'发音 · '+text;
 panel.appendChild(title);
 const guide=lang==='zh-CN'?chineseGuide(pinyin):englishGuide(text);
 const note=document.createElement('p');note.textContent=guide;panel.appendChild(note);
 const status=document.createElement('p');status.setAttribute('role','status');
 for(const [action,label] of [['speak','听发音'],['slow','慢速 ×0.7'],['listen','跟读纠正']]){
  const button=document.createElement('button');button.textContent=label;
  button.onclick=()=>{
   if(action==='listen')pendingPractice={text,status,guide};
   const result=window.prompt(action,JSON.stringify({lang,text}));
   if(result!=='ok'){
    pendingPractice=null;
    status.textContent=action==='listen'?'无法启动系统语音识别，请检查手机的语音输入服务。':'语音引擎未就绪，请稍后重试或在系统设置中安装对应语言的语音包。';
   }else status.textContent=action==='listen'?'请在系统语音界面跟读，识别服务可能使用网络。':(action==='slow'?'正在慢速示范':'正在示范')+'「'+text+'」。';
  };
  panel.appendChild(button);
 }
 panel.appendChild(status);card.appendChild(panel);
}
function addPractice(card,zh,pinyin,en){
 practice(card,zh,'zh-CN',pinyin);
 if(en)practice(card,en,'en-US','');
}
