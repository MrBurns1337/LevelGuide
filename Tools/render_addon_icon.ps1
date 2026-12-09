Add-Type -AssemblyName System.Drawing

# Zeichnet das quadratische Icon für die Addon-Liste (## IconTexture) in 256 px
# und speichert es als 64x64-TGA plus PNG-Vorschau. Motiv wie das Minimap-Icon.
$targets = @(
    'D:\PROJEKTE\LevelGuide-Paket\Interface\AddOns\LevelGuide\Media',
    'D:\WOW\World of Warcraft\_forever_\Interface\AddOns\LevelGuide\Media'
)
$k = 4.0  # Raster 64 Einheiten -> 256 px

function Get-Col([string]$h) { [System.Drawing.ColorTranslator]::FromHtml($h) }
function Get-ColA([int]$a, [string]$h) { [System.Drawing.Color]::FromArgb($a, (Get-Col $h)) }
function Get-Pt([double]$x, [double]$y) { New-Object System.Drawing.PointF ([single]($x * $k)), ([single]($y * $k)) }
function New-Ell([double]$x, [double]$y, [double]$w, [double]$h) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $p.AddEllipse([single]($x * $k), [single]($y * $k), [single]($w * $k), [single]($h * $k))
    return $p
}
function New-RoundRect([double]$x, [double]$y, [double]$w, [double]$h, [double]$r) {
    $p = New-Object System.Drawing.Drawing2D.GraphicsPath
    $d = 2 * $r * $k; $X = $x * $k; $Y = $y * $k; $W = $w * $k; $H = $h * $k
    $p.AddArc([single]$X, [single]$Y, [single]$d, [single]$d, 180, 90)
    $p.AddArc([single]($X + $W - $d), [single]$Y, [single]$d, [single]$d, 270, 90)
    $p.AddArc([single]($X + $W - $d), [single]($Y + $H - $d), [single]$d, [single]$d, 0, 90)
    $p.AddArc([single]$X, [single]($Y + $H - $d), [single]$d, [single]$d, 90, 90)
    $p.CloseFigure()
    return $p
}
function Draw-Glow($g, $cx, $cy, $r, [string]$hex, [int]$a) {
    $ep = New-Ell ($cx - $r) ($cy - $r) (2 * $r) (2 * $r)
    $pg = New-Object System.Drawing.Drawing2D.PathGradientBrush $ep
    $pg.CenterColor = Get-ColA $a $hex
    $pg.SurroundColors = [System.Drawing.Color[]]@((Get-ColA 0 $hex))
    $g.FillPath($pg, $ep)
}
function Draw-Star($g, $cx, $cy, $s, $brush) {
    $i = $s * 0.22
    $pts = @(@($cx, ($cy - $s)), @(($cx + $i), ($cy - $i)), @(($cx + $s), $cy), @(($cx + $i), ($cy + $i)),
             @($cx, ($cy + $s)), @(($cx - $i), ($cy + $i)), @(($cx - $s), $cy), @(($cx - $i), ($cy - $i)))
    $list = New-Object System.Collections.Generic.List[System.Drawing.PointF]
    foreach ($q in $pts) { $list.Add((Get-Pt $q[0] $q[1])) }
    $g.FillPolygon($brush, $list.ToArray())
}

$big = New-Object System.Drawing.Bitmap 256, 256
$g = [System.Drawing.Graphics]::FromImage($big)
$g.SmoothingMode = 'AntiAlias'; $g.PixelOffsetMode = 'HighQuality'; $g.CompositingQuality = 'HighQuality'
$g.Clear([System.Drawing.Color]::Transparent)

# Hintergrund: dunkles Nachtblau mit Licht von oben
$box = New-RoundRect 1 1 62 62 7
$bg = New-Object System.Drawing.Drawing2D.LinearGradientBrush (Get-Pt 0 1), (Get-Pt 0 63), (Get-Col '#1b3566'), (Get-Col '#050c1f')
$g.FillPath($bg, $box)
$g.SetClip($box)
Draw-Glow $g 32 30 34 '#3f86e0' 120

# Kugel mit Verlauf
$orb = New-Ell 10 9 44 44
$pg = New-Object System.Drawing.Drawing2D.PathGradientBrush $orb
$pg.CenterPoint = Get-Pt 27 24
$pg.CenterColor = Get-Col '#cfe6ff'
$pg.SurroundColors = [System.Drawing.Color[]]@((Get-Col '#0a1e4a'))
$g.FillPath($pg, $orb)

# Wirbel in der Kugel
$g.SetClip($orb)
$swirl = New-Object System.Drawing.Pen (Get-ColA 150 '#8fc4ff'), ([single](1.9 * $k))
$swirl.StartCap = 'Round'; $swirl.EndCap = 'Round'
$g.DrawArc($swirl, [single](16 * $k), [single](15 * $k), [single](32 * $k), [single](32 * $k), 200, 120)
$g.DrawArc($swirl, [single](19 * $k), [single](18 * $k), [single](26 * $k), [single](26 * $k), 20, 120)
$g.SetClip($box)

