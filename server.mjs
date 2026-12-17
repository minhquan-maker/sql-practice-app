import { PGlite } from '@electric-sql/pglite';
import { createServer } from 'node:http';
import { readFileSync, appendFileSync, mkdirSync, existsSync } from 'node:fs';
import assert from 'node:assert';
import Q from './questions.mjs';

const here = new URL('.', import.meta.url);
const db = new PGlite();
await db.exec(readFileSync(new URL('hospital.sql', here), 'utf8'));

// Mỗi lần chạy đều rollback, lỡ DELETE/DROP thì dữ liệu vẫn còn nguyên.
const run = sql => db.transaction(async tx => {
  const r = await tx.query(sql, [], { rowMode: 'array' });
  await tx.rollback();
  const cols = r.fields.map(f => f.name);
  const rows = r.rows.map(row => row.map((v, i) => {
    if (v === null) return null;
    const t = r.fields[i].dataTypeID;
    if (t === 1082) return v.toISOString().slice(0, 10);
    if ([20, 21, 23, 700, 701, 1700].includes(t)) return Number(v);
    return String(v).trimEnd();
  }));
  return { cols, rows };
});

const same = (a, b) => JSON.stringify(a) === JSON.stringify(b);
function grade(mine, ref) {
  const names = c => c.map(x => x.toLowerCase());
  if (mine.cols.length !== ref.cols.length) return { ok: false, msg: `Sai số cột: bạn ${mine.cols.length}, đề cần ${ref.cols.length}.` };
  if (mine.rows.length !== ref.rows.length) return { ok: false, msg: `Sai số dòng: bạn ${mine.rows.length}, đúng là ${ref.rows.length}.` };
  if (!same(mine.rows, ref.rows)) {
    const sorted = r => r.map(x => JSON.stringify(x)).sort();
    return { ok: false, msg: same(sorted(mine.rows), sorted(ref.rows)) ? 'Đúng dữ liệu nhưng SAI THỨ TỰ (xem ORDER BY).' : 'Đúng số dòng nhưng sai giá trị hoặc thứ tự cột.' };
  }
  if (!same(names(mine.cols), names(ref.cols))) return { ok: true, msg: `Đúng dữ liệu. Tên cột đề yêu cầu: ${ref.cols.join(', ')}.` };
  return { ok: true, msg: 'Đúng.' };
}

if (process.argv.includes('--test')) {
  for (const [set, list] of Object.entries(Q)) for (const [i, q] of list.entries()) {
    const r = await run(q[3]);
    assert(r.rows.length, `${set}${i + 1} rỗng`);
    assert(grade(r, r).ok);
    console.log(set + (i + 1), r.cols.join(','), JSON.stringify(r.rows));
  }
  assert(!grade({ cols: ['a'], rows: [[2], [1]] }, { cols: ['a'], rows: [[1], [2]] }).ok);
  await run('DELETE FROM Bill');
  assert((await run('SELECT COUNT(*) FROM Bill')).rows[0][0] === 9, 'rollback hỏng');
  console.log('OK');
  process.exit(0);
}

// Trong thư mục Final-exam thì ghi vào 03-practice, còn clone riêng thì ghi vào ./my-attempts
const attempts = new URL(existsSync(new URL('../03-practice/', here)) ? '../03-practice/my-attempts/' : 'my-attempts/', here);
createServer(async (req, res) => {
  const send = (o, type = 'application/json') => { res.writeHead(200, { 'Content-Type': type + '; charset=utf-8' }); res.end(typeof o === 'string' ? o : JSON.stringify(o)); };
  if (req.method === 'GET') {
    if (req.url === '/q') return send(Object.fromEntries(Object.entries(Q).map(([k, v]) => [k, v.map(q => q.slice(0, 3))])));
    return send(readFileSync(new URL('index.html', here), 'utf8'), 'text/html');
  }
  // Bắt buộc JSON để trang web khác không POST vào localhost được.
  if (req.headers['content-type'] !== 'application/json') { res.writeHead(415); return res.end(); }
  try {
    let body = '';
    for await (const c of req) body += c;
    const { sql, set, i, check, answer } = JSON.parse(body);
    if (answer) return send({ answer: Q[set]?.[i]?.[3] });
    const out = await run(sql).catch(e => ({ error: e.message }));
    const q = check && Q[set]?.[i];
    if (q) {
      out.grade = out.error ? { ok: false, msg: 'Query lỗi.' } : grade(out, await run(q[3]));
      mkdirSync(attempts, { recursive: true });
      const now = new Date();
      const who = (req.socket.remoteAddress || 'x').replace(/^::ffff:/, '').replace(/[^\w.-]/g, '_');
      appendFileSync(new URL(now.toLocaleDateString('sv') + (who === '127.0.0.1' || who === '::1' ? '' : '-' + who) + '.sql', attempts),
        `-- ${set}${i + 1} ${now.toLocaleTimeString('sv')} ${out.grade.ok ? 'ĐÚNG' : 'SAI'}\n${sql}\n\n`);
    }
    send(out);
  } catch (e) { send({ error: e.message }); }
}).listen(3131, process.env.HOST || '127.0.0.1', () => console.log('Mở http://localhost:3131  (Ctrl+C để tắt)'));
