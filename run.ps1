# NeuroAssist AI v2 Launcher Script
# Starts both FastAPI Backend and React Vite Frontend

$ProjectRoot = $PSScriptRoot

# Use virtualenv python if available, otherwise system python
$pythonExe = "python"
if (Test-Path "$ProjectRoot\.venv\Scripts\python.exe") {
    $pythonExe = "$ProjectRoot\.venv\Scripts\python.exe"
}
$env:PYTHONPATH = "$ProjectRoot\.venv\Lib\site-packages;$ProjectRoot"

Write-Host "🧠 Starting NeuroAssist AI v2..." -ForegroundColor Cyan

# Start Backend
Start-Process -FilePath $pythonExe `
    -ArgumentList "-m uvicorn backend.main:app --host 127.0.0.1 --port 8000" `
    -WorkingDirectory $ProjectRoot

Write-Host "✅ Backend running at http://127.0.0.1:8000" -ForegroundColor Green

# Start Frontend Vite server
Start-Process -FilePath "npm.cmd" `
    -ArgumentList "run dev" `
    -WorkingDirectory "$ProjectRoot\frontend"

Write-Host "✅ Frontend running at http://localhost:5173" -ForegroundColor Green
Start-Process "http://localhost:5173"
