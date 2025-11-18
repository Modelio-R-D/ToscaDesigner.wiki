# Push wiki pages to the GitHub wiki repository
# Usage: run this script from repo root in an elevated or normal shell with Git configured.

# Replace with your GitHub repo information if different
$owner = 'Modelio-R-D'
$repo = 'ToscaDesigner'
$wikiUrl = "https://github.com/$owner/$repo.wiki.git"

# Clone the wiki repo to a temp folder
$temp = Join-Path $env:TEMP "${repo}-wiki"
if (Test-Path $temp) { Remove-Item -Recurse -Force $temp }
git clone $wikiUrl $temp

# Copy markdown files from local wiki/ into cloned wiki
Copy-Item -Path .\wiki\*.md -Destination $temp -Force

# Commit and push
Push-Location $temp
git add .
$now = Get-Date -Format 'yyyy-MM-dd HH:mm'
git commit -m "Update wiki pages: Home, Installation, Usage, Contributing, Development ($now)" || Write-Output 'No changes to commit.'
git push origin main
Pop-Location

Write-Output "Wiki push complete. If authentication is required, the git client will prompt for credentials."