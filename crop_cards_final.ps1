Add-Type -AssemblyName System.Drawing

$b12 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png')
$b7 = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_7.png')

$minY = 508
$height = 392
$cardWidth = 324
$cardStarts = @(108, 456, 804, 1152, 1500)
$flipDir = "C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\flipcards"
$names = @("luka_bakar", "luka_sayat", "terpeleset", "tersengat_listrik", "kebakaran")

for ($i = 0; $i -lt 5; $i++) {
    $x = $cardStarts[$i]
    $pctX = [Math]::Round(($x / 1920) * 100, 2)
    $pctW = [Math]::Round(($cardWidth / 1920) * 100, 2)
    $pctY = [Math]::Round(($minY / 1080) * 100, 2)
    $pctH = [Math]::Round(($height / 1080) * 100, 2)
    Write-Host "Card $i ($($names[$i])): left=$pctX%, top=$pctY%, width=$pctW%, height=$pctH%"
    
    $rect = New-Object System.Drawing.Rectangle($x, $minY, $cardWidth, $height)
    $cropBack = $b12.Clone($rect, $b12.PixelFormat)
    $cropBack.Save("$flipDir/card_back_$($names[$i]).png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropBack.Dispose()
    
    $cropFront = $b7.Clone($rect, $b7.PixelFormat)
    $cropFront.Save("$flipDir/card_front_$i.png", [System.Drawing.Imaging.ImageFormat]::Png)
    $cropFront.Dispose()
}

$b12.Dispose()
$b7.Dispose()
Write-Host "Crops finished!"
