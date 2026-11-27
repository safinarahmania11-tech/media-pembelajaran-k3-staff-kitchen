[System.Reflection.Assembly]::LoadWithPartialName("System.Runtime.WindowsRuntime") | Out-Null
[Windows.Storage.StorageFile, Windows.Storage, ContentType = WindowsRuntime] | Out-Null
[Windows.Storage.StorageFolder, Windows.Storage, ContentType = WindowsRuntime] | Out-Null
[Windows.Storage.Streams.IRandomAccessStream, Windows.Storage.Streams, ContentType = WindowsRuntime] | Out-Null
[Windows.Data.Pdf.PdfDocument, Windows.Data.Pdf, ContentType = WindowsRuntime] | Out-Null

$pdfPath = "C:\Users\L E N O V O\.gemini\antigravity\brain\13514a90-ce6c-495e-895c-609f57700d1f\.user_uploaded\media_1795753614735_77d25596.pdf"
$outputDir = "C:\Users\L E N O V O\.gemini\antigravity\scratch\media-pembelajaran-k3-dapur\assets\images"

$asTaskGeneric = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { 
    $_.Name -eq 'AsTask' -and $_.IsGenericMethodDefinition -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncOperation`1' 
}
$asTaskAction = [System.WindowsRuntimeSystemExtensions].GetMethods() | Where-Object { 
    $_.Name -eq 'AsTask' -and -not $_.IsGenericMethod -and $_.GetParameters().Count -eq 1 -and $_.GetParameters()[0].ParameterType.Name -eq 'IAsyncAction' 
}

$fileTask = [Windows.Storage.StorageFile]::GetFileFromPathAsync($pdfPath)
$file = $asTaskGeneric.MakeGenericMethod([Windows.Storage.StorageFile]).Invoke($null, @($fileTask)).Result

$pdfTask = [Windows.Data.Pdf.PdfDocument]::LoadFromFileAsync($file)
$pdfDoc = $asTaskGeneric.MakeGenericMethod([Windows.Data.Pdf.PdfDocument]).Invoke($null, @($pdfTask)).Result

Write-Host "Total Pages: $($pdfDoc.PageCount)"

$storageFolderTask = [Windows.Storage.StorageFolder]::GetFolderFromPathAsync($outputDir)
$folder = $asTaskGeneric.MakeGenericMethod([Windows.Storage.StorageFolder]).Invoke($null, @($storageFolderTask)).Result

for ($i = 0; $i -lt $pdfDoc.PageCount; $i++) {
    $pageNum = $i + 1
    $page = $pdfDoc.GetPage($i)
    
    $createFileTask = $folder.CreateFileAsync("slide_$pageNum.png", [Windows.Storage.CreationCollisionOption]::ReplaceExisting)
    $outPng = $asTaskGeneric.MakeGenericMethod([Windows.Storage.StorageFile]).Invoke($null, @($createFileTask)).Result
    
    $streamTask = $outPng.OpenAsync([Windows.Storage.FileAccessMode]::ReadWrite)
    $stream = $asTaskGeneric.MakeGenericMethod([Windows.Storage.Streams.IRandomAccessStream]).Invoke($null, @($streamTask)).Result
    
    $renderOptions = New-Object Windows.Data.Pdf.PdfPageRenderOptions
    $renderOptions.DestinationWidth = 1920
    $renderTask = $page.RenderToStreamAsync($stream, $renderOptions)
    
    $asTaskAction.Invoke($null, @($renderTask)).Wait()
    
    $stream.Dispose()
    if ($pageNum % 10 -eq 0 -or $pageNum -eq $pdfDoc.PageCount) {
        Write-Host "Progress: Rendered slide $pageNum of $($pdfDoc.PageCount)"
    }
}
Write-Host "All $($pdfDoc.PageCount) slides rendered successfully!"
