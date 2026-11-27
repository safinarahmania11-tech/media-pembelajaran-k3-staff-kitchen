Add-Type -AssemblyName System.Drawing
$bmp = [System.Drawing.Bitmap]::FromFile("C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png")

# Slide 12 has 5 green rounded cards with images
# Let's find green pixels (G ~ 90-130, R < 40, B < 60)
$cardTops = @()
for ($y = 450; $y -le 900; $y += 30) {
    for ($x = 100; $x -le 1850; $x += 10) {
        $px = $bmp.GetPixel($x, $y)
        # dark green card color
        if ($px.G -gt 70 -and $px.G -lt 140 -and $px.R -lt 50 -and $px.B -lt 70) {
            $cardTops += $x
        }
    }
}

# Scan horizontal line y = 600 across x: 100 to 1850
$segments = @()
$inSeg = $false
$start = 0
for ($x = 80; $x -le 1850; $x++) {
    $px = $bmp.GetPixel($x, 600)
    $isGreen = ($px.G -gt 70 -and $px.G -lt 150 -and $px.R -lt 55 -and $px.B -lt 80)
    if ($isGreen -and -not $inSeg) {
        $inSeg = $true
        $start = $x
    } elseif (-not $isGreen -and $inSeg) {
        if (($x - $start) -gt 80) {
            $segments += @{ start = $start; end = $x; width = ($x - $start) }
        }
        $inSeg = $false
    }
}

Write-Host "Found $($segments.Count) cards at y=600:"
foreach ($s in $segments) {
    $pctX = [Math]::Round(($s.start / 1920) * 100, 2)
    $pctW = [Math]::Round(($s.width / 1920) * 100, 2)
    Write-Host "Card: x=$($s.start) ($pctX%) to x=$($s.end), width=$($s.width) ($pctW%)"
}

# Scan vertical line x = $segments[0].start + 50 to find card Y bounds
$minY = 9999; $maxY = 0
for ($y = 400; $y -le 950; $y++) {
    $px = $bmp.GetPixel($segments[0].start + 50, $y)
    $isGreen = ($px.G -gt 70 -and $px.G -lt 150 -and $px.R -lt 55 -and $px.B -lt 80)
    if ($isGreen) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
    }
}
$cardH = $maxY - $minY
$pctY = [Math]::Round(($minY / 1080) * 100, 2)
$pctH = [Math]::Round(($cardH / 1080) * 100, 2)
Write-Host "Card Y bounds: y=$minY ($pctY%) to y=$maxY, height=$cardH ($pctH%)"

$bmp.Dispose()
