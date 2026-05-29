# ── AXIA Dev Servers ──────────────────────────────────────────
# Starts both the static frontend (port 3000) and API backend (port 4000)

$node = "C:\Program Files\nodejs\node.exe"

Write-Host "`n  Starting AXIA..." -ForegroundColor Cyan

# Start backend API
Start-Process -NoNewWindow -FilePath $node `
  -ArgumentList "server.js" `
  -WorkingDirectory "$PSScriptRoot\backend"

Write-Host "  Backend API  → http://localhost:4000" -ForegroundColor Green

# Start frontend static server (this one blocks, so runs last)
Write-Host "  Frontend     → http://localhost:3000" -ForegroundColor Green
Write-Host ""

& "$PSScriptRoot\serve.ps1"
