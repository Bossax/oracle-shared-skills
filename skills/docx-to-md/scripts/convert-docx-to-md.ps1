<#
.SYNOPSIS
    Converts DOCX documents to Markdown using Pandoc.

.DESCRIPTION
    Converts a Word (.docx) file to clean GitHub-Flavored Markdown (GFM) or standard Markdown.
    Extracts embedded images into a per-document media directory and warns if comments exist.

.PARAMETER InputPath
    Path to the source .docx file.

.PARAMETER OutputPath
    Optional path to the output .md file. Defaults to the same directory and base name with .md extension.

.PARAMETER MediaDir
    Directory path (relative to output directory) to extract embedded media. Defaults to "<BaseName>_media".

.PARAMETER NoMedia
    Switch to disable media extraction.

.PARAMETER Format
    Markdown format flavor: 'gfm' (default), 'markdown', 'commonmark_x', or 'markdown_strict'.

.PARAMETER Wrap
    Text wrapping mode: 'none' (default), 'auto', or 'preserve'.

.PARAMETER TrackChanges
    Pandoc track-changes handling: 'accept' (default), 'reject', or 'all'.
#>

[CmdletBinding()]
param(
    [Parameter(Mandatory = $true, Position = 0, ValueFromPipeline = $true)]
    [string]$InputPath,

    [Parameter(Position = 1)]
    [string]$OutputPath,

    [Parameter()]
    [string]$MediaDir,

    [Parameter()]
    [switch]$NoMedia,

    [Parameter()]
    [ValidateSet('gfm', 'markdown', 'commonmark_x', 'markdown_strict')]
    [string]$Format = 'gfm',

    [Parameter()]
    [ValidateSet('none', 'auto', 'preserve')]
    [string]$Wrap = 'none',

    [Parameter()]
    [ValidateSet('accept', 'reject', 'all')]
    [string]$TrackChanges = 'accept'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# 1. Resolve Pandoc executable
$pandocCmd = Get-Command pandoc -ErrorAction SilentlyContinue
if (-not $pandocCmd) {
    $fallbackPandoc = "$env:LOCALAPPDATA\Pandoc\pandoc.exe"
    if (Test-Path $fallbackPandoc) {
        $pandocExe = $fallbackPandoc
    } else {
        throw "Pandoc executable not found in PATH or standard user location. Please install Pandoc (e.g. winget install JohnMacFarlane.Pandoc)."
    }
} else {
    $pandocExe = $pandocCmd.Source
}

# 2. Resolve Input file
if (-not (Test-Path -Path $InputPath -PathType Leaf)) {
    throw "Input file does not exist: $InputPath"
}
$resolvedInput = (Resolve-Path $InputPath).Path
$ext = [System.IO.Path]::GetExtension($resolvedInput).ToLower()
if ($ext -ne '.docx') {
    Write-Warning "File extension is not .docx: $resolvedInput"
} else {
    # Warn if the archive contains Word comments (Pandoc drops comments by default)
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [System.IO.Compression.ZipFile]::OpenRead($resolvedInput)
    try {
        if ($zip.GetEntry('word/comments.xml')) {
            Write-Warning "Document contains comments (word/comments.xml). Review comments separately or pass -TrackChanges all for revisions."
        }
    }
    finally {
        $zip.Dispose()
    }
}

# 3. Resolve Output file
$inputDir = [System.IO.Path]::GetDirectoryName($resolvedInput)
$baseName = [System.IO.Path]::GetFileNameWithoutExtension($resolvedInput)

if ([string]::IsNullOrWhiteSpace($OutputPath)) {
    $resolvedOutput = Join-Path $inputDir "$baseName.md"
} else {
    if ([System.IO.Path]::IsPathRooted($OutputPath)) {
        $resolvedOutput = $OutputPath
    } else {
        $resolvedOutput = [System.IO.Path]::GetFullPath((Join-Path (Get-Location).Path $OutputPath))
    }
}

$outputDir = [System.IO.Path]::GetDirectoryName($resolvedOutput)
if (-not (Test-Path $outputDir)) {
    New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
}

# 4. Resolve Media Directory & Invoke Pandoc
$prevPwd = (Get-Location).Path
try {
    Set-Location -Path $outputDir

    $relativeInput = [System.IO.Path]::GetRelativePath($outputDir, $resolvedInput)
    $relativeOutput = [System.IO.Path]::GetFileName($resolvedOutput)

    $mediaArgs = @()
    if (-not $NoMedia) {
        $mediaSubDir = if ([string]::IsNullOrWhiteSpace($MediaDir)) { "${baseName}_media" } else { $MediaDir }
        $mediaArgs = @("--extract-media=$mediaSubDir")
    }

    $pandocArgs = @(
        "-f", "docx",
        "-t", $Format,
        "--wrap=$Wrap",
        "--track-changes=$TrackChanges",
        $relativeInput,
        "-o", $relativeOutput
    ) + $mediaArgs

    Write-Host "Converting: $resolvedInput" -ForegroundColor Cyan
    Write-Host "Output:     $resolvedOutput" -ForegroundColor Cyan
    if (-not $NoMedia) {
        Write-Host "Media:      $mediaSubDir" -ForegroundColor Cyan
    }

    & $pandocExe @pandocArgs
    if ($LASTEXITCODE -ne 0) {
        throw "Pandoc conversion failed with exit code $LASTEXITCODE."
    }
}
finally {
    Set-Location -Path $prevPwd
}

if (Test-Path $resolvedOutput) {
    $item = Get-Item $resolvedOutput
    Write-Host "`nSuccessfully converted to Markdown! ($($item.Length) bytes)" -ForegroundColor Green
    return $resolvedOutput
} else {
    throw "Conversion failed. Output file was not generated."
}
