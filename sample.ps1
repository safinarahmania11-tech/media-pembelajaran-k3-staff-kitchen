Add-Type -AssemblyName System.Drawing
$b = [System.Drawing.Bitmap]::FromFile('C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images\slide_12.png')
for ($y = 450; $y -le 850; $y += 50) {
    $p = $b.GetPixel(200, $y)
    Write-Host "y=$y : R=$($p.R) G=$($p.G) B=$($p.B)"
}
$b.Dispose()
