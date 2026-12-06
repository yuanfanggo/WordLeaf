const affixNotes={
 'un-':'否定或反向','re-':'再次、重新','dis-':'否定、分离或相反','mis-':'错误地','non-':'非、不','pre-':'在……之前','post-':'在……之后','inter-':'在……之间','anti-':'反对、抵抗','over-':'超过、过度或在上方','under-':'在下方或程度不足','sub-':'在下方或次一级','multi-':'多个','semi-':'半、部分','super-':'在上或超出','micro-':'微小','macro-':'宏观、大','co-':'共同','bi-':'二、双','tri-':'三','trans-':'横跨、越过','counter-':'相反或对抗',
 '-ness':'构成名词，表示性质或状态','-less':'缺少……的','-ful':'充满……的，或表示一份的量','-ly':'常构成副词或形容词','-ment':'动作、过程或结果','-able':'可……的','-ible':'可……的','-er':'常指做某事的人或器物','-or':'常指做某事的人或器物','-ism':'主义、制度或现象','-ist':'从业者或主张者','-ity':'性质或状态','-al':'常表示与……有关，也可构成名词','-ous':'具有……性质的','-ive':'有某种作用或倾向的','-ize':'使成为或使发生','-ise':'使成为或使发生','-ify':'使成为','-tion':'动作、状态或结果','-ation':'动作、状态或结果','-ion':'动作、状态或结果','-ship':'身份、关系或技能','-hood':'时期、身份或状态','-dom':'领域或状态','-ic':'与……有关的','-ish':'像……的、略带……的'
};
// Classical roots are explained only for named words, where the sense is known.
const rootFamilies=[
 ['port','拉丁语 portare，意为“携带、运送”','transport import export portable porter transportation'],
 ['spect','拉丁语词根，意为“看、观察”','inspect inspection inspector spectator spectacle retrospect perspective'],
 ['scrib / script','拉丁语 scribere，意为“写”','describe description prescribe prescription manuscript inscription transcribe transcript'],
 ['dict','拉丁语 dicere，意为“说、宣告”','predict prediction dictate dictation contradict verdict dictionary'],
 ['struct','拉丁语 struere，意为“建造、堆放”','construct construction reconstruct structure infrastructure instruct instruction'],
 ['vid / vis','拉丁语 videre，意为“看”','visible invisible vision visual evident video'],
 ['aud','拉丁语 audire，意为“听”','audible inaudible audience auditory audition audio'],
 ['bio','希腊语 bios，意为“生命”','biology biography biological biotechnology biodiversity'],
 ['graph','希腊语 graphein，意为“写、描画”','biography autograph photograph geography graphic paragraph'],
 ['phon','希腊语 phōnē，意为“声音”','telephone microphone phonetic phonology symphony'],
 ['tele','希腊语 tēle，意为“远”','telephone telescope television telegraph'],
 ['chron','希腊语 chronos，意为“时间”','chronology chronological synchronize chronic chronicle'],
 ['geo','希腊语 gē，意为“地球、土地”','geology geography geometry geothermal'],
 ['log / -logy','源于希腊语 logos；-logy 常表示学科或研究','biology geology phonology chronology psychology']
];
const rootNotes=new Map();
for(const [root,gloss,family] of rootFamilies){
 for(const word of family.split(' ')){
  if(!rootNotes.has(word))rootNotes.set(word,[]);
  rootNotes.get(word).push(root+' · '+gloss);
 }
}
const fixedPrefixes={transport:'trans-',export:'ex-',import:'im-',inspect:'in-',predict:'pre-'};
const prefixGloss={'ex-':'向外','im-':'向内','in-':'向内'};
function addFormation(card,term,lemma){
 const panel=document.createElement('details'),title=document.createElement('summary');
 title.textContent='构词解析（word formation）';panel.appendChild(title);
 function note(text){const p=document.createElement('p');p.textContent=text;panel.appendChild(p)}
 if(term!==lemma)note('下面解析原形 '+lemma+' 的构词。');
 let word=lemma,found=false;
 while(Object.prototype.hasOwnProperty.call(derivations,word)){
  const [base,affix]=derivations[word];
  const prefix=affix.endsWith('-');
  note(word+' ← '+(prefix?affix+' + '+base:base+' + '+affix));
  note((prefix?'前缀（prefix）':'后缀（suffix）')+' '+affix+' · '+affixNotes[affix]);
  if(!prefix){
   const ending=affix.slice(1);
   if(base.endsWith('y') && base.slice(0,-1)+'i'+ending===word)note('拼写变化：词尾 y 变为 i，再接 '+affix+'。');
   else if(base.endsWith('e') && base.slice(0,-1)+ending===word)note('拼写变化：去掉词尾 e，再接 '+affix+'。');
   else if(base+base.slice(-1)+ending===word)note('拼写变化：双写词尾字母 '+base.slice(-1)+'，再接 '+affix+'。');
  }
  found=true;word=base;
 }
 if(Object.prototype.hasOwnProperty.call(fixedPrefixes,word)){
  const affix=fixedPrefixes[word];note('前缀（prefix） '+affix+' · '+(affixNotes[affix]||prefixGloss[affix]));found=true;
 }
 const roots=new Set([...(rootNotes.get(lemma)||[]),...(rootNotes.get(word)||[])]);
 for(const item of roots){note('词根（root） '+item);found=true}
 if(word!==lemma){
  const p=document.createElement('p');p.appendChild(document.createTextNode('词基（base） '));p.appendChild(lookupButton(word));panel.appendChild(p);
 }
 if(!found)note('离线词库暂未收录这个词的可靠构词拆解。');
 card.appendChild(panel);
}
