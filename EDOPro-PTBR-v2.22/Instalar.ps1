$ErrorActionPreference = 'Stop'
$plan = @()
$applied = @()
try {
    $root = Read-Host 'Pasta do EDOPro [C:\ProjectIgnis]'
    if ([string]::IsNullOrWhiteSpace($root)) { $root = 'C:\ProjectIgnis' }
    $locale = Join-Path $root 'config\languages\Português'
    if (Get-Process -Name 'EDOPro','ygopro','ygopro64','ygopro32' -ErrorAction SilentlyContinue) { throw 'Feche o EDOPro antes de instalar.' }
    if (-not (Test-Path -LiteralPath $locale -PathType Container)) { throw "Pasta não encontrada: $locale" }
    # Windows PowerShell 5.1 returns the JSON array as a single pipeline object.
    $manifestJson = Get-Content -LiteralPath (Join-Path $PSScriptRoot 'manifesto_instalacao.json') -Raw -Encoding UTF8
    $manifest = ConvertFrom-Json -InputObject $manifestJson
    $manifest = @($manifest | ForEach-Object { $_ })
    $allowed = @('cards.cdb','release-alin.cdb','release-dbjh.cdb','cards-unofficial.cdb','cards-skills-unofficial.cdb','cards-unofficial-new.cdb','goat-entries.cdb','cards-skills.cdb','prerelease-alin-en.cdb','prerelease-duad.cdb','prerelease-lpg1.cdb','prerelease-vjump-promos.cdb','release-betb.cdb','prerelease-betb-en.cdb')
    if ($manifest.Count -ne 14) { throw "Manifesto incorreto: esperados 14 registros, encontrados $($manifest.Count)." }
    if (@($manifest.file | Sort-Object -Unique).Count -ne 14) { throw 'Manifesto duplicado.' }
    $stamp = Get-Date -Format yyyyMMdd_HHmmss_fff
    # Validate every target before changing any file.
    foreach ($entry in $manifest) {
        if ($entry.file -notin $allowed) { throw 'Nome de arquivo inesperado no manifesto.' }
        $target = Join-Path $locale $entry.file
        $source = Join-Path $PSScriptRoot $entry.file
        $exists = Test-Path -LiteralPath $target -PathType Leaf
        if (-not $exists -and -not $entry.allow_new) { throw "Arquivo ausente: $target. Nada foi instalado." }
        if (-not (Test-Path -LiteralPath $source -PathType Leaf)) { throw "Arquivo do patch ausente: $source" }
        if ((Get-FileHash -LiteralPath $source -Algorithm SHA256).Hash -ne $entry.sha256) { throw "Arquivo do patch corrompido: $source" }
        $old = if ($exists) { (Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash } else { $null }
        if ($old -eq $entry.sha256) { Write-Host "Já atualizado: $($entry.file)"; continue }
        if ($exists -and $old -notin @($entry.accepted)) { throw "Base diferente da versão analisada: $target. Nada foi instalado. Envie o arquivo atual para adaptação." }
        $plan += [PSCustomObject]@{ target=$target; source=$source; old=$old; exists=$exists; hash=$entry.sha256; backup="$target.2002-2026-v2.22-Complementares.$stamp.bak"; tmp="$target.$([guid]::NewGuid().ToString('N')).tmp" }
    }
    if ($plan.Count -eq 0) { Write-Host 'Patch v2.22-Complementares já instalado.' -ForegroundColor Green; exit 0 }
    foreach ($item in $plan) {
        Copy-Item -LiteralPath $item.source -Destination $item.tmp
        if ((Get-FileHash -LiteralPath $item.tmp -Algorithm SHA256).Hash -ne $item.hash) { throw 'Falha ao preparar os arquivos.' }
    }
    foreach ($item in $plan) {
        if ($item.exists) {
            if ((Get-FileHash -LiteralPath $item.target -Algorithm SHA256).Hash -ne $item.old) { throw 'A base foi modificada durante a instalação.' }
            [System.IO.File]::Replace($item.tmp, $item.target, $item.backup)
        } else {
            if (Test-Path -LiteralPath $item.target) { throw 'Arquivo criado durante a instalação.' }
            [System.IO.File]::Move($item.tmp, $item.target)
        }
        $applied += $item
        if ((Get-FileHash -LiteralPath $item.target -Algorithm SHA256).Hash -ne $item.hash) { throw "Falha na verificação: $($item.target)" }
    }
    Write-Host 'Patch v2.22-Complementares instalado com sucesso.' -ForegroundColor Green
    foreach ($item in $applied) { Write-Host "Backup: $($item.backup)" }
    Write-Host 'Abra o EDOPro no idioma Português.'
} catch {
    Write-Host $_.Exception.Message -ForegroundColor Red
    if ($applied.Count -gt 0) {
        Write-Host 'Tentando restaurar os arquivos anteriores...'
        for ($i = $applied.Count - 1; $i -ge 0; $i--) {
            $item = $applied[$i]
            try {
                if (-not $item.exists) { Remove-Item -LiteralPath $item.target -Force; continue }
                Copy-Item -LiteralPath $item.backup -Destination $item.target -Force
                if ((Get-FileHash -LiteralPath $item.target -Algorithm SHA256).Hash -ne $item.old) { throw 'Hash da restauração divergente.' }
                Write-Host "Restaurado: $($item.target)"
            } catch { Write-Host "Restaure manualmente o backup: $($item.backup)" -ForegroundColor Red }
        }
    }
    exit 1
} finally {
    foreach ($item in $plan) { if (Test-Path -LiteralPath $item.tmp) { Remove-Item -LiteralPath $item.tmp -Force -ErrorAction SilentlyContinue } }
}
