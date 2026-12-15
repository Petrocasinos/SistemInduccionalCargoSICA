# Escribe DATABASE_URL en el .env local pidiendo la clave sin mostrarla.
# Uso (desde la raíz del proyecto):  powershell -ExecutionPolicy Bypass -File docs\dev\configurar-database-url.ps1
param(
    [string]$User = "sica",
    [string]$DbHost = "localhost",
    [int]$Port = 5432,
    [string]$Database = "SICA-DEV"
)

$envPath = Join-Path (Split-Path -Parent (Split-Path -Parent $PSScriptRoot)) ".env"
if (-not (Test-Path $envPath)) {
    Write-Error "No existe $envPath. Copie primero .env.example como .env."
    exit 1
}

$secure = Read-Host "Clave del usuario $User en PostgreSQL" -AsSecureString
$bstr = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secure)
try {
    $plain = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($bstr)
} finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($bstr)
}
$encoded = [Uri]::EscapeDataString($plain)
$newLine = "DATABASE_URL=postgres://${User}:${encoded}@${DbHost}:${Port}/${Database}"

$lines = [IO.File]::ReadAllLines($envPath)
$found = $false
$out = foreach ($line in $lines) {
    if ($line -match '^DATABASE_URL=') { $found = $true; $newLine } else { $line }
}
if (-not $found) { $out = @($out) + $newLine }

# UTF-8 sin BOM y saltos LF, como el resto del archivo
[IO.File]::WriteAllText($envPath, (($out -join "`n") + "`n"), (New-Object Text.UTF8Encoding $false))
Write-Host "DATABASE_URL actualizado en $envPath"
