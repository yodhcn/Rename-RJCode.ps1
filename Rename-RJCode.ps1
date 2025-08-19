Add-Type -AssemblyName System.Windows.Forms

# Open folder browser dialog
$dialog = New-Object System.Windows.Forms.FolderBrowserDialog
$dialog.Description = "Please select the root folder"
$dialog.ShowNewFolderButton = $true

$result = $dialog.ShowDialog()
if ($result -ne [System.Windows.Forms.DialogResult]::OK) {
    Write-Host "No folder selected, exiting."
    exit
}
$RootPath = $dialog.SelectedPath

# Maximum recursion depth
$MaxDepth = 5  

# RJCode regex pattern
$RJPattern = '([RBV]J(\d{6}|\d{8}))(?!\d+)'

function Rename-RJFolder {
    param(
        [string]$Path,
        [int]$Depth
    )

    if ($Depth -gt $MaxDepth) {
        return
    }

    # Get all subdirectories
    Get-ChildItem -LiteralPath $Path -Directory | ForEach-Object {
        $folder = $_
        if ($folder.Name -match $RJPattern) {
            $rjcode = $matches[1].ToUpper()
            $newPath = Join-Path $folder.Parent.FullName $rjcode

            if ($folder.FullName -ne $newPath) {
                try {
                    # Use -LiteralPath for non-English characters
                    Rename-Item -LiteralPath $folder.FullName -NewName $rjcode -ErrorAction Stop
                    Write-Host "Renamed: $($folder.FullName) -> $newPath"
                } catch {
                    Write-Warning "Skipped rename (possible duplicate or error): $($folder.FullName)"
                    Write-Warning "Reason: $($_.Exception.Message)"
                }
            }

            # Rule 2: after renaming, do not recurse into this folder
            return
        }
        else {
            # Recurse into subdirectory
            Rename-RJFolder -Path $folder.FullName -Depth ($Depth + 1)
        }
    }
}

# Start recursion from root
Rename-RJFolder -Path $RootPath -Depth 1

Write-Host "Processing completed!"
