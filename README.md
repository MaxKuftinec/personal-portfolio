# Amirul Sapar — Software Engineering Portfolio

A personal portfolio showcasing software engineering experience, projects and technical background. The homepage includes a downloadable résumé

## Architecture

- `src/routes/+page.svelte` contains the portfolio page and its styles
- `src/routes/+layout.js` enables prerendering and disables client-side hydration. SvelteKit's static adapter produces HTML and assets in `build/`
- `static/` contains the artwork and portrait in `images/`, the public résumé PDF, the self-hosted Manrope font and its SIL Open Font License. To update the PDF, edit `resume.html` and print to A4 without headers or footers
- `firebase.json` sets `build/` as the Firebase Hosting public directory

## Prerequisites

Use Node.js 22.12 or later and npm. Node.js 24 is the recommended development version

## Local development

```sh
npm ci
npm run dev
```

Open the local URL printed by Vite

## Production build

```sh
npm run build
npm run preview
```

Vite previews the production build locally. Check the homepage, navigation, font and résumé download before publishing. Commit `package-lock.json` when dependencies change. The generated `build/` directory is ignored by Git

## Firebase Hosting workflow

For the first release, select a Firebase project with Hosting enabled and install the [Firebase CLI](https://firebase.google.com/docs/cli). From the repository root, use the intended project ID explicitly

```sh
firebase login
npm ci
npm run build
firebase deploy --only hosting --project YOUR_PROJECT_ID
```

For later releases, rebuild and deploy to the same project ID. See the [Firebase Hosting quickstart](https://firebase.google.com/docs/hosting/quickstart) for project setup and Hosting configuration
