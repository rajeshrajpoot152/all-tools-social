Add-Type -AssemblyName System.Drawing
$canvas=[Drawing.Bitmap]::new(1512,256)
$g=[Drawing.Graphics]::FromImage($canvas)
$g.SmoothingMode='AntiAlias'
$g.TextRenderingHint='AntiAliasGridFit'
function Get-BrandColor($hex){ [Drawing.ColorTranslator]::FromHtml("#$hex") }
$g.FillRectangle([Drawing.Drawing2D.LinearGradientBrush]::new([Drawing.Point]::new(0,0),[Drawing.Point]::new(1512,180),(Get-BrandColor '12488B'),(Get-BrandColor '061732')),0,0,1512,256)
foreach($side in @(0,1)){
$g.ResetTransform()
if($side){$g.TranslateTransform(1512,256);$g.RotateTransform(180)}
for($i=0;$i -lt 36;$i++){
$k=$i*14
$pen=[Drawing.Pen]::new([Drawing.Color]::FromArgb([int](135-$i*3.8),(Get-BrandColor $(if($side){'82F5AE'}else{'50CAFF'}))),1.7)
$g.DrawBezier($pen,(-220+$k),-50,(158+$k),90,(-260+$k),134,(-40+$k),320)
$pen.Dispose()
}}
$g.ResetTransform()
function Write-CoverText($t,$size,$x,$y,$color,$style){
$f=[Drawing.Font]::new('Segoe UI',$size,[Drawing.FontStyle]$style,[Drawing.GraphicsUnit]::Pixel)
$g.DrawString($t,$f,[Drawing.SolidBrush]::new((Get-BrandColor $color)),$x,$y,[Drawing.StringFormat]::GenericTypographic)
$f.Dispose()
}
Write-CoverText 'Share the photo.' 54 398 48 FFFFFF Bold
Write-CoverText 'Skip the geotag.' 54 831 48 93F189 Bold
Write-CoverText 'Remove EXIF data on your device' 32 400 141 DFF1FF Regular
Write-CoverText 'deleteexif.com' 32 994 141 FFFFFF Bold
$g.FillEllipse([Drawing.SolidBrush]::new((Get-BrandColor '93F189')),935,160,9,9)
$canvas.Save((Join-Path $PWD 'DeleteEXIF-LinkedIn.png'),[Drawing.Imaging.ImageFormat]::Png)
$g.Dispose()
$canvas.Dispose()
