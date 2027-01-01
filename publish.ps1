$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot
if (!(Test-Path "build/index.html")) { throw "Run npm ci and npm run build first" }
$project = "amirul-sapar-" + [guid]::NewGuid().ToString("N").Substring(0, 6)
Write-Host "This publishes the site and public resume on a NEW Firebase project ($project)"
if ((Read-Host "Type PUBLISH to continue") -cne "PUBLISH") { return }
function Invoke-PortfolioFirebase {
    & npx.cmd --yes firebase-tools @args
    if ($LASTEXITCODE -ne 0) { throw "Firebase stopped. Check the output above" }
}
Invoke-PortfolioFirebase login
Invoke-PortfolioFirebase projects:create $project --display-name "Amirul Portfolio"
Set-Content -Path "portfolio-project.txt" -Value $project
Invoke-PortfolioFirebase deploy --only hosting --project $project
Write-Host "https://$project.web.app"
