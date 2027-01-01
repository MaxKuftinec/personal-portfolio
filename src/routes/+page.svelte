<script>
  const projects = [
    {
      name: 'Axore Transit',
      image: 'map',
      description: 'Real-time public transport tracking',
      stack: 'Vue · FastAPI · PostgreSQL · Google Cloud',
      story: 'A bus can switch routes during the day. To show its current location and reconstruct earlier trips, I stored timestamped positions alongside route information. I built a pipeline that collected GTFS Realtime positions every 30 seconds and ran it separately from the public API on Cloud Run'
    },
    {
      name: 'Orbital Outlaws',
      image: 'orbit',
      description: 'A game of orbital mechanics',
      stack: 'Python · FastAPI · Docker',
      story: 'A ship keeps moving after its engines cut out. I built a Newtonian simulation with tools for plotting trajectories and planning rendezvous. Players can switch reference frames to see how a short burn changes their motion relative to another body'
    },
    {
      name: 'TaxOn',
      image: 'tax',
      description: 'AI-assisted tax review',
      stack: 'Vue · Python · FAISS · PostgreSQL',
      story: 'I built a workflow that processes batches of corporate transactions from spreadsheets. It retrieves relevant passages from Malaysian tax legislation and pairs each proposed classification with a confidence score, reasoning and references for reviewers'
    }
  ];
</script>

<svelte:head>
  <title>Amirul Sapar — Software Engineer in Kuala Lumpur</title>
  <meta name="description" content="Explore Amirul Sapar’s work in full-stack development, public transport tracking, orbital simulation and AI-assisted tax review." />
</svelte:head>

<header id="top">
  <a class="brand" href="#top" aria-label="Amirul Sapar home">
    <svg aria-hidden="true" viewBox="0 0 65 36" fill="currentColor">
      <path fill-rule="evenodd" d="M0 34 22 2H34L32 34H23L23.3 28H14L10 34ZM18 21H24L25 11Z"/>
      <path d="M64 12H55C55 7 45 7 45 11C45 15 63 12 63 23C63 38 33 39 33 24H42C43 30 54 29 54 25C54 21 36 24 36 13C36 -2 64 -3 64 12Z"/>
    </svg>
    <span>Amirul Sapar</span>
  </a>
  <nav>
    <a href="#work">Work</a>
    <a href="#about">About</a>
    <a href="https://github.com/MaxKuftinec">GitHub <span class="external" aria-hidden="true"></span></a>
    <a class="resume" href="/Amirul-Sapar.pdf" download>Résumé ↓</a>
  </nav>
</header>

