Add-Type -AssemblyName System.Drawing

$b = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png')

# Find yellow border of first card (x around 250)
$minY = 9999; $maxY = 0
for ($y = 480; $y -le 900; $y++) {
    $p = $b.GetPixel(250, $y)
    # yellow border: R > 200, G > 150, B < 100
    if ($p.R -gt 200 -and $p.G -gt 150 -and $p.B -lt 100) {
        if ($y -lt $minY) { $minY = $y }
        if ($y -gt $maxY) { $maxY = $y }
    }
}
$b.Dispose()
Write-Host "Exact Card Y with yellow border: $minY to $maxY, Height=$($maxY - $minY)"
