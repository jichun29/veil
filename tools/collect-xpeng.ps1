# collect-xpeng.ps1 - 采集小鹏小组件控件 id 与背屏截图（Windows + adb）
# 用法：pwsh -File tools/collect-xpeng.ps1 -Out .\xpeng-capture
param(
  [string]$Out = ".\xpeng-capture",
  [string]$Serial = ""
)
$ErrorActionPreference = "Stop"
$adbArgs = @()
if ($Serial) { $adbArgs = @("-s", $Serial) }

function A { param([Parameter(ValueFromRemainingArguments=$true)]$a) & adb @($adbArgs + $a) }

New-Item -ItemType Directory -Force -Path $Out | Out-Null

Write-Host "[1/6] adb devices"
A devices

Write-Host "[2/6] dumpsys appwidget -> appwidget.txt"
A shell "dumpsys appwidget" | Out-File -Encoding utf8 "$Out\appwidget.txt"
Select-String -Path "$Out\appwidget.txt" -Pattern "xiaopeng" -Context 0,3 | ForEach-Object { $_.Line; $_.Context.PostContext }

Write-Host "[3/6] 请确认小鹏小组件已摆到桌面，然后按回车继续"
Read-Host | Out-Null

Write-Host "[4/6] uiautomator dump"
A shell "uiautomator dump /sdcard/xpeng.xml"
A pull "/sdcard/xpeng.xml" "$Out\xpeng.xml"

Write-Host "[5/6] 提取 resource-id + text"
$xml = Get-Content -Raw -Encoding utf8 "$Out\xpeng.xml"
$m = [regex]::Matches($xml, '<node[^>]*resource-id="(com\.xiaopeng[^"]*)"[^>]*>')
$rows = foreach ($x in $m) {
  $tag = $x.Value
  $id = ([regex]::Match($tag, 'resource-id="([^"]*)"')).Groups[1].Value
  $txt = ([regex]::Match($tag, '\btext="([^"]*)"')).Groups[1].Value
  $cls = ([regex]::Match($tag, 'class="([^"]*)"')).Groups[1].Value
  [pscustomobject]@{ id = $id; text = $txt; cls = $cls }
}
$rows | Sort-Object id -Unique | Format-Table -AutoSize
$rows | Sort-Object id -Unique | Export-Csv -NoTypeInformation -Encoding utf8 "$Out\xpeng-ids.csv"

Write-Host "[6/6] 截屏"
A shell "screencap -p /sdcard/xpeng.png"
A pull "/sdcard/xpeng.png" "$Out\xpeng.png"

Write-Host "完成，输出目录：$Out"
Get-ChildItem $Out | Select-Object Name, Length | Format-Table -AutoSize
