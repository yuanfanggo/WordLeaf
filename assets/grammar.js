const partNames={n:'名词',pl:'复数名词',v:'动词',vt:'及物动词',vi:'不及物动词',a:'形容词',adj:'形容词',adv:'副词',ad:'副词',prep:'介词',pron:'代词',num:'数词',conj:'连词',int:'感叹词',interj:'感叹词',art:'冠词',det:'限定词',aux:'助动词'};
const inflections=[['s','名词复数'],['3','第三人称单数'],['i','现在分词'],['p','过去式'],['d','过去分词'],['r','比较级'],['t','最高级']];
function grammarCard(term){
 const lookup=word=>Object.prototype.hasOwnProperty.call(morphology,word)?morphology[word]:null;
 const entry=lookup(term);
 if(!entry)return null;
 const lemma=entry[1]['0']||term;
 const base=lookup(lemma)||entry;
 const card=document.createElement('article');
 function line(tag,value){const el=document.createElement(tag);el.textContent=value;card.appendChild(el)}
 line('strong',term);
 if(lemma!==term){
  const kind=inflections.filter(([key])=>(entry[1]['1']||'').includes(key)).map(pair=>pair[1]).join('、');
  line('p','原形 '+lemma+(kind?' · '+kind:''));
 }
 for(const [key,meaning] of Object.entries(base[0]))line('p',partNames[key]+' · '+meaning);
 if(!Object.keys(base[0]).length)line('p','词库暂未标注词性');
 const forms=inflections.filter(([key])=>base[1][key]);
 if(forms.length){
  line('h3','常见变形');
  const list=document.createElement('dl');
  for(const [key,label] of forms){
   const dt=document.createElement('dt'),dd=document.createElement('dd');
   dt.textContent=label;dd.textContent=base[1][key];list.appendChild(dt);list.appendChild(dd);
  }
  card.appendChild(list);
 }else line('p','词库未收录其他变形');
 practice(card,term,'en-US','');
 return card;
}
