Add-Type -AssemblyName System.Drawing

$b12 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png')
$b7 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_7.png')

$minY = 508
$height = 393

# Find 5 segments on y = 700
$cardStarts = @(108, 456, 804, 1152, 1500)
$cardWidth = 312 # yellow border to yellow border

$flipDir = "C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\flipcards"
$names = @("luka_bakar", "luka_sayat", "terpeleset", "tersengat_listrik", "kebakaran")

# Let's find exact x boundaries for each of the 5 cards around the center
for ($i = 0; $i -lt 5; $i++) {
    $approxX = 100 + $i * 348
    $x1 = 9999; $x2 = 0
    for ($x = $approxX - 50; $x -le $approxX + 380; $x++) {
        $p = $b12.GetPixel($x, 700)
        if ($p.R -lt 240 -or $p.G -lt 240 -or $p.B -lt 240) {
            if ($x -lt $x1) { $x1 = $x }
            if ($x -gt $x2) { $x2 = $x }
        }
    }
    $w = $x2 - $x1
    $pctX = [Math]::Round(($x1 / 1920) * 100, 2)
    $pctW = [Math]::Round(($w / 1920) * 100, 2)
    $pctY = [Math]::Round(($minY / 1080) * 100, 2)
    $pctH = [Math]::Round(($height / 1080) * 100, 2)
    Write-Host "Card $i ($($names[$i])): left=$pctX%, top=$pctY%, width=$pctW%, height=$pctH% (px: x=$x1, w=$w, y=$minY, h=$height)"
    
    $rect = New-Object System.Drawing.Rectangle($x1, $minY, $w, $height)
    $cropBack = $b12.Clone($rect, $b12.PixelFormat)
    $cropBack.Save("$flipDir/card_back_$($names[$i]).png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropBack.Dispose()
    
    $cropFront = $b7.Clone($rect, $b7.PixelFormat)
    $cropFront.Save("$flipDir/card_front_$i.png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropFront.Dispose()
}

$b12.Dispose()
$b7.Dispose()
Write-Host "All cards cropped perfectly!"
