Add-Type -AssemblyName System.Drawing

$b = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_22.png')

# Find 6 green cards on y = 460
$segments = @()
$inSeg = $false
$start = 0

for ($x = 80; $x -le 1850; $x++) {
    $p = $b.GetPixel($x, 460)
    # inside green square card or white border: check if not pure white background
    # background in white container is (255,255,255)
    $isCard = ($p.R -lt 245 -or $p.G -lt 245 -or $p.B -lt 245)
    if ($isCard -and -not $inSeg) {
        $inSeg = $true
        $start = $x
    } elseif (-not $isCard -and $inSeg) {
        if (($x - $start) -gt 80) {
            $segments += @{ start = $start; end = $x; width = ($x - $start) }
        }
        $inSeg = $false
    }
}

# Find Y bounds
$minY = 9999; $maxY = 0
for ($y = 250; $y -le 700; $y++) {
    $p = $b.GetPixel($segments[0].start + 20, $y)
    $isCard = ($p.R -lt 245 -or $p.G -lt 245 -or $p.B -lt 245)
    if ($isCard) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
    }
}
$h = $maxY - $minY

Write-Host "Found $($segments.Count) hazard icons: Y: $minY to $maxY, Height=$h"
$names = @("gas_lpg", "stopkontak", "panci_panas", "pisau_talenan", "kompor_gas", "lantai_licin")
for ($i = 0; $i -lt $segments.Count; $i++) {
    $s = $segments[$i]
    $pctX = [Math]::Round(($s.start / 1920) * 100, 2)
    $pctW = [Math]::Round(($s.width / 1920) * 100, 2)
    $pctY = [Math]::Round(($minY / 1080) * 100, 2)
    $pctH = [Math]::Round(($h / 1080) * 100, 2)
    Write-Host "Hazard $i ($($names[$i])): left=$pctX%, top=$pctY%, width=$pctW%, height=$pctH%"
}

$b.Dispose()
