$workPath = "c:\Users\tmaci\Desktop\wrok"
$htmlFile = "$workPath\generator v2.0.html"
$outputFile = "$workPath\generator v2.0.html.merged"

# Odczytaj gówny HTML
Write-Host "📖 Czytanie pliku HTML..."
$html = Get-Content $htmlFile -Raw

# Odczytaj CSS
Write-Host "🎨 Czytanie plików CSS..."

# Zamiast czyta wszystko tutaj, uyj prostej procedury
# Szukaj pierwszego </style>
$styleEndPattern = '    </style>'

# Przygotuj zawarto CSS
[System.IO.StreamReader] $cssReader = New-Object System.IO.StreamReader("c:\Users\tmaci\Desktop\wrok\styles\main.css")
$mainCss = $cssReader.ReadToEnd()
$cssReader.Close()

Write-Host "✓ main.css zaadowany"

# Zapisz do zmiennej
$newHtml = $html

# Teraz dokonayb zamiany - ale trzeba go zrobi ostronie poniewa jest duo </style>
# Szukam PIERWSZEGO </style> które jest PRZED </head>

$styleHeadPattern = '    </style>.*?</head>'
if ($newHtml -match $styleHeadPattern) {
    Write-Host "✓ Znaleziono wzytyk </style> przed </head>"
} else {
    Write-Host "❌ Nie znaleziono wzytku"
}

Write-Host "Rozmiar HTML:  znaków"
