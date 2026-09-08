Add-Type -AssemblyName System.Drawing

$path = "c:\Users\carll\Documents\Development Folder\whitepeak\images\nivalux-logo.png"
$sourcePath = "C:\Users\carll\.cursor\projects\C-Users-carll-AppData-Local-Temp-31d524dd-a643-459b-b5b8-42843381c4fa\assets\c__Users_carll_AppData_Roaming_Cursor_User_workspaceStorage_empty-window_images_Nivalux-7e335f29-a625-4789-8471-0254f7bccf41.png"

if (Test-Path $sourcePath) {
  Copy-Item -LiteralPath $sourcePath -Destination $path -Force
}

$bitmap = [System.Drawing.Bitmap]::FromFile($path)
$output = New-Object System.Drawing.Bitmap $bitmap.Width, $bitmap.Height, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)

for ($y = 0; $y -lt $bitmap.Height; $y++) {
  for ($x = 0; $x -lt $bitmap.Width; $x++) {
    $pixel = $bitmap.GetPixel($x, $y)
    if ($pixel.R -lt 40 -and $pixel.G -lt 40 -and $pixel.B -lt 45) {
      $output.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 0, 0, 0))
    } else {
      $output.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, $pixel.R, $pixel.G, $pixel.B))
    }
  }
}

$bitmap.Dispose()
$output.Save($path, [System.Drawing.Imaging.ImageFormat]::Png)
$output.Dispose()

$check = [System.Drawing.Bitmap]::FromFile($path)
$corner = $check.GetPixel(0, 0)
$check.Dispose()
"done alpha=$($corner.A) rgb=$($corner.R),$($corner.G),$($corner.B)" | Out-File -FilePath "c:\Users\carll\Documents\Development Folder\whitepeak\scripts\bg-result.txt" -Encoding utf8
