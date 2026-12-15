# Publica la web en Cloudflare Pages (cuenta JEDX) -> https://disfraces-kayke.pages.dev
$ErrorActionPreference = "Stop"
$env:XDG_CONFIG_HOME = "C:\Users\izaya\.wrangler-jedx"
$env:CLOUDFLARE_ACCOUNT_ID = "a9207eee532ca4a0682f7ad470ea5995"
$dist = Join-Path $env:TEMP "disfraces-kayke-dist"
if (Test-Path $dist) { Remove-Item -Recurse -Force $dist }
New-Item -ItemType Directory -Force "$dist\assets" | Out-Null
Copy-Item "$PSScriptRoot\index.html" $dist
foreach ($d in "fondos","pinterest","png") { Copy-Item -Recurse "$PSScriptRoot\assets\$d" "$dist\assets\" }
npx wrangler pages deploy $dist --project-name disfraces-kayke --branch main --commit-dirty=true
