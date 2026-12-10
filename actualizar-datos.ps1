# Regenera datos.json y datos.js (version publicada) desde los datos que
# la app de Comisiones tiene guardados en el Panel (la PC madre).
#
# Uso: doble clic en "Publicar actualizacion.bat", o bien:
#   powershell -NoProfile -ExecutionPolicy Bypass -File actualizar-datos.ps1
$ErrorActionPreference = "Stop"

$destino = $PSScriptRoot
$panel = Join-Path (Split-Path $destino -Parent) "Panel-APP\datos\comisiones.json"

if (-not (Test-Path -LiteralPath $panel)) {
    Write-Host "No encuentro el archivo de datos del Panel:" $panel -ForegroundColor Red
    exit 1
}

$j = Get-Content -Raw -LiteralPath $panel -Encoding UTF8 | ConvertFrom-Json
if (-not $j.reporte) {
    Write-Host "El Panel no tiene un informe de ventas cargado." -ForegroundColor Red
    exit 1
}

$fechaDt = $null
if ($j.reporte.guardadoEl) {
    try { $fechaDt = ([datetime]::Parse($j.reporte.guardadoEl)).ToLocalTime() } catch { $fechaDt = $null }
}
if (-not $fechaDt) { $fechaDt = (Get-Item -LiteralPath $panel).LastWriteTime }

$fechaIso = $fechaDt.ToString("yyyy-MM-ddTHH:mm:ss")
$fechaTexto = $fechaDt.ToString("dd/MM/yyyy HH:mm")

$vendedores = @($j.reporte.vendedores)
$filas = 0
if ($j.reporte.detalle -and $j.reporte.detalle.filas) { $filas = $j.reporte.detalle.filas }

$fuente = [ordered]@{
    informe    = $j.reporte.nombre
    periodo    = $j.reporte.periodo
    vendedores = $vendedores.Count
    filas      = $filas
    formato    = $j.reporte.formato
}

$obj = [ordered]@{
    fecha      = $fechaIso
    fechaTexto = $fechaTexto
    fuente     = $fuente
    datos      = [ordered]@{
        reporte     = $j.reporte
        objetivos   = $j.objetivos
        historico   = $j.historico
        requisitos  = $j.requisitos
        canjeManual = $j.canjeManual
    }
}

$json = $obj | ConvertTo-Json -Depth 30 -Compress
$utf8 = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Join-Path $destino "datos.json"), $json, $utf8)
[System.IO.File]::WriteAllText((Join-Path $destino "datos.js"), ("window.DATOS_COMPARTIDOS = " + $json + ";" + "`n"), $utf8)

Write-Host ""
Write-Host "Datos generados:" -ForegroundColor Green
Write-Host "  Informe:    " $j.reporte.nombre
Write-Host "  Periodo:    " $j.reporte.periodo
Write-Host "  Vendedores: " $vendedores.Count
Write-Host "  Fecha:      " $fechaTexto
Write-Host ""
