param(
  [Parameter(Mandatory = $true)][ValidateSet("dev", "staging", "prod")][string]$TargetEnv,
  [Parameter(Mandatory = $true)][string]$ImageTag
)
$valuesPath = "clusters\$TargetEnv\values.yaml"
if (-not (Test-Path $valuesPath)) { throw "Missing $valuesPath" }
$content = Get-Content -Raw -Path $valuesPath
$updated = [regex]::Replace($content, 'tag:\s*"[^"]*"', "tag: `"$ImageTag`"")
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText((Resolve-Path $valuesPath), $updated, $utf8NoBom)
Write-Host "Promoted $TargetEnv to image tag $ImageTag in $valuesPath"
