// Generates SVGs with embedded, uncompressed diagrams.net models.
const fs = require('fs');
const path = require('path');
const dir = path.join(__dirname, 'editable-flowcharts');
fs.mkdirSync(dir, { recursive: true });
const diagrams = [
  ['5.3', 'Homepage Navigation', [
    ['start','Start','terminal',1,0],['home','Display homepage','process',1,1],['login','Is login selected?','decision',1,2],['l','L','connector',2,2],['events','View events or participants?','decision',1,3],['display','Display published event or participant information','process',2,3],['leave','Leave the website?','decision',1,4],['stop','Stop','terminal',1,5]
  ], [['start','home'],['home','login'],['login','l','Yes'],['login','events','No'],['events','display','Yes'],['display','home','Return'],['events','leave','No'],['leave','stop','Yes'],['leave','home','No']]],
  ['5.4', 'User Authentication and Role-Based Access', [
    ['l','L','connector',1,0],['input','Enter username and password','input',1,1],['validate','Validate credentials and account access','process',1,2],['valid','Is the account valid?','decision',1,3],['error','Display login error','process',0,3],['password','Is a password change required?','decision',1,4],['change','Enter a new password','input',2,4],['role','Determine user role','decision',1,5],['a','A: Administrator','connector',0,6],['o','O: Organizer','connector',1,6],['j','J: Judge','connector',2,6],['t','T: Tabulator','connector',3,6],['access','Display access error','process',3,5]
  ], [['l','input'],['input','validate'],['validate','valid'],['valid','error','No'],['error','input'],['valid','password','Yes'],['password','change','Yes'],['change','role'],['password','role','No'],['role','a','Administrator'],['role','o','Organizer'],['role','j','Judge'],['role','t','Tabulator'],['role','access','Unauthorized'],['access','input']]],
  ['5.5', 'Administrator Operations', [
    ['a','A','connector',1,0],['menu','Display administrator menu','process',1,1],['events','Manage events or participants?','decision',1,2],['manage','Event and participant management','subprocess',2,2],['staff','Manage staff or assignments?','decision',1,3],['accounts','Staff accounts, judge panel, and tabulator assignments','subprocess',2,3],['review','Review tabulation or reports?','decision',1,4],['results','Review scores, rankings, results, and reports','subprocess',2,4],['advance','Review pageant advancement?','decision',1,5],['p','P','connector',2,5],['publish','Manage event publication?','decision',1,6],['publication','Publish or withdraw an event','subprocess',2,6],['logout','Is logout selected?','decision',1,7],['out','Log out','process',2,7],['stop','Stop','terminal',2,8]
  ], [['a','menu'],['menu','events'],['events','manage','Yes'],['manage','menu','Return'],['events','staff','No'],['staff','accounts','Yes'],['accounts','menu','Return'],['staff','review','No'],['review','results','Yes'],['results','menu','Return'],['review','advance','No'],['advance','p','Yes'],['advance','publish','No'],['publish','publication','Yes'],['publication','menu','Return'],['publish','logout','No'],['logout','out','Yes'],['out','stop'],['logout','menu','No']]],
  ['5.6', 'Event Organizer Operations', [
    ['o','O','connector',1,0],['menu','Display organizer workspace','process',1,1],['events','Manage an event?','decision',1,2],['work','Create or update event information','subprocess',2,2],['candidates','Manage pageant candidates?','decision',1,3],['candidatework','Add candidates and update candidate profiles','subprocess',2,3],['criteria','Manage pageant criteria?','decision',1,4],['criteriawork','Create or update pageant criteria','subprocess',2,4],['advance','Review pageant advancement?','decision',1,5],['p','P','connector',2,5],['logout','Is logout selected?','decision',1,6],['out','Log out','process',2,6],['stop','Stop','terminal',2,7]
  ], [['o','menu'],['menu','events'],['events','work','Yes'],['work','menu','Return'],['events','candidates','No'],['candidates','candidatework','Yes'],['candidatework','menu','Return'],['candidates','criteria','No'],['criteria','criteriawork','Yes'],['criteriawork','menu','Return'],['criteria','advance','No'],['advance','p','Yes'],['advance','logout','No'],['logout','out','Yes'],['out','stop'],['logout','menu','No']]],
  ['5.7', 'Tabulator Operations', [
    ['t','T','connector',1,0],['menu','Display tabulator workspace','process',1,1],['pageant','Is pageant scoring selected?','decision',1,2],['sheet','Open assigned pageant and scoring sheet','subprocess',2,2],['scores','Enter candidate scores','input',2,3],['valid','Are scores valid?','decision',2,4],['error','Display validation error','process',3,4],['save','Save scores','process',2,5],['sports','Are sports matches selected?','decision',1,6],['match','Manage assigned sports matches','subprocess',2,6],['logout','Is logout selected?','decision',1,7],['out','Log out','process',2,7],['stop','Stop','terminal',2,8]
  ], [['t','menu'],['menu','pageant'],['pageant','sheet','Yes'],['sheet','scores'],['scores','valid'],['valid','error','No'],['error','scores'],['valid','save','Yes'],['save','menu','Return'],['pageant','sports','No'],['sports','match','Yes'],['match','menu','Return'],['sports','logout','No'],['logout','out','Yes'],['out','stop'],['logout','menu','No']]],
  ['5.8', 'Judge Workspace', [
    ['j','J','connector',1,0],['menu','Display judge workspace','process',1,1],['event','View assigned or published event?','decision',1,2],['display','Display available event information','process',2,2],['logout','Is logout selected?','decision',1,3],['out','Log out','process',2,3],['stop','Stop','terminal',2,4]
  ], [['j','menu'],['menu','event'],['event','display','Yes'],['display','menu','Return'],['event','logout','No'],['logout','out','Yes'],['out','stop'],['logout','menu','No']]],
  ['5.9', 'Pageant Advancement and Final Scoring', [
    ['p','P','connector',1,0],['review','Display preliminary advancement review','process',1,1],['ready','Are preliminary records ready for review?','decision',1,2],['fix','Display records or validation error','process',0,2],['method','Which advancement method is configured?','decision',1,3],['percentage','Order candidates by preliminary totals','process',0,4],['ranking','Calculate order from portion rankings','process',2,4],['display','Display candidate numbers and proposed order','process',1,5],['ties','Are tie decisions or selections required?','decision',1,6],['resolve','Enter required order, tie reasons, or selections','input',2,6],['confirm','Confirm advancement?','decision',1,7],['valid','Does the submission pass validation?','decision',1,8],['error','Display validation error','process',0,8],['save','Save advancement and finalist order','process',1,9],['report','Display or print finalist report','process',1,10],['final','Score eligible finalists in the final category','subprocess',1,11],['stop','Stop','terminal',1,12]
  ], [['p','review'],['review','ready'],['ready','fix','No'],['fix','review'],['ready','method','Yes'],['method','percentage','Percentage'],['method','ranking','Ranking'],['percentage','display'],['ranking','display'],['display','ties'],['ties','resolve','Yes'],['resolve','confirm'],['ties','confirm','No'],['confirm','review','No'],['confirm','valid','Yes'],['valid','error','No'],['error','review'],['valid','save','Yes'],['save','report'],['report','final'],['final','stop']]]
];
const esc = s => String(s).replace(/&/g,'&amp;').replace(/</g,'&lt;').replace(/>/g,'&gt;').replace(/"/g,'&quot;');
function wrap(s, max=25) { const lines=['']; for (const word of s.split(' ')) { let i=lines.length-1; if (lines[i] && lines[i].length+word.length+1>max) lines.push(word); else lines[i]+=(lines[i]?' ':'')+word; } return lines; }
for (const [number,title,nodes,edges] of diagrams) {
  const W=1480, H=150+Math.max(...nodes.map(n=>n[4]))*150+150;
  const records = Object.fromEntries(nodes.map(([id,label,kind,col,row])=>[id,{id,label,kind,x:80+col*335,y:75+row*150,w:kind==='connector'?100:250,h:kind==='decision'?100:70}]));
  let cells='<mxCell id="0"/><mxCell id="1" parent="0"/>';
  let svg=`<svg xmlns="http://www.w3.org/2000/svg" xmlns:xlink="http://www.w3.org/1999/xlink" width="${W}" height="${H}" viewBox="0 0 ${W} ${H}"`;
  let drawing=`<rect width="100%" height="100%" fill="white"/><defs><marker id="arrow" viewBox="0 0 10 10" refX="9" refY="5" markerWidth="7" markerHeight="7" orient="auto-start-reverse"><path d="M 0 0 L 10 5 L 0 10 z"/></marker></defs>`;
  for (const [i,[from,to,label='']] of edges.entries()) {
    const a=records[from], b=records[to]; const ax=a.x+a.w/2, ay=a.y+a.h/2, bx=b.x+b.w/2, by=b.y+b.h/2;
    const horizontal=Math.abs(bx-ax)>Math.abs(by-ay); let x1,y1,x2,y2;
    if(horizontal){x1=ax+(bx>ax?a.w/2:-a.w/2);y1=ay;x2=bx+(bx>ax?-b.w/2:b.w/2);y2=by;} else {x1=ax;y1=ay+(by>ay?a.h/2:-a.h/2);x2=bx;y2=by+(by>ay?-b.h/2:b.h/2);}
    const d=horizontal?`M ${x1} ${y1} H ${(x1+x2)/2} V ${y2} H ${x2}`:`M ${x1} ${y1} V ${(y1+y2)/2} H ${x2} V ${y2}`;
    drawing+=`<path d="${d}" fill="none" stroke="black" stroke-width="1.5" marker-end="url(#arrow)"/>`;
    if(label) drawing+=`<text x="${(x1+x2)/2+5}" y="${(y1+y2)/2-5}" font-family="Arial" font-size="13" fill="black" paint-order="stroke" stroke="white" stroke-width="4">${esc(label)}</text>`;
    cells+=`<mxCell id="e${i}" value="${esc(label)}" style="edgeStyle=orthogonalEdgeStyle;rounded=0;html=1;endArrow=block;strokeColor=#000000;fontSize=13;" edge="1" parent="1" source="${from}" target="${to}"><mxGeometry relative="1" as="geometry"/></mxCell>`;
  }
  for (const n of Object.values(records)) {
    const {id,label,kind,x,y,w,h}=n; let shape='';
    if(kind==='decision') shape=`<polygon points="${x+w/2},${y} ${x+w},${y+h/2} ${x+w/2},${y+h} ${x},${y+h/2}"/>`;
    else if(kind==='input') shape=`<polygon points="${x+20},${y} ${x+w},${y} ${x+w-20},${y+h} ${x},${y+h}"/>`;
    else if(kind==='connector') shape=`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="30"/>`;
    else shape=`<rect x="${x}" y="${y}" width="${w}" height="${h}" rx="${kind==='terminal'?35:0}"/>`+(kind==='subprocess'?`<path d="M ${x+10} ${y} V ${y+h} M ${x+w-10} ${y} V ${y+h}"/>`:'');
    drawing+=`<g fill="white" stroke="black" stroke-width="1.5">${shape}</g>`;
    const lines=wrap(label,kind==='connector'?14:24); drawing+=`<text x="${x+w/2}" y="${y+h/2-(lines.length-1)*9}" text-anchor="middle" font-family="Arial" font-size="15" fill="black">${lines.map((line,i)=>`<tspan x="${x+w/2}" dy="${i?18:5}">${esc(line)}</tspan>`).join('')}</text>`;
    const styles={decision:'rhombus;',terminal:'rounded=1;arcSize=50;',connector:'rounded=1;arcSize=50;',input:'shape=parallelogram;perimeter=parallelogramPerimeter;',subprocess:'shape=process;',process:'rounded=0;'};
    cells+=`<mxCell id="${id}" value="${esc(label)}" style="${styles[kind]}whiteSpace=wrap;html=1;fillColor=#ffffff;strokeColor=#000000;fontColor=#000000;fontSize=15;" vertex="1" parent="1"><mxGeometry x="${x}" y="${y}" width="${w}" height="${h}" as="geometry"/></mxCell>`;
  }
  const caption=`Figure ${number}: ${title}`; drawing+=`<text x="${W/2}" y="${H-35}" text-anchor="middle" font-family="Arial" font-size="18" font-weight="bold">${esc(caption)}</text>`;
  cells+=`<mxCell id="caption" value="${esc(caption)}" style="text;html=1;align=center;verticalAlign=middle;fontSize=18;fontStyle=1;" vertex="1" parent="1"><mxGeometry x="100" y="${H-60}" width="${W-200}" height="40" as="geometry"/></mxCell>`;
  const xml=`<mxfile host="app.diagrams.net"><diagram name="${esc(caption)}"><mxGraphModel grid="1" gridSize="10" page="1" pageWidth="${W}" pageHeight="${H}"><root>${cells}</root></mxGraphModel></diagram></mxfile>`;
  const base=`figure-${number.replace('.','-')}-${title.toLowerCase().replace(/[^a-z0-9]+/g,'-')}`;
  fs.writeFileSync(path.join(dir,base+'.svg'),svg+` content="${esc(xml)}">${drawing}</svg>`);
  fs.writeFileSync(path.join(dir,base+'.drawio'),xml);
}
console.log(`Generated ${diagrams.length} SVG and Draw.io pairs in ${dir}`);