param(
    [int]$Port = 8000
)

$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$listener = [System.Net.Sockets.TcpListener]::new([System.Net.IPAddress]::Any, $Port)
$listener.Start()
Write-Output "Simple server started on http://localhost:$Port/ (root: $root)"
while ($true) {
    try {
        $client = $listener.AcceptTcpClient()
        $stream = $client.GetStream()
        $reader = New-Object System.IO.StreamReader($stream)
        $reqLine = $reader.ReadLine()
        if (-not $reqLine) { $client.Close(); continue }
        if ($reqLine -match 'GET\s+([^\s]+)') {
            $path = [System.Uri]::UnescapeDataString($matches[1])
            if ($path -eq '/' -or $path -eq '') { $path = '/generator v2.0.html' }
            $localPath = Join-Path $root ($path.TrimStart('/'))
            if (-not (Test-Path $localPath)) {
                $resp = "HTTP/1.1 404 Not Found`r`nContent-Length:0`r`nConnection: close`r`n`r`n"
                $b = [System.Text.Encoding]::UTF8.GetBytes($resp)
                $stream.Write($b,0,$b.Length)
                $client.Close()
                continue
            }
            $content = [System.IO.File]::ReadAllBytes($localPath)
            switch -Wildcard ([IO.Path]::GetExtension($localPath).ToLower()) {
                '.html' { $mime = 'text/html; charset=utf-8' }
                '.htm'  { $mime = 'text/html; charset=utf-8' }
                '.js'   { $mime = 'application/javascript' }
                '.css'  { $mime = 'text/css' }
                '.png'  { $mime = 'image/png' }
                '.jpg'  { $mime = 'image/jpeg' }
                '.jpeg' { $mime = 'image/jpeg' }
                '.svg'  { $mime = 'image/svg+xml' }
                '.json' { $mime = 'application/json' }
                default { $mime = 'application/octet-stream' }
            }
            $header = "HTTP/1.1 200 OK`r`nContent-Type: $mime`r`nContent-Length: $($content.Length)`r`nConnection: close`r`n`r`n"
            $headerBytes = [System.Text.Encoding]::UTF8.GetBytes($header)
            $stream.Write($headerBytes,0,$headerBytes.Length)
            $stream.Write($content,0,$content.Length)
            $client.Close()
        } else {
            $client.Close()
        }
    } catch {
        Start-Sleep -Milliseconds 100
    }
}
