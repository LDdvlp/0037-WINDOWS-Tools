param(
    [Parameter(Mandatory = $true, Position = 0)]
    [string]$TreeFile
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

# --------------------------------------------------
# Resolve path of the tree file
# --------------------------------------------------
if (-not (Test-Path -LiteralPath $TreeFile)) {
    Write-Error "Tree file not found: $TreeFile"
    exit 1
}

$TreeFile = (Resolve-Path -LiteralPath $TreeFile).Path

# --------------------------------------------------
# Helpers
# --------------------------------------------------
function Is-DirectoryNode {
    param([string]$Name)

    if ($Name.EndsWith('\') -or $Name.EndsWith('/')) { return $true }
    if ($Name -notmatch '\.[A-Za-z0-9]{1,6}$') { return $true }
    return $false
}

# --------------------------------------------------
# Read tree file
# --------------------------------------------------
$lines = Get-Content -LiteralPath $TreeFile |
Where-Object { $_.Trim() -ne '' }

if ($lines.Count -lt 2) {
    Write-Error "Invalid tree file: must contain a base path and at least one node."
    exit 2
}

# --------------------------------------------------
# Base directory (first line)
# --------------------------------------------------
$basePath = $lines[0].Trim()
if ($basePath.EndsWith('\')) {
    $basePath = $basePath.Substring(0, $basePath.Length - 1)
}

New-Item -ItemType Directory -Force -Path $basePath | Out-Null
Write-Host "BASE : $basePath"

# --------------------------------------------------
# Runtime-safe box drawing characters
# --------------------------------------------------
$PIPE = [char]0x2502  # │
$TEE = [char]0x251C  # ├
$ELBOW = [char]0x2514  # └
$DASH = [char]0x2500  # ─

# Accept Unicode tree OR ASCII fallback (+--, |--)
$regex = [regex]::new(
    "^(?<indent>[ \t$PIPE\|]*)(?<branch>(?:[$TEE$ELBOW]$DASH$DASH|\+--|\|--|--))\s+(?<name>.+)$"
)

# --------------------------------------------------
# Stack of directories
# --------------------------------------------------
$stack = New-Object System.Collections.Generic.List[string]
$stack.Add($basePath)

# --------------------------------------------------
# Parse tree lines
# --------------------------------------------------
for ($i = 1; $i -lt $lines.Count; $i++) {

    $line = $lines[$i]
    $match = $regex.Match($line)
    if (-not $match.Success) { continue }

    $indent = $match.Groups['indent'].Value
    $name = $match.Groups['name'].Value.Trim()

    # Compute depth (4 spaces = 1 level)
    $indentClean = $indent.Replace($PIPE, ' ').Replace('|', ' ')
    $level = [math]::Floor($indentClean.Length / 4) + 1

    while ($stack.Count -gt ($level + 1)) {
        $stack.RemoveAt($stack.Count - 1)
    }

    $parent = $stack[$stack.Count - 1]
    $fullPath = Join-Path $parent $name

    if (Is-DirectoryNode $name) {
        $dirPath = $fullPath.TrimEnd('\', '/')
        New-Item -ItemType Directory -Force -Path $dirPath | Out-Null
        $stack.Add($dirPath)
        Write-Host "DIR  : $dirPath"
    }
    else {
        New-Item -ItemType Directory -Force -Path $parent | Out-Null
        if (-not (Test-Path -LiteralPath $fullPath)) {
            New-Item -ItemType File -Force -Path $fullPath | Out-Null
            Write-Host "FILE : $fullPath"
        }
        else {
            Write-Host "FILE : $fullPath (exists)"
        }
    }
}

Write-Host ""
Write-Host "Arborescence créée."
