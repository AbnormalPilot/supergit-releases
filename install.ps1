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
    # An older supergit that is running (KiCad's Terminal, an AI app's MCP server) cannot be
    # overwritten, but it can be moved aside; old copies are removed once nothing runs them.
    Get-ChildItem $dir -Filter 'supergit.exe.*.old' | Remove-Item -Force -ErrorAction SilentlyContinue
    $old = Join-Path $dir 'supergit.exe'
    if (Test-Path $old) { Move-Item $old "$old.$(Get-Random).old" }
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
$found = $false
if (Test-Path (Join-Path $HOME 'Documents\KiCad')) {
    & $exe kicad-plugin
    $found = $LASTEXITCODE -eq 0
}
# KiCad keeps plugins in the real Documents folder, which OneDrive often moves out of the home folder
$docs = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'KiCad'
if ($docs -ne (Join-Path $HOME 'Documents\KiCad') -and (Test-Path $docs)) {
    foreach ($v in Get-ChildItem $docs -Directory) {
        if ($v.Name -match '^(\d+)\.' -and [int]$Matches[1] -ge 9) {
            & $exe kicad-plugin --dir (Join-Path $v.FullName 'plugins')
            if ($LASTEXITCODE -eq 0) { $found = $true }
        }
    }
}
if (-not $found) { Write-Host "No KiCad 9 or newer found. After installing KiCad, run: supergit kicad-plugin" }
