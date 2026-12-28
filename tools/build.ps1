param(
    [string]$Root = (Split-Path -Parent $PSScriptRoot),
    [string]$JavaHome = "C:\tools\re\jdk\jdk-21.0.13.1+2",
    [string]$Apktool = "C:\apkwork\apktool.jar",
    [string]$Signer = "C:\apkwork\uber-apk-signer.jar",
    [string]$Keystore = "$Root\veil.jks",
    [string]$KsAlias = "veil",
    [string]$KsPass = $env:VEIL_KS_PASS
)

$ErrorActionPreference = "Stop"
$config = Join-Path $Root "apktool\smali\com\veil\rear\RepoConfig.smali"
$local = Join-Path $Root "local.properties"

if (Test-Path $local) {
    $kv = @{}
    Get-Content $local -Encoding UTF8 | ForEach-Object {
        if ($_ -match '^\s*([A-Za-z0-9_]+)\s*=\s*(.*)\s*$') { $kv[$matches[1]] = $matches[2] }
    }
    $sample = Get-Content (Join-Path $PSScriptRoot "RepoConfig.sample.smali") -Raw -Encoding UTF8
    $sample = $sample.Replace("__GITEA_API__", $kv["GITEA_API"]).
        Replace("__GITEA_OWNER__", $kv["GITEA_OWNER"]).
        Replace("__GITEA_REPO__", $kv["GITEA_REPO"]).
        Replace("__GITEA_TOKEN__", $kv["GITEA_TOKEN"])
    [IO.File]::WriteAllText($config, $sample, (New-Object Text.UTF8Encoding($false)))
    Write-Host "RepoConfig.smali written from local.properties"
} else {
    Write-Warning "local.properties missing; using whatever RepoConfig.smali is present"
}

$env:JAVA_HOME = $JavaHome
$java = Join-Path $JavaHome "bin\java.exe"

Push-Location $Root
try {
    & $java -jar $Apktool b apktool -o "build\veil-unsigned.apk"
    if ($LASTEXITCODE -ne 0) { throw "apktool build failed" }

    if (-not (Test-Path $Keystore)) {
        & (Join-Path $JavaHome "bin\keytool.exe") -genkeypair -keystore $Keystore -alias $KsAlias `
            -keyalg RSA -keysize 2048 -validity 10000 -storepass $KsPass -keypass $KsPass `
            -dname "CN=Veil OpenSource, O=Veil, C=CN"
    }

    & $java -jar $Signer -a "build\veil-unsigned.apk" --ks $Keystore --ksAlias $KsAlias `
        --ksPass $KsPass --ksKeyPass $KsPass --allowResign
    if ($LASTEXITCODE -ne 0) { throw "sign failed" }

    Copy-Item "build\veil-unsigned-aligned-signed.apk" "dist\veil-open.apk" -Force
    Write-Host "OK -> dist\veil-open.apk"
} finally {
    Pop-Location
}
