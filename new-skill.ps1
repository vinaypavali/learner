# Usage: ./new-skill.ps1 "skill name"
# Creates NN-skill-name/ from _template with theory/ and practice/ folders.
param([Parameter(Mandatory = $true)][string]$Name)

$root = $PSScriptRoot
$slug = ($Name.ToLower() -replace '[^a-z0-9]+', '-').Trim('-')
$existing = Get-ChildItem $root -Directory | Where-Object { $_.Name -match '^\d{2}-' }
$num = '{0:D2}' -f ($existing.Count + 1)
$dir = Join-Path $root "$num-$slug"

if (Test-Path $dir) { Write-Error "$dir already exists"; exit 1 }

New-Item -ItemType Directory -Path $dir, "$dir/theory", "$dir/practice" | Out-Null
New-Item -ItemType File -Path "$dir/theory/.gitkeep", "$dir/practice/.gitkeep" | Out-Null

$date = Get-Date -Format 'yyyy-MM-dd'
$utf8 = New-Object System.Text.UTF8Encoding $false   # UTF-8 without BOM
foreach ($f in 'PLAN.md', 'LOG.md') {
    $text = [IO.File]::ReadAllText("$root/_template/$f", $utf8)
    $text = $text.Replace('{{SKILL}}', $Name).Replace('{{DATE}}', $date)
    [IO.File]::WriteAllText("$dir/$f", $text, $utf8)
}

Write-Output "Created $dir"
