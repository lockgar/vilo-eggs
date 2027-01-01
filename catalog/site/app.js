const $=s=>document.querySelector(s),grid=$('#grid'),q=$('#q'),modal=$('dialog'),article=$('article'),repo='https://github.com/lockgar/vilo-eggs',raw='https://raw.githubusercontent.com/lockgar/vilo-eggs/';
let data=[],cat='',sort=$('#sort');
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';'),norm=s=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'');
const glyphs={
'postgresql':['68afff','M4 6a8 3 0 1 0 16 0a8 3 0 1 0-16 0v12a8 3 0 0 0 16 0V6M4 12a8 3 0 0 0 16 0'],
'mariadb':['ffb964','M4 6a8 3 0 1 0 16 0a8 3 0 1 0-16 0v12a8 3 0 0 0 16 0V6M4 12a8 3 0 0 0 16 0'],
'valkey':['62dfb9','M3 5L12 21L21 5M8 5L12 12L16 5'],
'dragonfly':['c298ff','M12 2L5 14H12L10 22L20 9H13L15 2'],
'rabbitmq':['68afff','M3 4H21V10H3ZM3 14H21V20H3ZM7 7H8M7 17H8'],
'mosquitto':['ffb964','M4 4A16 16 0 0 1 20 20M4 10A10 10 0 0 1 14 20M4 16A4 4 0 0 1 8 20'],
'cloudbeaver':['62dfb9','M7 18A5 5 0 0 1 6 8A7 7 0 0 1 19 10A4 4 0 0 1 18 18Z'],
'pgadmin':['c298ff','M4 6a8 3 0 1 0 16 0a8 3 0 1 0-16 0v12a8 3 0 0 0 16 0V6M4 12a8 3 0 0 0 16 0'],
'forgejo':['68afff','M6 4V20M6 14Q18 14 18 5M15 5H21M3 4H9M3 20H9'],
'loki':['ffb964','M4 5H18M4 10H15M4 15H20M4 20H11'],
'adguard-home':['62dfb9','M12 2L21 6V12Q21 18 12 22Q3 18 3 12V6ZM8 12L11 15L16 9'],
'technitium-dns':['c298ff','M9 3H15V9H9ZM12 9V13M5 16V13H19V16M2 16H8V21H2ZM16 16H22V21H16Z'],
'netbox':['68afff','M3 4H21V10H3ZM3 14H21V20H3ZM7 7H8M7 17H8'],
'librenms':['ffb964','M9 3H15V9H9ZM12 9V13M5 16V13H19V16M2 16H8V21H2ZM16 16H22V21H16Z'],
'smokeping':['62dfb9','M2 12H7L10 4L14 20L17 12H22'],
'traefik':['c298ff','M3 12H10L16 5H21M16 19H21L14 19L10 12M18 2L21 5L18 8M18 16L21 19L18 22'],
'headscale':['68afff','M9 3H15V9H9ZM12 9V13M5 16V13H19V16M2 16H8V21H2ZM16 16H22V21H16Z'],
vikunja:['62dfb9','M3 5L5 7L8 3M12 5H21M3 12L5 14L8 10M12 12H21M3 19L5 21L8 17M12 19H21'],
'wiki-js':['68afff','M2 5L7 19L12 8L17 19L22 5'],
n8n:['ff788a','M3 13H10L14 5H21M10 13L15 19H21M2 12H4V14H2ZM19 3H22V6H19ZM19 17H22V20H19Z'],
'paperless-ngx':['83d986','M6 3H19V18H6ZM2 7V22H15M9 8H16M9 12H14'],
'snipe-it':['73bcff','M2 3H22V17H2ZM8 21H16M6 7V13M10 7V13M13 7V13M18 7V13'],
'invoice-ninja':['ffcf74','M4 3H20V22L16 19L12 22L8 19L4 22ZM8 7H16M8 11H16M13 15H16'],
glpi:['8fbaff','M2 3H22V10H2ZM2 14H22V21H2ZM6 6V7M6 17V18'],
documenso:['b39aff','M2 20H22M5 16L7 11L17 1L21 5L11 15ZM15 3L19 7'],
calcom:['aabedc','M3 5H21V21H3ZM7 2V8M17 2V8M3 10H21M8 15H10M14 15H16'],
zammad:['f89950','M3 3H21V17H12L6 22V17H3ZM8 8H16M8 12H13'],
baserow:['5acafa','M2 4H22V20H2ZM2 9H22M2 14H22M9 9V20'],
'eggs-catalog':['65efca','M12 2C7 2 3 12 4 16C6 24 18 24 20 16C21 12 17 2 12 2ZM8 13L12 17L16 10'],
caddy:['5fc8ff','M19 6A9 9 0 1 0 19 18M12 12H22M18 8L22 12L18 16'],
prometheus:['ff9367','M5 18C0 10 10 10 9 2Q17 5 15 11L19 7Q23 14 19 18ZM8 22H16'],
victoriametrics:['a994ff','M2 5L12 21L22 5M8 5L12 12L16 5'],
adminer:['79c7ff','M4 6A8 3 0 1 0 20 6A8 3 0 1 0 4 6V18C4 22 20 22 20 18V6M4 12C4 16 20 16 20 12'],
'swagger-ui':['a7df59','M8 3Q4 3 5 9L2 12L5 15Q4 21 8 21M16 3Q20 3 19 9L22 12L19 15Q20 21 16 21M10 12H14'],
navidrome:['ef88c1','M9 17V6L21 3V15M9 17A3 3 0 1 0 9 18M21 15A3 3 0 1 0 21 16'],
'code-server':['6cbaff','M3 6L18 19L22 17V6L18 4L3 17M18 4V19'],
qdrant:['ee637f','M12 2L21 7V17L12 22L3 17V7ZM3 7L12 12L21 7M12 12V22M16 15L22 21'],
typesense:['ff976a','M3 4H21M12 4V20M8 20H16'],
ollama:['d3dbed','M5 19V9L4 2Q9 2 10 7H14Q15 2 20 2L19 9V19Q12 24 5 19ZM9 12V13M15 12V13M11 17H13'],
'uptime-kuma':['62ebbb','M2 12H7L10 4L14 20L17 12H22'],
grafana:['ff993f','M21 19V9M15 19V4M9 19V12M3 19V16'],
vaultwarden:['8aaaff','M12 2L21 6V12Q20 19 12 22Q4 19 3 12V6ZM12 10V14'],
gitea:['9bdf68','M6 4V20M18 5V9Q18 14 6 14M4 3H8V6H4ZM16 3H20V6H16ZM4 18H8V21H4Z'],
nextcloud:['52c9ff','M7 12A5 5 0 1 0 17 12A5 5 0 1 0 7 12M1 12A3 3 0 1 0 7 12A3 3 0 1 0 1 12M17 12A3 3 0 1 0 23 12A3 3 0 1 0 17 12'],
'stirling-pdf':['ff7883','M5 2H14L20 8V22H5ZM14 2V8H20M9 13H16M9 17H14'],
beszel:['b395ff','M2 4H22V17H2ZM12 17V21M8 21H16M6 12L10 8L14 12L18 8'],
bookstack:['64c3ff','M2 4L12 7L22 4V18L12 21L2 18ZM12 7V21'],
cacti:['80cf78','M12 22V5Q10 1 9 5V12H5V8H2V13Q2 16 9 16V22M12 13Q21 14 21 9V5H18V9H12'],
filebrowser:['ffcb66','M2 5H10L13 8H22V20H2ZM2 10H22'],
'it-tools':['ad98ff','M7 6L1 12L7 18M17 6L23 12L17 18M14 3L10 21'],
meilisearch:['ff80c8','M3 10A7 7 0 1 0 17 10A7 7 0 1 0 3 10M15 15L22 22'],
'nginx-proxy-manager':['59da9c','M3 7H21L16 2M21 17H3L8 22'],
nominatim:['fa9886','M12 22Q-3 5 12 2Q27 5 12 22M9 10A3 3 0 1 0 15 10A3 3 0 1 0 9 10'],
ntfy:['64d4bc','M4 17H20L18 14V9A6 6 0 0 0 6 9V14ZM10 21H14'],
osrm:['72a8ff','M4 20H16Q23 19 18 12H6Q0 10 5 5H20L17 2M20 5L17 8'],
pairdrop:['b5a2ff','M2 9Q12 0 22 9M6 13Q12 7 18 13M9 17Q12 14 15 17M12 21V20'],
'rustdesk-server':['69baff','M2 4H22V17H2ZM8 21H16M9 8L15 10L9 13Z'],
'speedtest-tracker':['81e3ed','M3 18A10 10 0 1 1 21 18M12 15L17 8'],
zabbix:['ff7272','M5 4H19L5 20H19']};
function row(a){let [c,path]=glyphs[a.id]||glyphs['it-tools'];return '<div class="row"><div class="icon" style="color:#'+c+';background:#'+c+'1a"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linejoin="round" stroke-linecap="round"><path d="'+path+'"/></svg></div><div><strong>'+esc(a.name)+'</strong><div class="cat">'+esc(a.cat)+'</div></div></div>'}
function render(){
 let list=data.filter(a=>(!cat||cat===a.cat)&&norm(q.value.trim()).split(/\s+/).every(t=>norm([a.name,a.cat,a.desc,a.id].join(' ')).includes(t)));
 if(sort.value)list.sort((a,b)=>a.name.localeCompare(b.name,'hu')*(sort.value==='az'?1:-1));
 $('#count').textContent=list.length+' alkalmazás';
 $('#cats').innerHTML=['',...new Set(data.map(a=>a.cat))].map(c=>'<button aria-pressed="'+(cat===c)+'" data-cat="'+esc(c)+'">'+esc(c||'Összes')+'</button>').join('');
 grid.innerHTML=list.map(a=>'<a class="card" href="#'+a.id+'">'+row(a)+'<p>'+esc(a.desc)+'</p><div class="bottom"><code>'+esc(a.image.split(':').pop())+'</code><span>Adatlap →</span></div></a>').join('')||'<button class="outline" id="reset">Nincs találat · Szűrők törlése</button>';
}
const help='<h3>Telepítés Pterodactylban</h3><ol><li>Töltsd le a kiválasztott Egg JSON-fájlját.</li><li>Az adminfelületen nyisd meg a Nests → Import Egg menüt, majd válaszd ki a célcsoportot.</li><li>Hozz létre egy tesztszervert az Egghez. Állítsd be a portokat és az adatlap szerinti változókat.</li><li>Az első indítás előtt korlátozd a hozzáférést. Próbáld ki az újraindítást és a mentés visszaállítását is.</li></ol>';
function show(){const id=location.hash.slice(1),a=data.find(x=>x.id===id);
 if(!a&&id!=='help'){modal.close();return}
 article.innerHTML=!a?'<h2>Telepítési útmutató</h2>'+help:row(a)+'<p>'+esc(a.desc)+'</p><div class="actions"><a class="primary" id="download" href="'+raw+'main/'+id+'/egg-'+id+'.json">Egg letöltése ↓</a><a class="outline" href="'+repo+'/tree/main/'+id+'">Forrás ↗</a><a class="outline" href="'+repo+'/actions/workflows/'+id+'.yml">Buildnapló ↗</a></div><p>'+esc(a.format)+' · '+(a.digest?'Docker-tesztelt verzió elérhető':'Nincs rögzített tesztverzió')+'<br>Wings-teszt még nincs igazolva.</p><h3>Docker image</h3><pre>'+esc(a.image)+'</pre><button id="copy">Image másolása</button><h3>Beállítások</h3><p>Elsődleges port: SERVER_PORT<br>'+esc(a.variables.join(' · ')||'Nincs további Egg-változó.')+'</p><h3>Üzembe helyezés</h3><p>'+esc(a.guide.replace(/\x60/g,''))+'</p><details><summary>Importálás lépései</summary>'+help+'</details><h3>Indítóparancs</h3><pre>'+esc(a.startup)+'</pre>'+(a.digest?'<h3>Tesztelt image azonosítója</h3><pre>'+esc(a.digest)+'</pre>':'')+'<a href="'+repo+'/commits/main/'+id+'">Változások ↗</a>';
 if(a){
 $('#copy').onclick=async e=>{try{await navigator.clipboard.writeText(a.image);e.target.textContent='Másolva ✓'}catch{e.target.textContent='Jelöld ki a fenti szöveget'}};
 $('#download').onclick=async e=>{e.preventDefault();const url=e.currentTarget.href;try{const r=await fetch(url);if(!r.ok)throw Error();const json=await r.json();if(!json.meta)throw Error();const link=document.createElement('a');link.download='egg-'+id+'.json';link.href=URL.createObjectURL(new Blob([JSON.stringify(json,null,2)],{type:'application/json'}));link.click();setTimeout(()=>URL.revokeObjectURL(link.href),5000)}catch{location.href=url}}
 }
 modal.showModal();modal.scrollTop=0
}
$('#cats').onclick=e=>{if(e.target.dataset.cat!==undefined){cat=e.target.dataset.cat;render()}};
grid.onclick=e=>{if(e.target.id==='reset'){cat=q.value='';render()}};
q.oninput=sort.onchange=render;$('#help').onclick=()=>location.hash='help';
$('#close').onclick=()=>modal.close();modal.onclose=()=>history.replaceState(null,'',location.pathname+location.search);window.onhashchange=show;
document.onkeydown=e=>{if(e.key==='/'&&!modal.open&&document.activeElement!==q){e.preventDefault();q.focus()}};
async function sync(){try{const r=await fetch(raw+'catalog-data/catalog.json',{cache:'no-store',signal:AbortSignal.timeout(9000)});let items=await r.json();if(!items.length||!items.every(x=>/^[a-z0-9-]+$/.test(x.id)))throw Error();data=items;render();$('#status').textContent='GitHub · Szinkronizálva '+new Date().toLocaleTimeString('hu-HU');if(!modal.open&&location.hash)show()}catch{$('#status').textContent='Helyi katalógus · A GitHub-szinkronizálás átmenetileg nem érhető el.'}}
fetch('catalog.json').then(r=>r.json()).then(items=>{data=items;render();show()}).finally(sync);setInterval(sync,300000);
const ctx=$('#art').getContext('2d');ctx.translate(604,259);ctx.rotate(.31);
let glow=ctx.createRadialGradient(0,0,20,0,0,380);glow.addColorStop(0,'#31dfa52b');glow.addColorStop(1,'#29deb000');ctx.fillStyle=glow;ctx.fillRect(-600,-600,1200,1200);
for(let i=0;i<4;i++){ctx.beginPath();ctx.ellipse(0,0,320+i*43,90+i*23,-.56,0,7);ctx.strokeStyle='#65edcf35';ctx.stroke()}
for(let y=-200;y<=200;y+=6){let r=157*Math.sqrt(1-(y/201)**2)*(1+y/850);for(let t=0;t<6.28;t+=.045){let z=Math.sin(t);ctx.fillStyle='rgba(102,250,208,'+(.43+.28*z-.21*Math.cos(t))+')';ctx.beginPath();ctx.arc(r*Math.cos(t),y+z*r*.18,1.6+z*.8,0,7);ctx.fill()}}
for(let [x,y] of [[-268,70],[310,-176],[213,55],[-234,-130],[-355,204]]){ctx.fillStyle='#87ffda';ctx.beginPath();ctx.arc(x,y,5,0,7);ctx.fill()}
