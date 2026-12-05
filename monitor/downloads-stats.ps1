#!/usr/bin/env pwsh
# Monitor: collect per-asset download counts from GitHub Releases -> downloads.json.
param(
  [string]$Repo = '3CNObT3/StickerBridge-updates',
  [string]$Out  = 'downloads.json'
)
$headers = @{ Accept = 'application/vnd.github+json'; 'User-Agent' = 'StickerBridge-monitor' }
$rels = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases?per_page=100" -Headers $headers
$rows = @()
foreach ($r in $rels) {
  foreach ($a in $r.assets) {
    $rows += [pscustomobject]@{
      release        = $r.tag_name
      asset          = $a.name
      size           = $a.size
      download_count = $a.download_count
    }
  }
}
$total = 0
foreach ($row in $rows) { $total += [int]$row.download_count }
$payload = [ordered]@{
  repo             = $Repo
  generated        = (Get-Date).ToUniversalTime().ToString('o')
  assets           = $rows
  total_downloads  = $total
}
$json = $payload | ConvertTo-Json -Depth 6
Set-Content -Path $Out -Value $json -Encoding utf8
Write-Output $json
