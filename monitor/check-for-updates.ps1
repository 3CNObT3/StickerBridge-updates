#!/usr/bin/env pwsh
# Monitor / check-for-updates poller: read hosted version.json, compare versionCode.
param(
  [int]$CurrentVersionCode = 2,
  [string]$Url = 'https://raw.githubusercontent.com/3CNObT3/StickerBridge-updates/main/version.json'
)
$v = Invoke-RestMethod -Uri $Url
Write-Output "hosted_versionCode=$($v.versionCode) hosted_versionName=$($v.versionName)"
Write-Output "minSdk=$($v.minSdk) sha256=$($v.sha256)"
Write-Output "apkUrl=$($v.apkUrl)"
if ([int]$v.versionCode -gt $CurrentVersionCode) {
  Write-Output "UPDATE_AVAILABLE (hosted $($v.versionCode) > current $CurrentVersionCode)"
} else {
  Write-Output "UP_TO_DATE (hosted $($v.versionCode) <= current $CurrentVersionCode)"
}
