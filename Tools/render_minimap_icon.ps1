Add-Type -AssemblyName System.Drawing

# Zeichnet das Minimap-Icon in 256 px und speichert es verkleinert als 64x64-TGA (WoW-Format) und als PNG-Vorschau.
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

# Kugel mit Verlauf
$orb = New-Ell 4 4 56 56
$pg = New-Object System.Drawing.Drawing2D.PathGradientBrush $orb
$pg.CenterPoint = Get-Pt 26 22
$pg.CenterColor = Get-Col '#cfe6ff'
$pg.SurroundColors = [System.Drawing.Color[]]@((Get-Col '#0a1e4a'))
$g.FillPath($pg, $orb)

# Wirbel im Forever-Blau
$g.SetClip($orb)
$swirl = New-Object System.Drawing.Pen (Get-ColA 150 '#8fc4ff'), ([single](2.2 * $k))
$swirl.StartCap = 'Round'; $swirl.EndCap = 'Round'
$g.DrawArc($swirl, [single](12 * $k), [single](12 * $k), [single](40 * $k), [single](40 * $k), 200, 120)
$g.DrawArc($swirl, [single](16 * $k), [single](16 * $k), [single](32 * $k), [single](32 * $k), 20, 120)
$swirl2 = New-Object System.Drawing.Pen (Get-ColA 90 '#7fd0ff'), ([single](1.4 * $k))
$g.DrawArc($swirl2, [single](9 * $k), [single](9 * $k), [single](46 * $k), [single](46 * $k), 60, 100)
$g.ResetClip()

# Leuchtender Kern mit goldenem Stern
Draw-Glow $g 32 32 20 '#5aa8ff' 200
Draw-Glow $g 32 32 11 '#ffffff' 170
$goldBrush = New-Object System.Drawing.Drawing2D.LinearGradientBrush (Get-Pt 0 16), (Get-Pt 0 48), (Get-Col '#fff6cf'), (Get-Col '#c9952e')
Draw-Star $g 32 32 15 $goldBrush
Draw-Star $g 32 32 6 (New-Object System.Drawing.SolidBrush (Get-Col '#ffffff'))

# Glanzlicht oben links und kleine Funken
$hl = New-Ell 14 9 18 10
$g.FillPath((New-Object System.Drawing.SolidBrush (Get-ColA 70 '#ffffff')), $hl)
Draw-Star $g 47 17 3.2 (New-Object System.Drawing.SolidBrush (Get-ColA 230 '#ffffff'))
Draw-Star $g 18 45 2.4 (New-Object System.Drawing.SolidBrush (Get-ColA 200 '#ffffff'))

# Goldener Rand
$rim = New-Object System.Drawing.Pen (New-Object System.Drawing.Drawing2D.LinearGradientBrush (Get-Pt 0 4), (Get-Pt 0 60), (Get-Col '#fff1c2'), (Get-Col '#7a4f12')), ([single](2.4 * $k))
$g.DrawPath($rim, $orb)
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
        Save-Tga $small (Join-Path $t 'minimap.tga')
    }
}
$big.Save('D:\PROJEKTE\LevelGuide-Paket\Tools\minimap_vorschau.png', [System.Drawing.Imaging.ImageFormat]::Png)
$small.Dispose(); $big.Dispose()
Write-Output 'fertig'