<main>
  <section class="hero">
    <div>
      <div class="location">Kuala Lumpur, MY</div>
      <h1>Software<br />Engineer<span>.</span></h1>
      <p>I’m Amirul Sapar. I build web applications and data pipelines, from tracking buses in Kuala Lumpur to simulating spacecraft in orbit</p>
      <a class="cta" href="#work">Explore my work &nbsp;↓</a>
    </div>
    <img class="skyline" src="/images/kl.webp" alt="A bus passing through Kuala Lumpur beneath the Petronas Twin Towers" width="1280" height="1024" fetchpriority="high" />
  </section>

  <section id="work">
    <h2>Selected work</h2>
    <div class="cards">
      {#each projects as project}
        <details>
          <summary>
            <img src="/images/{project.image}.webp" alt="" width="800" height="400" />
            <strong>{project.name} <span aria-hidden="true"></span></strong>
            <span>{project.description}</span>
            <small>{project.stack}</small>
          </summary>
          <p>{project.story}</p>
        </details>
      {/each}
    </div>
  </section>

  <section id="about">
    <img src="/images/amirul.webp" alt="Amirul Sapar" width="900" height="900" loading="lazy" />
    <div>
      <h2>About me</h2>
      <p>My background in physics shapes how I approach software. I like working on problems where the data tells only part of the story</p>
      <p>Two GPS readings can help us estimate when a bus passed a stop. Did it actually stop for passengers? That’s the kind of question I explore in my transit work</p>
      <p>I’ve also mentored two interns at Axore, led a team at Gamuda AI Academy and built Excel import workflows with Power Apps and Power Automate at Artiselite</p>
      <a href="https://www.linkedin.com/in/amirulsapar/">Get in touch on LinkedIn <span class="external" aria-hidden="true"></span></a>
    </div>
  </section>
</main>
<footer>Amirul Sapar <a href="#top">Back to top ↑</a></footer>

<style>
  @font-face {
    font-family: Manrope;
    src: url('/type.woff2') format('woff2');
    font-weight: 200 800;
    font-display: swap;
  }

  :global(*) { box-sizing: border-box; }
  :global(body) {
    --blue: #073dd4;
    background: #fffcf6;
    color: #0a1733;
    font: 500 clamp(16px, 1.48vw, 19px)/1.5 Manrope, Arial, sans-serif;
    margin: auto;
    width: min(91%, 1200px);
  }
  h1, h2, p { margin: 0; }
  h1, h2, strong, .brand { font-weight: 800; letter-spacing: -.055em; }
  h2 { font-size: clamp(34px, 4.3vw, 56px); line-height: 1.1; }
  a { color: inherit; text-decoration: none; font-weight: 700; }
  .external { display: inline-block; width: .55em; height: .55em; border-top: 2px solid; border-right: 2px solid; position: relative; }
  .external::before { content: ""; position: absolute; top: -1px; right: -1px; width: .7em; height: 2px; background: currentColor; transform-origin: right center; transform: rotate(-45deg); }
  a:hover, summary:hover strong, h1 span, svg { color: var(--blue); }
  :focus-visible { outline: 3px solid var(--blue); outline-offset: 5px; }
  img { display: block; width: 100%; height: auto; }
  header, footer, nav, .brand { display: flex; align-items: center; }
  header, footer { justify-content: space-between; }
  header { border-bottom: 1.5px solid; padding: 15px 0; }
  .brand { gap: 16px; font-size: clamp(22px, 2.4vw, 32px); }
  svg { width: 58px; }
  nav { gap: clamp(18px, 3vw, 42px); font-size: clamp(15px, 1.45vw, 18px); }
  .resume, .cta { border-radius: 6px; }
  .resume { border: 2px solid; padding: 7px 15px; }
  .hero { display: grid; grid-template-columns: 44% 56%; align-items: center; padding: 28px 0 35px; }
  .skyline { mix-blend-mode: multiply; }
  .location, small { font-family: ui-monospace, Consolas, monospace; }
  .location { font-size: .83em; text-transform: uppercase; font-weight: 700; letter-spacing: .065em; }
  .location::before { content: ''; display: inline-block; background: #f6670a; width: .74em; height: .74em; margin-right: 1em; }
  h1 { font-size: min(8.7vw, 115px); line-height: .95; letter-spacing: -.079em; margin: .26em 0; }
  .hero p { font-size: 1.15em; line-height: 1.42; max-width: 36ch; }
  .cta { display: inline-block; background: var(--blue); color: white; margin-top: 1.4em; padding: .72em 1.25em; }
  .cta:hover { background: #0a1733; color: white; }
  .cards { display: grid; grid-template-columns: repeat(3, 1fr); gap: 2.2%; margin-top: 28px; }
  summary { cursor: pointer; list-style: none; font-size: .97em; }
  summary::-webkit-details-marker { display: none; }
  strong { display: block; font-size: clamp(22px, 2.42vw, 32px); margin: .32em 0 .07em; }
  strong span { display: inline-block; width: .34em; height: .34em; border-right: 2px solid; border-bottom: 2px solid; transform: translateY(-.17em) rotate(45deg); }
  details[open] strong span { transform: translateY(-.04em) rotate(225deg); }
  small { display: block; margin-top: .7em; font-size: clamp(12px, 1.12vw, 15px); }
  details p { font-size: .9em; margin-top: 1em; }
  #about, footer { border-top: 1px solid; }
  #about { display: grid; grid-template-columns: 37% 1fr; gap: 5%; margin-top: 46px; padding: 42px 0; align-items: center; }
  #about img { aspect-ratio: 1.2; object-fit: cover; object-position: center 27%; border-radius: 10px; }
  #about p { margin: .85em 0; }
  #about a { color: var(--blue); text-decoration: underline; text-underline-offset: 5px; }
  footer { font-size: 15px; padding: 24px 0; }

  @media (max-width: 760px) {
    .brand span { display: none; }
    svg { width: 42px; }
    nav { gap: 3vw; font-size: clamp(12px, 3.4vw, 15px); }
    .resume { padding: 6px 8px; border-width: 1px; }
    .hero, .cards, #about { grid-template-columns: 1fr; gap: 30px; }
    .hero { padding-top: 40px; }
    h1 { font-size: min(18vw, 96px); }
    .skyline { max-width: 530px; justify-self: center; }
    .cards { margin-top: 20px; }
    strong { font-size: 25px; }
    #about img { max-width: 420px; }
    #about { margin-top: 32px; padding: 30px 0; }
  }
</style>
