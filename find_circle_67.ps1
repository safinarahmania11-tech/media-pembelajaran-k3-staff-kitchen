Add-Type -AssemblyName System.Drawing

$b = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_67.png')

# The circle is roughly centered at x ~ 960, y ~ 450
# Let's find green ring bounds (green R ~ 90-130, G ~ 200-240, B ~ 70-110)
$minX = 9999; $maxX = 0; $minY = 9999; $maxY = 0
for ($y = 100; $y -le 700; $y++) {
    for ($x = 600; $x -le 1300; $x++) {
        $p = $b.GetPixel($x, $y)
        # green ring color: G > 180, R < 150, B < 120
        if ($p.G -gt 180 -and $p.R -lt 150 -and $p.B -lt 120) {
            if ($x -lt $minX) { $minX = $x }
            if ($x -gt $maxX) { $maxX = $x }
            if ($y -lt $minY) { $minY = $y }
            if ($y -gt $maxY) { $maxY = $y }
        }
    }
}

$w = $maxX - $minX
$h = $maxY - $minY
$pctX = [Math]::Round(($minX / 1920) * 100, 2)
$pctY = [Math]::Round(($minY / 1080) * 100, 2)
$pctW = [Math]::Round(($w / 1920) * 100, 2)
$pctH = [Math]::Round(($h / 1080) * 100, 2)
$centerX = [Math]::Round((($minX + $maxX) / 2 / 1920) * 100, 2)
$centerY = [Math]::Round((($minY + $maxY) / 2 / 1080) * 100, 2)

Write-Host "Circle bounds: x=$minX ($pctX%) to $maxX, y=$minY ($pctY%) to $maxY"
Write-Host "Width=$w ($pctW%), Height=$h ($pctH%)"
Write-Host "Center: X=$centerX%, Y=$centerY%"

$b.Dispose()
