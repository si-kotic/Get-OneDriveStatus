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
        [string]$FilePath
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
    Write-Output $fileStatus
}