import { instruction } from './prompt.mjs';

function reply(status, body) {
  return Response.json(body, {status, headers: {'Cache-Control': 'no-store'}});
}

async function readText(request) {
  const reader = request.body?.getReader();
  if (!reader) return null;
  const decoder = new TextDecoder('utf-8', {fatal: true});
  let size = 0, body = '';
  try {
    while (true) {
      const {value, done} = await reader.read();
      if (done) break;
      size += value.byteLength;
      if (size > 32768) { await reader.cancel(); return null; }
      body += decoder.decode(value, {stream:true});
    }
    const data = JSON.parse(body + decoder.decode());
    if (!data || typeof data.text !== 'string' || Object.keys(data).length !== 1) return null;
    const text = data.text.trim();
    return text.length && text.length <= 6000 ? text : null;
  } catch { return null; }
}

// One global counter serializes reservations across Workers and survives restarts.
export class DailyQuota {
  constructor(state, env) { this.storage = state.storage; this.env = env; }
  async fetch() {
    const day = new Date().toISOString().slice(0,10);
    const limit = Number(this.env.DAILY_REQUEST_LIMIT || 200);
    if (!Number.isSafeInteger(limit) || limit < 1) return new Response(null,{status:503});
    const accepted = await this.storage.transaction(async tx => {
      const last = await tx.get('usage');
      const count = last?.day === day ? last.count : 0;
      if (count >= limit) return false;
      await tx.put('usage',{day,count:count+1});
      return true;
    });
    return new Response(null,{status:accepted ? 204 : 429});
  }
}

export default {
  async fetch(request, env) {
    if (new URL(request.url).pathname !== '/v1/sentence') return reply(404,{error:'not_found'});
    if (request.method !== 'POST') return reply(405,{error:'method_not_allowed'});
    if (request.headers.get('content-type')?.split(';')[0].trim().toLowerCase() !== 'application/json')
      return reply(415,{error:'invalid_content_type'});
    const text = await readText(request);
    if (!text) return reply(400,{error:'invalid_text'});
    if (!env.OPENAI_API_KEY) return reply(503,{error:'service_unavailable'});
    try {
      const gate=env.QUOTA.get(env.QUOTA.idFromName('global'));
      const reservation=await gate.fetch('https://quota.internal/reserve');
      if (!reservation.ok) return reply(reservation.status,{error:'quota_unavailable'});
      const response=await fetch('https://api.openai.com/v1/chat/completions',{
        method:'POST',redirect:'error',signal:AbortSignal.timeout(90000),
        headers:{Authorization:'Bearer '+env.OPENAI_API_KEY,'Content-Type':'application/json'},
        body:JSON.stringify({model:env.OPENAI_MODEL || 'gpt-4o-mini',max_completion_tokens:6000,
          response_format:{type:'json_object'},messages:[
            {role:'system',content:instruction},{role:'user',content:text}
          ]})
      });
      if (!response.ok) return reply(503,{error:'provider_unavailable'});
      const completion=(await response.json()).choices?.[0];
      if (completion?.finish_reason !== 'stop') return reply(502,{error:'incomplete_analysis'});
      const data=JSON.parse(completion.message.content);
      if (typeof data?.translation !== 'string' || !data.translation.trim() ||
          !Array.isArray(data.structure) || !data.structure.length ||
          !data.structure.every(x=>typeof x?.span==='string' && typeof x.explanation==='string') ||
          !Array.isArray(data.grammar) || !data.grammar.length || !data.grammar.every(x=>typeof x==='string'))
        return reply(502,{error:'invalid_analysis'});
      return reply(200,{translation:data.translation,structure:data.structure.map(({span,explanation})=>({span,explanation})),grammar:data.grammar});
    } catch { return reply(503,{error:'service_unavailable'}); }
  }
};
