Function Get-OneDriveStatus {
    [CmdLetBinding(SupportsShouldProcess=$true)]
    Param (
        [Parameter(Mandatory=$true,HelpMessage="Specify the path to a file in OneDrive for which you want to check the synchronisation status.")]
        [ValidateScript(
            {
                Test-Path $_
            },
            ErrorMessage = "`"{0}`" is not a valid path."
        )]
        [string]$FilePath,
        [Parameter(Mandatory=$false,DontShow=$true,HelpMessage="Return ONLY the OneDrive Synchronisation Status.")]
        [switch]$Quiet
    )
    $file = Get-Item $filePath
    $Shell = New-Object -ComObject Shell.Application
    if ($file.PsIsContainer) {
        $folder = $shell.NameSpace($file.Parent.FullName)
    } else {
        $folder = $shell.NameSpace($file.DirectoryName)
    }
    for ($i = 0; $i -lt 400; $i++) {
        $fieldName = $folder.GetDetailsOf($null, $i)
        if ($fieldName -eq "Availability Status") {
            $availabilityStatusIndex = $i
            break
        }
    }
    $fileStatus = $folder.GetDetailsOf($folder.ParseName($file.Name), $availabilityStatusIndex)
    $symbol = switch ($fileStatus) {
        "Available when online" {"󰅣"}
        "Available on this device" {"󰅠"}
        "Sync pending" {"󰘿"}
        default {"󰨹"}
    }
    if ($Quiet) {
        $outputObject = $fileStatus
    } elseif (!$Quiet) {
        $outputObject = [PSCustomObject][ordered]@{
            FileName                = $file.Name
            OneDriveSyncStatus      = $fileStatus
            OneDriveSyncStatusIcon  = $symbol
            FilePath                = $file.FullName
        }
    }
    return $outputObject
}