# Get-OneDriveStatus

**!Work in progress!**

Retrieve the OneDrive Synchronisation Status of a file.

## Todo
 - [x] Configure to work with Directories as well as Files
 - [x] Validate path provided as `filePath` parameter
 - [x] Provide option to output more detail (eg object containing filename) *or* less detail (ie simply the status of the current file) and parameterise.

## Usage
Get-OneDriveStatus is packaged as a function. not simply a script.  Therefore you have to load the function in to your PowerShell session in order to use it.  You can do this using:
```
. c:\Path\To\Function\Get-OneDriveStatus.ps1
```
### Parameters
#### filePath
This parameter specifies the path of the file for which you want to check the synchronisation status.  Relative paths are supported.

Argument | Value
--- | ---
Type | String
Position | Named
Default value | None
Accept pipeline input | False
Accept wildcard characters | False
Mandatory | True
### Syntax
```powershell
Get-OneDriveStatus -filePath c:\users\UserName\Documents\myFile.docx
```
```powershell
cd c:\users\UserName\Documents\
Get-OneDriveStatus -filePath .\myFile.docx
```
```powershell
Get-OneDriveStatus -filePath $env:USERPROFILE\Documents\myFile.docx
```
```powershell
Get-ChildItem | ForEach-Object {Get-OneDriveStatus -filePath $_.FullName}
```
## Example
```powershell
C:\> Get-OneDriveStatus -filePath c:\users\UserName\Documents\myFile.docx
Available when online
```