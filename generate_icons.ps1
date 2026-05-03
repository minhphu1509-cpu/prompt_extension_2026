$sourcePath = "C:\Users\minhp\.gemini\antigravity\brain\6eff3da7-cd06-4c17-8359-e5f7dcd2941e\dmp_ai_prompt_logo_modern_1777357393545.png"
# Use relative path for output
$outputDir = ".\public\icons"
$sizes = @(16, 32, 48, 128)

if (-not (Test-Path $sourcePath)) {
    Write-Error "Source image not found at $sourcePath"
    exit
}

if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Force -Path $outputDir
}

Add-Type -AssemblyName System.Drawing

try {
    $img = [System.Drawing.Image]::FromFile($sourcePath)
    
    foreach ($size in $sizes) {
        $newImg = New-Object System.Drawing.Bitmap($size, $size)
        $g = [System.Drawing.Graphics]::FromImage($newImg)
        $g.InterpolationMode = [System.Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $g.DrawImage($img, 0, 0, $size, $size)
        
        $outputPath = Join-Path $outputDir "icon$size.png"
        $newImg.Save($outputPath, [System.Drawing.Imaging.ImageFormat]::Png)
        
        $g.Dispose()
        $newImg.Dispose()
        
        Write-Host "Created: $outputPath"
    }
    
    $img.Dispose()
    Write-Host "`nSuccessfully created all icons with the new DMP logo!"
}
catch {
    Write-Error "An error occurred: $_"
}
