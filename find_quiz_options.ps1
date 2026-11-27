Add-Type -AssemblyName System.Drawing

$b = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_57.png')

# Find 3 yellow option boxes on y = 780
# Yellow color: R > 200, G > 160, B < 100
$segments = @()
$inSeg = $false
$start = 0

for ($x = 50; $x -le 1880; $x++) {
    $p = $b.GetPixel($x, 780)
    $isYellow = ($p.R -gt 210 -and $p.G -gt 150 -and $p.B -lt 100)
    if ($isYellow -and -not $inSeg) {
        $inSeg = $true
        $start = $x
    } elseif (-not $isYellow -and $inSeg) {
        if (($x - $start) -gt 150) {
            $segments += @{ start = $start; end = $x; width = ($x - $start) }
        }
        $inSeg = $false
    }
}

# Find Y bounds of option box
$minY = 9999; $maxY = 0
for ($y = 600; $y -le 950; $y++) {
    $p = $b.GetPixel(250, $y)
    $isYellow = ($p.R -gt 210 -and $p.G -gt 150 -and $p.B -lt 100)
    if ($isYellow) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
    }
}
$h = $maxY - $minY

Write-Host "Quiz Options Y: $minY to $maxY, Height = $h"
Write-Host "Found $($segments.Count) options:"
for ($i = 0; $i -lt $segments.Count; $i++) {
    $s = $segments[$i]
    $pctX = [Math]::Round(($s.start / 1920) * 100, 2)
    $pctW = [Math]::Round(($s.width / 1920) * 100, 2)
    $pctY = [Math]::Round(($minY / 1080) * 100, 2)
    $pctH = [Math]::Round(($h / 1080) * 100, 2)
    Write-Host "Option ${i} : left=$pctX%, top=$pctY%, width=$pctW%, height=$pctH%"
}

$b.Dispose()
