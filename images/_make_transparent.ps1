Add-Type -AssemblyName System.Drawing
$dest = "c:\Users\carll\Documents\Development Folder\whitepeak\images\nivalux-logo.png"
$bitmap = [System.Drawing.Bitmap]::FromFile($dest)
$output = New-Object System.Drawing.Bitmap $bitmap.Width, $bitmap.Height, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)
$cleared = 0
for ($y = 0; $y -lt $bitmap.Height; $y++) {
  for ($x = 0; $x -lt $bitmap.Width; $x++) {
    $pixel = $bitmap.GetPixel($x, $y)
    if ($pixel.R -gt 235 -and $pixel.G -gt 235 -and $pixel.B -gt 235) {
      $output.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0))
      $cleared++
    } else {
      $output.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, $pixel.R, $pixel.G, $pixel.B))
    }
  }
}
$bitmap.Dispose()
$ms = New-Object System.IO.MemoryStream
$output.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
$output.Dispose()
[System.IO.File]::WriteAllBytes($dest, $ms.ToArray())
$ms.Dispose()
$v = [System.Drawing.Bitmap]::FromFile($dest)
$c00 = $v.GetPixel(0,0)
$cx = [int]($v.Width/2); $cy = [int]($v.Height/2)
$cc = $v.GetPixel($cx,$cy)
"CLEARED=$cleared" | Set-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
"DIMENSIONS=$($v.Width)x$($v.Height)" | Add-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
"CORNER_00 A=$($c00.A) R=$($c00.R) G=$($c00.G) B=$($c00.B)" | Add-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
"CENTER A=$($cc.A) R=$($cc.R) G=$($cc.G) B=$($cc.B)" | Add-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
$v.Dispose()
"FILE_SIZE=$((Get-Item $dest).Length)" | Add-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
"EXISTS=$(Test-Path $dest)" | Add-Content "c:\Users\carll\Documents\Development Folder\whitepeak\images\_verify.txt"
