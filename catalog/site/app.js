const $=s=>document.querySelector(s),grid=$('#grid'),q=$('#q'),modal=$('dialog'),article=$('article'),repo='https://github.com/lockgar/vilo-eggs',raw='https://raw.githubusercontent.com/lockgar/vilo-eggs/';
let data=[],cat='',sort=$('#sort');
const esc=s=>String(s??'').replace(/[&<>"']/g,c=>'&#'+c.charCodeAt(0)+';'),norm=s=>s.toLowerCase().normalize('NFD').replace(/[\u0300-\u036f]/g,'');
const glyphs={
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
