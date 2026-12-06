const sentencePanel=document.querySelector('#sentence-panel');
const sourceText=document.querySelector('#sentence-source');
const sentenceStatus=document.querySelector('#sentence-status');
const sentenceOutput=document.querySelector('#sentence-output');
let analysisRequest=0;

function isSentence(text){
 return text.length>100 || (/\s/.test(text)&&/[.!?;]\s*$/.test(text)) || /[。！？；]/.test(text) || text.trim().split(/\s+/).length>=5 || (/^[\s\S]*[\u3400-\u9fff]/.test(text)&&text.length>=14);
}
function openSentence(text){
 if(text!==undefined && text!==sourceText.value){
  sourceText.value=text;resetSentence();
 }
 sentencePanel.hidden=false;
 sentencePanel.scrollIntoView({block:'start'});
}
function resetSentence(){
 analysisRequest++;
 sentenceOutput.textContent='';sentenceStatus.textContent='';
 document.querySelector('#analyze').disabled=false;
}
document.querySelector('#open-sentence').onclick=()=>openSentence(document.querySelector('#q').value||undefined);
document.querySelector('#close-sentence').onclick=()=>{resetSentence();sentencePanel.hidden=true};
sourceText.oninput=resetSentence;
document.querySelector('#sentence-form').onsubmit=e=>{
 e.preventDefault();
 const text=sourceText.value.trim();
 if(!text){sentenceStatus.textContent='请先输入或粘贴句子。';sourceText.focus();return}
 if(text.length>6000){sentenceStatus.textContent='每次最多分析 6000 个字符，请分段提交。';return}
 const id=++analysisRequest;
 const body=JSON.stringify({text});
 sentenceOutput.textContent='';sentenceStatus.textContent='正在翻译并分析句子…';document.querySelector('#analyze').disabled=true;
 if(window.prompt('sentence',JSON.stringify({id,body}))!=='ok')finishSentence(id,'无法启动请求，请重试。','');
};
function finishSentence(id,error,response){
 if(id!==analysisRequest)return;
 document.querySelector('#analyze').disabled=false;
 if(error){sentenceStatus.textContent=error;return}
 try{
  const result=JSON.parse(response);
  if(typeof result.translation!=='string'||!result.translation.trim()||
   !Array.isArray(result.structure)||!result.structure.length||!result.structure.every(x=>x&&typeof x.span==='string'&&typeof x.explanation==='string')||
   !Array.isArray(result.grammar)||!result.grammar.length||!result.grammar.every(x=>typeof x==='string'))throw Error();
  const fragment=document.createDocumentFragment();
  function line(tag,text){const el=document.createElement(tag);el.textContent=text;fragment.appendChild(el)}
  line('h3','整句译文');line('p',result.translation);line('h3','句子结构');
  for(const part of result.structure){line('strong',part.span);line('p',part.explanation)}
  line('h3','语法要点');for(const point of result.grammar)line('p',point);
  sentenceOutput.appendChild(fragment);sentenceStatus.textContent='';
 }catch{sentenceStatus.textContent='模型未返回完整的译文和结构解析。请重试，或将原文分段。'}
}
