$ErrorActionPreference = "Stop"

$ImageName = "qwen3-tts-offline:0.6b-cu128"
$TarPath = "qwen3-tts-offline_0.6b_cu128.tar"

# Positional args:
#   $args[0] = ImageName (optional)
#   $args[1] = TarPath   (optional)
if ($args.Length -ge 1) { $ImageName = $args[0] }
if ($args.Length -ge 2) { $TarPath = $args[1] }

$repoRoot = Split-Path -Parent $PSScriptRoot

Write-Host "Building Docker image: $ImageName"
docker build -f "$PSScriptRoot\Dockerfile" -t $ImageName $repoRoot

Write-Host "Saving image to: $TarPath"
docker save $ImageName -o $TarPath

Write-Host "Done."

