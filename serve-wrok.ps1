# Simple static file server for Windows PowerShell
# Serves files from the wrok folder on port 8000
param(
    [int]$Port = 8000,
    [string]$Root = "C:\Users\tmaci\Desktop\wrok"
)

Add-Type -AssemblyName System.Net.HttpListener
$listener = New-Object System.Net.HttpListener
$prefix = "http://+:$Port/"
$listener.Prefixes.Add($prefix)
try {
    $listener.Start()
    Write-Output "Static server started. Serving $Root on http://localhost:$Port/"
} catch {
    Write-Error "Failed to start listener: $_"
    exit 1
}

while ($listener.IsListening) {
    try {
        $context = $listener.GetContext()
        $request = $context.Request
        $response = $context.Response

        $relPath = $request.Url.AbsolutePath.TrimStart('/')
        if ([string]::IsNullOrEmpty($relPath)) { $relPath = 'generator v2.0.html' }
        $relPath = $relPath -replace '/', '\\'
        $filePath = Join-Path $Root $relPath

        if (Test-Path $filePath -PathType Leaf) {
            try {
                $bytes = [System.IO.File]::ReadAllBytes($filePath)
                $ext = [System.IO.Path]::GetExtension($filePath).ToLower()
                switch ($ext) {
                    '.html' { $ct = 'text/html; charset=utf-8' }
                    '.htm'  { $ct = 'text/html; charset=utf-8' }
                    '.js'   { $ct = 'application/javascript' }
                    '.css'  { $ct = 'text/css' }
                    '.png'  { $ct = 'image/png' }
                    '.jpg'  { $ct = 'image/jpeg' }
                    '.jpeg' { $ct = 'image/jpeg' }
                    '.svg'  { $ct = 'image/svg+xml' }
                    '.json' { $ct = 'application/json' }
                    '.pdf'  { $ct = 'application/pdf' }
                    default { $ct = 'application/octet-stream' }
                }
                $response.ContentType = $ct
                $response.ContentLength64 = $bytes.Length
                $response.OutputStream.Write($bytes, 0, $bytes.Length)
                $response.StatusCode = 200
            } catch {
                $msg = "500 Internal Server Error"
                $buf = [System.Text.Encoding]::UTF8.GetBytes($msg)
                $response.StatusCode = 500
                $response.OutputStream.Write($buf,0,$buf.Length)
            }
        } else {
            $msg = "404 Not Found"
            $buf = [System.Text.Encoding]::UTF8.GetBytes($msg)
            $response.StatusCode = 404
            $response.ContentType = 'text/plain'
            $response.OutputStream.Write($buf,0,$buf.Length)
        }
        $response.OutputStream.Close()
    } catch {
        Write-Warning "Listener loop error: $_"
    }
}

$listener.Stop()
$listener.Close()