# Kugelrand
$ring = New-Object System.Drawing.Pen (Get-ColA 200 '#d9b25a'), ([single](1.3 * $k))
$g.DrawPath($ring, $orb)

# Leuchtender Kern mit goldenem Stern
Draw-Glow $g 32 31 17 '#5aa8ff' 210
Draw-Glow $g 32 31 9 '#ffffff' 180
$goldBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush (Get-Pt 0 17), (Get-Pt 0 45), (Get-Col '#fff6cf'), (Get-Col '#c9952e')
Draw-Star $g 32 31 13 $goldBrush
Draw-Star $g 32 31 5 (New-Object System.Drawing.SolidBrush (Get-Col '#ffffff'))

# Glanzlicht und Funken
$hl = New-Ell 18 13 15 8
$g.FillPath((New-Object System.Drawing.SolidBrush (Get-ColA 60 '#ffffff')), $hl)
Draw-Star $g 50 13 3.0 (New-Object System.Drawing.SolidBrush (Get-ColA 230 '#ffffff'))
Draw-Star $g 13 50 2.3 (New-Object System.Drawing.SolidBrush (Get-ColA 200 '#ffffff'))
Draw-Star $g 54 47 1.6 (New-Object System.Drawing.SolidBrush (Get-ColA 170 '#cfe6ff'))
$g.ResetClip()

# Goldener Rahmen mit dunkler Innenkante
$inner = New-RoundRect 4.2 4.2 55.6 55.6 5
$g.DrawPath((New-Object System.Drawing.Pen (Get-ColA 160 '#000000'), ([single](1.0 * $k))), $inner)
$rim = New-Object System.Drawing.Pen (New-Object System.Drawing.Drawing2D.LinearGradientBrush (Get-Pt 0 1), (Get-Pt 0 63), (Get-Col '#fff1c2'), (Get-Col '#7a4f12')), ([single](3.0 * $k))
$frame = New-RoundRect 2.5 2.5 59 59 6.5
$g.DrawPath($rim, $frame)
$g.Dispose()

# Auf 64x64 verkleinern
$small = New-Object System.Drawing.Bitmap 64, 64
$s = [System.Drawing.Graphics]::FromImage($small)
$s.InterpolationMode = 'HighQualityBicubic'; $s.PixelOffsetMode = 'HighQuality'; $s.CompositingQuality = 'HighQuality'
$s.Clear([System.Drawing.Color]::Transparent)
$s.DrawImage($big, 0, 0, 64, 64)
$s.Dispose()

# TGA schreiben: unkomprimiert, 32 Bit BGRA, Ursprung oben links
function Save-Tga($bmp, [string]$path) {
    $w = $bmp.Width; $h = $bmp.Height
    $bytes = New-Object byte[] (18 + $w * $h * 4)
    $bytes[2] = 2
    $bytes[12] = $w -band 0xFF; $bytes[13] = ($w -shr 8) -band 0xFF
    $bytes[14] = $h -band 0xFF; $bytes[15] = ($h -shr 8) -band 0xFF
    $bytes[16] = 32
    $bytes[17] = 0x28
    $i = 18
    for ($y = 0; $y -lt $h; $y++) {
        for ($x = 0; $x -lt $w; $x++) {
            $c = $bmp.GetPixel($x, $y)
            $bytes[$i] = $c.B; $bytes[$i + 1] = $c.G; $bytes[$i + 2] = $c.R; $bytes[$i + 3] = $c.A
            $i += 4
        }
    }
    [System.IO.File]::WriteAllBytes($path, $bytes)
}

foreach ($t in $targets) {
    if (Test-Path (Split-Path $t -Parent)) {
        New-Item -ItemType Directory -Force -Path $t | Out-Null
        Save-Tga $small (Join-Path $t 'icon.tga')
    }
}
$big.Save('D:\PROJEKTE\LevelGuide-Paket\Tools\icon_vorschau.png', [System.Drawing.Imaging.ImageFormat]::Png)
# Vorschau in Listen-Größe (16 px), wie sie im Addon-Menü erscheint
$tiny = New-Object System.Drawing.Bitmap 64, 16
$t2 = [System.Drawing.Graphics]::FromImage($tiny)
$t2.InterpolationMode = 'HighQualityBicubic'; $t2.Clear((Get-Col '#202020'))
$t2.DrawImage($small, 0, 0, 16, 16); $t2.DrawImage($small, 20, -4, 24, 24); $t2.Dispose()
$tiny.Save('D:\PROJEKTE\LevelGuide-Paket\Tools\icon_vorschau_klein.png', [System.Drawing.Imaging.ImageFormat]::Png)
$tiny.Dispose(); $small.Dispose(); $big.Dispose()
Write-Output 'fertig'
