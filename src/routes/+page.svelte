<script>
 const projects=[
 ['Axore Transit','Transit tracking for Kuala Lumpur','Vue · FastAPI · PostgreSQL · Google Cloud','A bus can switch routes during the day. To show where it is now and reconstruct earlier trips, I stored timestamped vehicle positions alongside route information.','I built a pipeline that collected GTFS Realtime positions every 30 seconds. I separated collection from the public API on Cloud Run so opening the map didn’t trigger a fresh request to the transport provider.'],
 ['Orbital Outlaws','A space combat game built around orbital mechanics','Python · FastAPI · Docker','In orbit, a ship keeps moving after its engines cut out. A player needs to see how a short burn changes the next encounter.','I built a Newtonian simulation and tools for plotting trajectories, measuring separation and planning rendezvous. Players can switch reference frames to study motion relative to another body.'],
 ['TaxOn','AI-assisted review of corporate expenses','Python · Vue · FAISS · PostgreSQL','Reviewers need to see why a transaction received a classification. I built a workflow that pairs each proposed tax treatment with a confidence score, reasoning and references to Malaysian tax legislation.','I implemented spreadsheet imports, concurrent batch processing and two analysis modes. The application retrieves relevant legal text and flags uncertain classifications for review.'],
 ['Artiselite','Spreadsheet imports for a client application','Power Apps · Power Automate · Dataverse','I worked on a three-person team building a client application with Microsoft Power Platform. I connected an Excel attachment control in Power Apps to a Power Automate flow that processed records for Dataverse.','I also worked on a map feature that converted geographic coordinates into street addresses.']
 ];
 const github='https://github.com/MaxKuftinec', linkedin='https://www.linkedin.com/in/amirulsapar/';
 const line=(i)=>Array.from({length:101},(_,j)=>{
 const x=(j-50)/50,y=(i-36)/36;
 const z=110*Math.exp(-5*((x+.25)**2+(y-.23)**2))-118*Math.exp(-6*((x-.33)**2+(y+.22)**2));
 return (j?'L':'M')+(260+x*187+y*59).toFixed(1)+' '+(202+y*104-x*31+z).toFixed(1)
 }).join('');
