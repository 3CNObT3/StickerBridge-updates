#!/usr/bin/env pwsh
# Monitor: watch the latest release + its assets on a GitHub repo.
param(
  [string]$Repo = '3CNObT3/StickerBridge-updates'
)
$headers = @{ Accept = 'application/vnd.github+json'; 'User-Agent' = 'StickerBridge-monitor' }
$r = Invoke-RestMethod -Uri "https://api.github.com/repos/$Repo/releases/latest" -Headers $headers
Write-Output "tag=$($r.tag_name) name=$($r.name) published=$($r.published_at) prerelease=$($r.prerelease)"
foreach ($a in $r.assets) {
  Write-Output "asset=$($a.name) size=$($a.size) downloads=$($a.download_count)"
}
