# Amirul Sapar

The build folder contains the static site. Only that folder is published. Open the standalone HTML preview separately or serve build with a local HTTP server

## First release on Windows

Review the site and public résumé first. With Node.js 22.12+ and npm installed, open PowerShell in the extracted folder and run

```powershell
.\publish.ps1
```

The script uses the Firebase CLI to sign in, create a separate project with a random suffix and deploy Hosting only. Choose your personal account. No billing setup is requested. Keep portfolio-project.txt for later releases. If creation succeeds but deployment fails, retry the deploy command below using the saved project ID

## Edits

Edit src/routes/+page.svelte. For résumé changes edit resume.html and print it to static/Amirul-Sapar.pdf on A4 without headers or footers. Then run

```powershell
npm ci
npm run build
npm run preview
```

After review, stop the preview with Ctrl+C and publish to the saved project

```powershell
npx firebase-tools deploy --only hosting --project (Get-Content portfolio-project.txt)
```

Manrope is bundled under the SIL Open Font License in static/Manrope-LICENSE.txt
