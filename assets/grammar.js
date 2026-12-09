const partNames={
 n: '名词（noun）',
 pl: '复数名词（plural noun）',
 v: '动词（verb）',
 vt: '及物动词（transitive verb）',
 vi: '不及物动词（intransitive verb）',
 a: '形容词（adjective）',
 adj: '形容词（adjective）',
 adv: '副词（adverb）',
 ad: '副词（adverb）',
 prep: '介词（preposition）',
 pron: '代词（pronoun）',
 num: '数词（numeral）',
 conj: '连词（conjunction）',
 int: '感叹词（interjection）',
 interj: '感叹词（interjection）',
 art: '冠词（article）',
 det: '限定词（determiner）',
 aux: '助动词（auxiliary verb）',
};
partNames.phrv='短语动词（phrasal verb）';
// Supplemental entries absent from the POS-tagged dictionary export.
const backoffNoun={n:'退避；在网络或程序重试中，指等待一段时间再重新尝试。例：exponential backoff（指数退避）。'};
Object.assign(morphology,{
 backoff:[backoffNoun,{}],
 'back-off':[backoffNoun,{}],
 'back off':[{phrv:'后退；停止逼迫、批评或干涉。例：Back off!（退后！／别逼我！）'},{'3':'backs off',i:'backing off',p:'backed off',d:'backed off'}],
 'backs off':[{}, {'0':'back off','1':'3'}],
 'backing off':[{}, {'0':'back off','1':'i'}],
 'backed off':[{}, {'0':'back off','1':'pd'}]
});
const inflections=[['s','名词复数（plural）'],['3','第三人称单数（third-person singular）'],['i','现在分词（present participle）'],['p','过去式（past tense）'],['d','过去分词（past participle）'],['r','比较级（comparative）'],['t','最高级（superlative）']];
function lookupButton(term){
 const button=document.createElement('button');
 button.type='button';button.className='lookup-word';button.textContent=term;
 button.setAttribute('aria-label','查词 '+term);
 return button;
}
function appendLookupWords(el,text){
 const parts=text.split(/([A-Za-z]+(?:[-'’][A-Za-z]+)*|[\u3400-\u9fff]+)/g);
 parts.forEach((part,index)=>{if(part)el.appendChild(index%2?lookupButton(part):document.createTextNode(part))});
}
function grammarCard(term){
 const lookup=word=>Object.prototype.hasOwnProperty.call(morphology,word)?morphology[word]:null;
 const entry=lookup(term);
 const technicalSense=softwareTerms.get(term)||kubernetesTerms.get(term);
 if(!entry && !technicalSense)return null;
 const lemma=entry?.[1]['0']||term;
 const base=lookup(lemma)||entry||[{},{}];
 const card=document.createElement('article');
 function line(tag,value){const el=document.createElement(tag);el.textContent=value;card.appendChild(el);return el}
 line('strong','').appendChild(lookupButton(term));
 const meaning=technicalSense||softwareTerms.get(lemma)||kubernetesTerms.get(lemma);
 if(meaning)line('p','计算机 · '+meaning);
 if(lemma!==term){
  const kind=inflections.filter(([key])=>(entry[1]['1']||'').includes(key)).map(pair=>pair[1]).join('、');
  const origin=line('p','原形（base form） ');origin.appendChild(lookupButton(lemma));
  if(kind)origin.appendChild(document.createTextNode(' · '+kind));
 }
 for(const [key,meaning] of Object.entries(base[0]))appendLookupWords(line('p',partNames[key]+' · '),meaning);
 if(!Object.keys(base[0]).length)line('p','词库暂未标注词性');
 addFormation(card,term,lemma);
 const forms=inflections.filter(([key])=>base[1][key]);
 if(forms.length){
  line('h3','常见变形');
  const list=document.createElement('dl');
  for(const [key,label] of forms){
   const dt=document.createElement('dt'),dd=document.createElement('dd');
   dt.textContent=label;appendLookupWords(dd,base[1][key]);list.appendChild(dt);list.appendChild(dd);
  }
  card.appendChild(list);
 }else line('p','词库未收录其他变形');
 practice(card,term,'en-US','');
 return card;
}
