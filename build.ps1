# Baut it-hilbert-hell-<version>.xpi und it-hilbert-dunkel-<version>.xpi
# (ZIP mit "/" als Pfadtrenner, wie Thunderbird es erwartet)
$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

foreach ($variant in @("hell", "dunkel")) {
    $src = Join-Path $PSScriptRoot ("src-" + $variant)
    $manifest = Get-Content (Join-Path $src "manifest.json") -Raw -Encoding UTF8 | ConvertFrom-Json
    $out = Join-Path $PSScriptRoot ("it-hilbert-" + $variant + "-" + $manifest.version + ".xpi")
    if (Test-Path $out) { Remove-Item $out -Force }

    $zip = [System.IO.Compression.ZipFile]::Open($out, [System.IO.Compression.ZipArchiveMode]::Create)
    try {
        Get-ChildItem $src -Recurse -File | ForEach-Object {
            $rel = $_.FullName.Substring($src.Length + 1).Replace("\", "/")
            [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, $rel) | Out-Null
        }
    } finally {
        $zip.Dispose()
    }
    Write-Output "Erstellt: $out"
}
