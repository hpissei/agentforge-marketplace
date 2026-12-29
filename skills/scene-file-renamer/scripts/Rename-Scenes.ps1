<#
.SYNOPSIS
    Token-optimized batch renamer for today's prefixed files, sorted oldest to newest.
#>
[CmdletBinding()]
param (
    [Parameter(Mandatory = $false)]
    [Alias("Path")]
    [string]$FolderPath = ".",

    [Parameter(Mandatory = $false)]
    [Alias("Prefix")]
    [string]$FilePrefix = "Gemini_Generated_Image",

    [Parameter(Mandatory = $false)]
    [Alias("Fmt")]
    [string]$OutputFormat = "Scene-{0}",

    [Parameter(Mandatory = $false)]
    [Alias("Start")]
    [int]$StartNumber = 1,

    [Parameter(Mandatory = $false)]
    [Alias("Pad")]
    [int]$ZeroPadding = 0,

    [Parameter(Mandatory = $false)]
    [Alias("Sort")]
    [ValidateSet("CreationTime", "LastWriteTime")]
    [string]$SortBy = "CreationTime",

    [Parameter(Mandatory = $false)]
    [switch]$DryRun,

    [Parameter(Mandatory = $false)]
    [switch]$Detailed
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path -Path $FolderPath -PathType Container)) {
    Write-Error "Target folder not found: $FolderPath"
    exit 1
}

$ResolvedPath = (Resolve-Path -Path $FolderPath).Path
$Today = (Get-Date).Date

$Files = Get-ChildItem -Path $ResolvedPath -File | Where-Object {
    $_.BaseName.StartsWith($FilePrefix) -and $_.$SortBy.Date -eq $Today
} | Sort-Object -Property $SortBy

if ($Files.Count -eq 0) {
    Write-Output "No matching files found in '$ResolvedPath' for prefix '$FilePrefix' today ($($Today.ToString('yyyy-MM-dd')))."
    exit 0
}

$Counter = $StartNumber
$ProcessedCount = 0
$SkippedCount = 0
$FirstNewName = $null
$LastNewName = $null

foreach ($File in $Files) {
    $FormattedNumber = if ($ZeroPadding -gt 0) {
        $Counter.ToString("D$ZeroPadding")
    } else {
        $Counter.ToString()
    }

    $NewBaseName = $OutputFormat -f $FormattedNumber
    $NewFileName = "$NewBaseName$($File.Extension)"
    $DestinationPath = Join-Path -Path $ResolvedPath -ChildPath $NewFileName

    if (Test-Path -Path $DestinationPath) {
        $SkippedCount++
        if ($Detailed) {
            Write-Output "[SKIPPED] $($File.Name) -> $NewFileName (already exists)"
        }
        continue
    }

    if (-not $FirstNewName) { $FirstNewName = $NewFileName }
    $LastNewName = $NewFileName

    if ($DryRun) {
        if ($Detailed) {
            Write-Output "[PREVIEW] $($File.Name) -> $NewFileName"
        }
    } else {
        Rename-Item -Path $File.FullName -NewName $NewFileName
        if ($Detailed) {
            Write-Output "[RENAMED] $($File.Name) -> $NewFileName"
        }
    }

    $ProcessedCount++
    $Counter++
}

$ActionLabel = if ($DryRun) { "Previewed" } else { "Renamed" }
$RangeText = if ($ProcessedCount -gt 1) { " ($FirstNewName .. $LastNewName)" } elseif ($ProcessedCount -eq 1) { " ($FirstNewName)" } else { "" }
$SkipText = if ($SkippedCount -gt 0) { " | Skipped: $SkippedCount (collisions)" } else { "" }

Write-Output "${ActionLabel}: $ProcessedCount file(s)${RangeText}${SkipText}"
