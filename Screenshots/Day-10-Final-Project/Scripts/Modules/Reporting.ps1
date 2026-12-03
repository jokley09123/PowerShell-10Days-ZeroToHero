
function Write-ProjectLog {

    param(
        [string]$Message,
        [string]$Level = "INFO"
    )

    $LogPath = Join-Path $ProjectPath "Logs\Day10-Project.log"

    $Timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    "$Timestamp [$Level] $Message" |
        Out-File -FilePath $LogPath -Append -Encoding UTF8
}


function New-DepartmentReport {

    param(
        [string]$DepartmentName = "Finance"
    )

    $ReportPath = Join-Path $ProjectPath "Reports\Department-Report.txt"

    $OU = "OU=$DepartmentName,OU=Day10-Lab,DC=Abdirhman,DC=local"

    $Users = Get-ADUser -Filter * -SearchBase $OU

    $GroupName = "GG_${DepartmentName}_Modify"

    $Members = Get-ADGroupMember -Identity $GroupName

    $Folder = "C:\CompanyData\$DepartmentName"

    $ACL = Get-Acl $Folder

    $Report = @"

DEPARTMENT SETUP AUTOMATION
===========================

Department: $DepartmentName
Domain: Abdirhman.local

Active Directory Users: $($Users.Count)
Security Group: $GroupName
Group Members: $($Members.Count)

Department Folder: $Folder
Folder Exists: $(Test-Path $Folder)

NTFS Permissions:
$($ACL.Access | Format-Table IdentityReference, FileSystemRights -AutoSize | Out-String)

Report Generated: $(Get-Date)

"@

    $Report | Out-File -FilePath $ReportPath -Encoding UTF8

    Write-Host "Department report generated: $ReportPath" -ForegroundColor Green
}
