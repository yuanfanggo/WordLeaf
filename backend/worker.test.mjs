import test from 'node:test';
import assert from 'node:assert/strict';
import worker, {DailyQuota} from './worker.mjs';

test('anonymous app submits only text; model credentials and quotas stay on the server', async t=>{
  const state=new Map();
  const quota=new DailyQuota({storage:{transaction:fn=>fn({get:k=>state.get(k),put:(k,v)=>state.set(k,v)})}},{DAILY_REQUEST_LIMIT:'1'});
  const env={OPENAI_API_KEY:'test-only',QUOTA:{idFromName:x=>x,get:()=>quota}};
  const result={translation:'我走路回家。',structure:[{span:'I',explanation:'主语'}],grammar:['一般现在时']};
  const upstream=t.mock.method(globalThis,'fetch',async(url,init)=>{
    assert.equal(url,'https://api.openai.com/v1/chat/completions');
    assert.equal(init.headers.Authorization,'Bearer test-only');
    assert.equal(JSON.parse(init.body).messages.at(-1).content,'I walk home.');
    return Response.json({choices:[{finish_reason:'stop',message:{content:JSON.stringify(result)}}]});
  });
  const post=body=>worker.fetch(new Request('https://local.test/v1/sentence',{
    method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify(body)
  }),env);
  assert.equal((await post({text:'a',model:'override'})).status,400);
  assert.equal((await post({text:'a'.repeat(6001)})).status,400);
  assert.deepEqual(await (await post({text:'I walk home.'})).json(),result);
  assert.equal((await post({text:'I walk home.'})).status,429);
  assert.equal(upstream.mock.callCount(),1);
});