</script>
<svelte:head><title>Amirul Sapar — Software Engineer</title><meta name="description" content="Software engineer in Kuala Lumpur working on transit data, web applications and physics simulations. Explore selected projects by Amirul Sapar."/></svelte:head>
<header id="top"><a href="#top" class="brand" aria-label="Amirul Sapar home">AS<span>.</span></a><nav><a href="#work">Work</a><a href="#about">About</a><a href={github}>GitHub ↗</a><a class="contact" href={linkedin}>LinkedIn ↗</a></nav></header>
<main>
<section class="hero">
<div><div class="label"><i></i>Kuala Lumpur, Malaysia</div>
<h1>Amirul Sapar<span>.</span></h1>
<h2>Software Engineer</h2>
<p>I build full-stack applications in Python and JavaScript. My work ranges from tracking buses in Kuala Lumpur to simulating spacecraft in orbit.</p>
<div class="actions"><a href="#work">View work　↓</a><a href="Amirul-Sapar.pdf" download="Amirul-Sapar.pdf">Résumé　<svg width="16" height="16" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.5"><path d="M8 1v9m-4-4 4 4 4-4M2 10v4h12v-4"/></svg></a></div></div>
<figure aria-hidden="true"><svg viewBox="0 0 520 403" fill="none">
<defs><pattern id="grid" width="16" height="16" patternUnits="userSpaceOnUse"><circle cx="8" cy="8" r=".8" fill="#bcb8ae"/></pattern></defs>
<rect width="520" height="403" fill="url(#grid)"/>
<path stroke="#52544f" d="M0 8h16M8 0v16M504 8h16M512 0v16M0 392h16M8 384v16M504 392h16M512 384v16"/>
{#each Array(73) as _,i}<path d={line(i)} stroke="#e54820" stroke-width="1.35"/>{/each}
</svg><figcaption>Fig. 01　/　Surface plot</figcaption></figure>
</section>
<section id="work"><div class="heading"><h2>Selected work</h2><small>01 — 04</small></div>
{#each projects as p,i}
<details><summary><small>0{i+1}</small><div><h3>{p[0]}</h3><p>{p[1]}</p></div><div class="tools">{p[2]}</div><b aria-hidden="true"></b></summary>
<div class="body"><p>{p[3]}</p><p>{p[4]}</p></div></details>
{/each}</section>
<section id="about"><h2>About me</h2><div><p>I’m a software engineer based in Kuala Lumpur. Studying physics at Universiti Kebangsaan Malaysia taught me to ask what a measurement actually tells us. That question comes up surprisingly often in software.</p><p>Take a bus that passes a stop between two GPS readings. We can estimate when it crossed the stop, but did it actually stop for passengers? I’ve worked on distinguishing those events in transit data.</p><p>I’ve also mentored two interns at Axore, led a team at Gamuda AI Academy and automated validation tasks with Python at B. Braun.</p>
<a href={linkedin}>Get in touch on LinkedIn ↗</a></div></section>
</main>
<footer>Amirul Sapar <a href="#top">Back to top ↑</a></footer>
<style>
@font-face{font-family:Manrope;src:url('/type.woff2');font-display:swap}
:global(*){box-sizing:border-box}
:global(body){font:16px Manrope,Arial,sans-serif;background:#faf9f5;color:#1b201e;margin:auto;width:min(88%,1160px)}
a{color:inherit;text-decoration:none}a:hover,summary:hover h3,span{color:#d83b13}
header,nav,.actions,.heading,footer,.label,.actions a{display:flex;align-items:center}
header,.heading,footer{justify-content:space-between}
header{height:94px;border-bottom:1px solid #cccac1}
.brand{font-size:33px;font-weight:850;letter-spacing:-3px}
nav,.actions,footer{font-size:14px;font-weight:700;gap:34px}
.contact{border:1px solid;padding:10px 17px;border-radius:7px}
.hero{display:grid;grid-template-columns:54% 46%;align-items:center;padding:clamp(65px,7vw,105px) 0}
figure{margin:0;position:relative}figure svg{width:100%;display:block}
.label,figcaption,small,.tools{font:12px/1.55 'Courier New',monospace;letter-spacing:.065em;text-transform:uppercase;color:#565952}
i{background:#ec4b20;height:8px;width:8px;margin-right:11px;border-radius:50%}
figcaption{position:absolute;right:0;bottom:-24px;font-size:10px}
h1,h2,h3,p{margin:0}
h1{font-size:clamp(54px,7.4vw,98px);letter-spacing:-.078em;line-height:1.1;margin:24px 0 9px;font-weight:800}
h2{font-size:clamp(30px,3vw,42px);letter-spacing:-.05em;line-height:1.2}
.hero h2{font-weight:550;font-size:clamp(25px,2.65vw,36px)}
p{line-height:1.72;color:#50534e}
.hero p{font-size:18px;margin:23px 0 32px;max-width:min(94%,475px)}
.actions{gap:13px}.actions a{justify-content:center;border:1px solid #bbbdb6;border-radius:7px;height:50px;padding:0 22px}
.actions a:first-child{background:#1b201e;color:white;border:none}
.actions a:hover{background:#c43b17;color:white}
.heading{border-bottom:2px solid;padding-bottom:24px;align-items:baseline}
details{border-bottom:1px solid #cccac1}
summary{cursor:pointer;list-style:none;display:grid;align-items:center;grid-template-columns:7% 1fr 31% 42px;padding:30px 0}
summary::-webkit-details-marker{display:none}
h3{font-size:26px;letter-spacing:-.045em;margin-bottom:5px}
.tools{text-transform:none;letter-spacing:0;font-size:13px;padding-right:25px}
b{border:1px solid #cccac1;border-radius:50%;width:40px;height:40px;display:grid;place-content:center;font:24px Arial}
b:before{content:'+'}details[open] b:before{content:'−'}
.body{margin:0 7% 30px;max-width:660px}.body p+p{margin-top:12px}
#about{padding:90px 0;display:grid;grid-template-columns:36% 1fr;font-size:18px}
#about p{margin-bottom:20px;max-width:655px}#about a{font-weight:700;text-decoration:underline;text-underline-offset:5px}
footer{border-top:1px solid #cccac1;padding:28px 0}
@media(max-width:800px){
header{height:75px}nav{gap:16px;font-size:13px}.brand{font-size:26px}.contact{border:none;padding:0}
.hero,#about{display:block;padding:50px 0}
h1{font-size:12.7vw;margin:18px 0 6px}.hero p,#about{font-size:16px}
figure{width:min(96%,420px);margin:38px auto 25px}
summary{grid-template-columns:10% 1fr 32px;padding:22px 0}b{grid-row:1;grid-column:3;width:32px;height:32px}
.tools{grid-column:2/4;margin-top:10px;font-size:12px}summary p{font-size:14px}h3{font-size:21px}
#about h2{margin-bottom:22px}.actions a{padding:0 16px}.body{margin-left:10%;margin-right:0}
}
@media(max-width:380px){nav{gap:10px;font-size:12px}.actions a{padding:0 12px}}
</style>
