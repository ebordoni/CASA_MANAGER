# Generate the square Operazioni compra-vendita icon for Home Assistant.
Add-Type -AssemblyName System.Drawing
$iconRoot = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$bitmap = [Drawing.Bitmap]::new(512, 512)
$graphics = [Drawing.Graphics]::FromImage($bitmap)
$background = [Drawing.SolidBrush]::new([Drawing.ColorTranslator]::FromHtml('#153e33'))
$house = [Drawing.Pen]::new([Drawing.ColorTranslator]::FromHtml('#fffaf0'), 7)
$key = [Drawing.Pen]::new([Drawing.ColorTranslator]::FromHtml('#ffc575'), 6)
$tile = [Drawing.Drawing2D.GraphicsPath]::new()
try {
    $graphics.SmoothingMode = [Drawing.Drawing2D.SmoothingMode]::AntiAlias
    $graphics.Clear([Drawing.Color]::Transparent)
    $graphics.ScaleTransform(4, 4)
    $tile.AddArc(4, 4, 44, 44, 180, 90)
    $tile.AddArc(80, 4, 44, 44, 270, 90)
    $tile.AddArc(80, 80, 44, 44, 0, 90)
    $tile.AddArc(4, 80, 44, 44, 90, 90)
    $tile.CloseFigure()
    $graphics.FillPath($background, $tile)
    foreach ($pen in @($house, $key)) {
        $pen.StartCap = $pen.EndCap = [Drawing.Drawing2D.LineCap]::Round
        $pen.LineJoin = [Drawing.Drawing2D.LineJoin]::Round
    }
    $graphics.DrawLines($house, [Drawing.PointF[]]@(
        [Drawing.PointF]::new(24, 58), [Drawing.PointF]::new(64, 27),
        [Drawing.PointF]::new(104, 58)
    ))
    $graphics.DrawLines($house, [Drawing.PointF[]]@(
        [Drawing.PointF]::new(34, 60), [Drawing.PointF]::new(34, 101),
        [Drawing.PointF]::new(94, 101), [Drawing.PointF]::new(94, 60)
    ))
    $graphics.DrawEllipse($key, 47, 64, 18, 18)
    $graphics.DrawLine($key, 65, 73, 83, 73)
    $graphics.DrawLine($key, 73, 73, 73, 80)
    $graphics.DrawLine($key, 83, 73, 83, 80)
    $output = [Drawing.Bitmap]::new(128, 128)
    $resize = [Drawing.Graphics]::FromImage($output)
    try {
        $resize.InterpolationMode = [Drawing.Drawing2D.InterpolationMode]::HighQualityBicubic
        $resize.DrawImage($bitmap, 0, 0, 128, 128)
        $output.Save((Join-Path $iconRoot 'icon.png'), [Drawing.Imaging.ImageFormat]::Png)
    } finally { $resize.Dispose(); $output.Dispose() }
} finally {
    $tile.Dispose()
    $house.Dispose()
    $key.Dispose()
    $background.Dispose()
    $graphics.Dispose()
    $bitmap.Dispose()
}
