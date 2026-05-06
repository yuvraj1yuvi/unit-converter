Add-Type -AssemblyName System.Drawing
$img = [System.Drawing.Image]::FromFile('C:\Users\yuvra\.gemini\antigravity\brain\eb5182eb-fae6-41d3-ba8a-3232198d7d50\feature_graphic_1773516475445.png')
$bmp = New-Object System.Drawing.Bitmap 1024, 500
$graph = [System.Drawing.Graphics]::FromImage($bmp)
$rect = New-Object System.Drawing.Rectangle 0, 0, 1024, 500
$srcRect = New-Object System.Drawing.Rectangle 0, 262, 1024, 500
$graph.DrawImage($img, $rect, $srcRect, [System.Drawing.GraphicsUnit]::Pixel)
$bmp.Save('C:\Users\yuvra\.gemini\antigravity\brain\eb5182eb-fae6-41d3-ba8a-3232198d7d50\feature_graphic_final.png', [System.Drawing.Imaging.ImageFormat]::Png)
$graph.Dispose()
$bmp.Dispose()
$img.Dispose()
Write-Host "Image successfully cropped to 1024x500."
