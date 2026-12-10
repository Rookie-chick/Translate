[CmdletBinding()]
param(
    [string]$OutputDirectory = (Join-Path (Split-Path -Parent $PSScriptRoot) 'STranslate-Lite'),
    [string]$DotnetPath = 'dotnet',
    [switch]$NoRestore
)

$ErrorActionPreference = 'Stop'
if (Test-Path -LiteralPath $OutputDirectory) {
    throw "输出目录已存在，请指定新目录，以保留已有便携配置：$OutputDirectory"
}

$solution = Join-Path $PSScriptRoot 'src\STranslate.slnx'
$nugetConfig = Join-Path $PSScriptRoot 'src\nuget.config'
$buildArguments = @(
    'build', $solution, '--configuration', 'Release', '/p:STranslateLite=true',
    "/p:RestoreConfigFile=$nugetConfig", '-m:1', '-nr:false'
)
if ($NoRestore) {
    $buildArguments += '--no-restore'
}
& $DotnetPath @buildArguments
if ($LASTEXITCODE -ne 0) {
    throw "STranslate Lite 编译失败（退出码 $LASTEXITCODE）。"
}

$releaseDirectory = Join-Path $PSScriptRoot 'src\.artifacts\Release'
$plugins = @(
    'STranslate.Plugin.Translate.Baidu'
    'STranslate.Plugin.Translate.BigModel'
    'STranslate.Plugin.Translate.GoogleBuiltIn'
    'STranslate.Plugin.Translate.MicrosoftBuiltIn'
    'STranslate.Plugin.Translate.OpenAI'
)

$null = New-Item -ItemType Directory -Path $OutputDirectory
$pluginDirectory = Join-Path $OutputDirectory 'Plugins'
$null = New-Item -ItemType Directory -Path $pluginDirectory
$null = New-Item -ItemType Directory -Path (Join-Path $OutputDirectory 'PortableConfig')

# Release 已用 Costura 嵌入托管依赖；只打包宿主、插件 SDK 和独立的本机 SQLite 库。
$applicationFiles = @(
    'STranslate.exe', 'STranslate.dll', 'STranslate.deps.json', 'STranslate.runtimeconfig.json',
    'STranslate.Plugin.dll', 'STranslate.Plugin.deps.json', 'e_sqlite3.dll', 'z_stranslate_host.exe'
)
foreach ($file in $applicationFiles) {
    Copy-Item -LiteralPath (Join-Path $releaseDirectory $file) -Destination $OutputDirectory
}
foreach ($directory in 'Images', 'Languages') {
    Copy-Item -LiteralPath (Join-Path $releaseDirectory $directory) -Destination $OutputDirectory -Recurse
}
foreach ($plugin in $plugins) {
    $source = Join-Path $releaseDirectory "Plugins\$plugin"
    $destination = Join-Path $pluginDirectory $plugin
    $null = New-Item -ItemType Directory -Path $destination
    Get-ChildItem -LiteralPath $source -Exclude 'STranslate.Plugin.dll', 'STranslate.Plugin.xml' |
        Copy-Item -Destination $destination -Recurse
}
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'LICENSE') -Destination $OutputDirectory

Write-Output (Join-Path $OutputDirectory 'STranslate.exe')
