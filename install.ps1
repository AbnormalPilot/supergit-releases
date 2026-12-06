# Install the supergit command line on Windows, then its KiCad plugin into every KiCad 9 or newer.
#   irm https://raw.githubusercontent.com/AbnormalPilot/supergit-releases/main/install.ps1 | iex
$ErrorActionPreference = 'Stop'

$repo = 'AbnormalPilot/supergit-releases'
$name = 'supergit-x86_64-pc-windows-msvc.zip'
$url = "https://github.com/$repo/releases/latest/download/$name"
$dir = Join-Path $env:LOCALAPPDATA 'Programs\supergit'  # where the KiCad plugin looks
$tmp = Join-Path ([IO.Path]::GetTempPath()) ("supergit-" + [guid]::NewGuid())
New-Item -ItemType Directory -Path $tmp | Out-Null
try {
    Write-Host "Downloading $url"
    Invoke-WebRequest $url -OutFile "$tmp\$name" -UseBasicParsing
    Invoke-WebRequest "$url.sha256" -OutFile "$tmp\$name.sha256" -UseBasicParsing
    $expected = (Get-Content "$tmp\$name.sha256" -Raw).Split(' ')[0].Trim()
    $actual = (Get-FileHash "$tmp\$name" -Algorithm SHA256).Hash.ToLower()
    if ($expected -ne $actual) { throw 'The download is damaged (its checksum does not match). Nothing was installed; try again.' }
    New-Item -ItemType Directory -Force -Path $dir | Out-Null
    Expand-Archive "$tmp\$name" -DestinationPath $dir -Force
} finally {
    Remove-Item -Recurse -Force $tmp
}
$exe = Join-Path $dir 'supergit.exe'
Write-Host "Installed $(& $exe --version) to $exe"

$path = [Environment]::GetEnvironmentVariable('Path', 'User')
if (-not (($path -split ';') -contains $dir)) {
    [Environment]::SetEnvironmentVariable('Path', "$path;$dir", 'User')
    Write-Host "Added $dir to your PATH (open a new terminal to use it)."
}
& $exe kicad-plugin
if ($LASTEXITCODE -ne 0) { Write-Host "No KiCad 9 or newer found. After installing KiCad, run: supergit kicad-plugin" }
