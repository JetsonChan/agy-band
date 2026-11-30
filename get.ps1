# AGY-Band one-line installer (Windows PowerShell).
#   irm https://raw.githubusercontent.com/JetsonChan/agy-band/main/get.ps1 | iex
# Downloads the latest GitHub Release ZIP, verifies its SHA-256, runs install.ps1, cleans up.
# Env: AGY_BAND_VERSION=v1.0.0 pins a release; AGY_BAND_ARGS passes installer flags (e.g. "--home D:\x");
#      AGY_BAND_BASE overrides the download base (URL or local directory).
$ErrorActionPreference = 'Stop'
$repo = 'JetsonChan/agy-band'
$base = if ($env:AGY_BAND_BASE) { $env:AGY_BAND_BASE } else { "https://github.com/$repo/releases/download" }

function Fail($message) { throw "AGY-Band 安装失败：$message" }
function Fetch($url, $dest) {
  if ($url -notmatch '^https?://' -and [System.IO.Path]::IsPathRooted($url)) {
    Copy-Item -LiteralPath $url -Destination $dest -Force
  } else {
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $dest
  }
}

$tag = $env:AGY_BAND_VERSION
if (-not $tag) {
  $release = Invoke-RestMethod -UseBasicParsing -Uri "https://api.github.com/repos/$repo/releases/latest" -Headers @{ 'User-Agent' = 'agy-band-installer' }
  $tag = $release.tag_name
}
if ($tag -notmatch '^v\d+\.\d+\.\d+$') { Fail "无法确定版本号：'$tag'" }

$zip = "agy-band-$tag.zip"
$tmp = Join-Path ([System.IO.Path]::GetTempPath()) ('agy-band-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
  Write-Host "下载 AGY-Band $tag ..."
  Fetch "$base/$tag/$zip" (Join-Path $tmp $zip)
  Fetch "$base/$tag/$zip.sha256" (Join-Path $tmp "$zip.sha256")

  $expected = ((Get-Content -LiteralPath (Join-Path $tmp "$zip.sha256") -Raw).Trim() -split '\s+')[0].ToLower()
  $actual = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $tmp $zip)).Hash.ToLower()
  if (-not $expected -or $expected -ne $actual) { Fail '安装包 SHA-256 校验失败，已中止' }

  Expand-Archive -LiteralPath (Join-Path $tmp $zip) -DestinationPath (Join-Path $tmp 'x') -Force
  $dir = Get-ChildItem -LiteralPath (Join-Path $tmp 'x') -Directory | Select-Object -First 1
  if (-not $dir -or -not (Test-Path (Join-Path $dir.FullName 'install.ps1'))) { Fail '安装包结构异常' }

  $extra = @()
  if ($env:AGY_BAND_HOME) { $extra += @('--home', $env:AGY_BAND_HOME) }
  if ($env:AGY_BAND_ARGS) {
    foreach ($m in [regex]::Matches($env:AGY_BAND_ARGS, '"([^"]*)"|''([^'']*)''|(\S+)')) {
      if ($m.Groups[1].Success) { $extra += $m.Groups[1].Value }
      elseif ($m.Groups[2].Success) { $extra += $m.Groups[2].Value }
      elseif ($m.Groups[3].Success) { $extra += $m.Groups[3].Value }
    }
  }
  if ($args) { $extra += $args }
  & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $dir.FullName 'install.ps1') @extra
  if ($LASTEXITCODE -ne 0) { Fail "安装器退出码 $LASTEXITCODE" }
} finally {
  Remove-Item -LiteralPath $tmp -Recurse -Force -ErrorAction SilentlyContinue
}
