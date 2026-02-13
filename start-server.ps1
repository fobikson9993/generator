# PowerShell HTTP Server - Generator GCODE CADA v3.0
# Ten skrypt uruchamia wbudowany serwer HTTP na porcie 8888

param(
    [int]$Port = 8888,
    [string]$RootPath = "c:\Users\tmaci\Desktop\wrok"
)

Write-Host "════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "🚀 HTTP Serwer - Generator GCODE CADA v3.0" -ForegroundColor Green
Write-Host "════════════════════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "📍 Katalog: $RootPath" -ForegroundColor Yellow
Write-Host "🔌 Port: $Port" -ForegroundColor Yellow
Write-Host "🌐 URL: http://localhost:$Port" -ForegroundColor Yellow
Write-Host ""
Write-Host "⏳ Uruchamianie serwera..." -ForegroundColor Cyan
Write-Host ""

# Tworzenie HTTP Listener
$listener = New-Object System.Net.HttpListener
$listener.Prefixes.Add("http://localhost:$Port/")

try {
    $listener.Start()
    Write-Host "✅ Serwer uruchomiony!" -ForegroundColor Green
    Write-Host ""
    Write-Host "📌 Dostęp:" -ForegroundColor Green
    Write-Host "   http://localhost:$Port/generator%20v2.0.html" -ForegroundColor Cyan
    Write-Host ""
    Write-Host "💡 Wskazówka: Skopiuj link powyżej do przeglądarki" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🛑 Aby zatrzymać serwer: Ctrl+C" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "════════════════════════════════════════════════════════" -ForegroundColor Cyan
    Write-Host ""
} catch {
    Write-Host "❌ Błąd uruchamiania serwera:" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}

# Obsługa żądań HTTP
while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response
        
        # Parsowanie ścieżki
        $requestUrl = $request.Url.LocalPath
        $requestUrl = $requestUrl -replace '^/', ''
        if ($requestUrl -eq '') { $requestUrl = 'generator v2.0.html' }
        
        $filePath = Join-Path $RootPath $requestUrl
        
        # Log żądania
        $timestamp = Get-Date -Format "HH:mm:ss"
        Write-Host "[$timestamp] GET $($request.Url.LocalPath)" -ForegroundColor Gray
        
        # Sprawdzenie czy plik istnieje
        if (Test-Path $filePath -PathType Leaf) {
            # Odczytaj zawartość
            $content = [System.IO.File]::ReadAllBytes($filePath)
            
            # Ustaw Content-Type
            $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
            $contentType = @{
                '.html' = 'text/html; charset=utf-8'
                '.css'  = 'text/css; charset=utf-8'
                '.js'   = 'application/javascript; charset=utf-8'
                '.json' = 'application/json; charset=utf-8'
                '.png'  = 'image/png'
                '.jpg'  = 'image/jpeg'
                '.gif'  = 'image/gif'
                '.svg'  = 'image/svg+xml'
                '.ico'  = 'image/x-icon'
                '.woff' = 'font/woff'
                '.woff2'= 'font/woff2'
                '.ttf'  = 'font/ttf'
                '.eot'  = 'application/vnd.ms-fontobject'
            }[$ext] ?? 'application/octet-stream'
            
            $response.ContentType = $contentType
            $response.ContentLength64 = $content.Length
            $response.StatusCode = 200
            $response.OutputStream.Write($content, 0, $content.Length)
            
            Write-Host "    ✅ 200 OK ($([System.Math]::Round($content.Length/1024))KB)" -ForegroundColor Green
        } else {
            # Plik nie znaleziony
            $notFoundMsg = "404 - Plik nie znaleziony: $requestUrl"
            $bytes = [System.Text.Encoding]::UTF8.GetBytes($notFoundMsg)
            
            $response.StatusCode = 404
            $response.ContentType = 'text/plain; charset=utf-8'
            $response.ContentLength64 = $bytes.Length
            $response.OutputStream.Write($bytes, 0, $bytes.Length)
            
            Write-Host "    ❌ 404 NOT FOUND" -ForegroundColor Red
        }
        
        $response.Close()
    } catch {
        Write-Host "⚠️  Błąd obsługi żądania: $($_.Exception.Message)" -ForegroundColor Yellow
    }
}

$listener.Stop()
Write-Host ""
Write-Host "🛑 Serwer zatrzymany." -ForegroundColor Yellow
