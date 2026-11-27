Add-Type -AssemblyName System.Drawing

$b12 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png')
$b7 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_7.png')

# Find 5 segments on y = 600 where pixel is NOT white (R < 250)
$segments = @()
$inSeg = $false
$start = 0

for ($x = 50; $x -le 1880; $x++) {
    $p = $b12.GetPixel($x, 600)
    $isCard = ($p.R -lt 240 -or $p.G -lt 240 -or $p.B -lt 240)
    if ($isCard -and -not $inSeg) {
        $inSeg = $true
        $start = $x
    } elseif (-not $isCard -and $inSeg) {
        if (($x - $start) -gt 100) {
            $segments += @{ start = $start; end = $x; width = ($x - $start) }
        }
        $inSeg = $false
    }
}

# Find Y bounds of the first card
$minY = 9999; $maxY = 0
for ($y = 480; $y -le 900; $y++) {
    $p = $b12.GetPixel($segments[0].start + 10, $y)
    $isCard = ($p.R -lt 240 -or $p.G -lt 240 -or $p.B -lt 240)
    if ($isCard) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
    }
}
$cardHeight = $maxY - $minY

Write-Host "Card Y: $minY to $maxY, Height = $cardHeight"
Write-Host "Found $($segments.Count) cards:"

$flipDir = "C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\flipcards"
if (-not (Test-Path $flipDir)) { New-Item -ItemType Directory -Path $flipDir | Out-Null }

$names = @("luka_bakar", "luka_sayat", "terpeleset", "tersengat_listrik", "kebakaran")

for ($i = 0; $i -lt $segments.Count; $i++) {
    $s = $segments[$i]
    $pctX = [Math]::Round(($s.start / 1920) * 100, 2)
    $pctW = [Math]::Round(($s.width / 1920) * 100, 2)
    $pctY = [Math]::Round(($minY / 1080) * 100, 2)
    $pctH = [Math]::Round(($cardHeight / 1080) * 100, 2)
    Write-Host "Card $i ($($names[$i])): left=$pctX%, top=$pctY%, width=$pctW%, height=$pctH% (px: x=$($s.start), y=$minY, w=$($s.width), h=$cardHeight)"
    
    # Crop Back (from slide 12)
    $rect = New-Object System.Drawing.Rectangle($s.start, $minY, $s.width, $cardHeight)
    $cropBack = $b12.Clone($rect, $b12.PixelFormat)
    $cropBack.Save("$flipDir/card_back_$($names[$i]).png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropBack.Dispose()
    
    # Crop Front (from slide 7)
    $cropFront = $b7.Clone($rect, $b7.PixelFormat)
    $cropFront.Save("$flipDir/card_front_$i.png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropFront.Dispose()
}

$b12.Dispose()
$b7.Dispose()
Write-Host "Done cropping flip cards!"
