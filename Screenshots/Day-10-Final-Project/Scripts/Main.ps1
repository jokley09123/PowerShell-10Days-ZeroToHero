
# ==========================================
# Department Setup Automation
# Main Controller Script
# Domain: Abdirhman.local
# ==========================================

$ErrorActionPreference = "Stop"

$ProjectPath = "C:\Day10-DepartmentSetup"
$CsvPath = "$ProjectPath\Input\Users.csv"
$DepartmentName = "Finance"
$Domain = "Abdirhman.local"
$BaseFolder = "C:\CompanyData"
$DepartmentFolder = "$BaseFolder\$DepartmentName"

try {

    Write-Host "`n=== DEPARTMENT SETUP AUTOMATION ===" -ForegroundColor Cyan

    # Load modules
    . "$ProjectPath\Scripts\Modules\Validation.ps1"
    . "$ProjectPath\Scripts\Modules\ActiveDirectory.ps1"
    . "$ProjectPath\Scripts\Modules\Reporting.ps1"

    Write-ProjectLog -Message "Project started."

    # Step 1: Validate input
    Write-Host "`n[1] Validating input..." -ForegroundColor Yellow

    $Result = Test-DepartmentInput `
        -CsvPath $CsvPath `
        -Domain $Domain `
        -DepartmentName $DepartmentName `
        -BaseFolder $BaseFolder

    if (-not $Result.IsValid) {
        throw "Input validation failed."
    }

    Write-ProjectLog -Message "Input validation successful."
    Write-Host "Validation successful." -ForegroundColor Green

    # Step 2: Active Directory setup
    Write-Host "`n[2] Configuring Active Directory..." -ForegroundColor Yellow

    New-Day10LabOU
    New-DepartmentOU -DepartmentName $DepartmentName
    New-DepartmentGroup -DepartmentName $DepartmentName

    Write-ProjectLog -Message "Active Directory OU and group checked."

    # Step 3: Create users
    Write-Host "`n[3] Processing department users..." -ForegroundColor Yellow

    New-DepartmentUsers `
        -CsvPath $CsvPath `
        -DepartmentName $DepartmentName

    Write-ProjectLog -Message "Department users processed."

    # Step 4: Create department folder
    Write-Host "`n[4] Configuring department folder..." -ForegroundColor Yellow

    New-Item -Path $DepartmentFolder -ItemType Directory -Force |
        Out-Null

    # Step 5: Configure NTFS permission
    $Acl = Get-Acl $DepartmentFolder

    $Rule = New-Object System.Security.AccessControl.FileSystemAccessRule(
        "GG_${DepartmentName}_Modify",
        "Modify",
        "ContainerInherit,ObjectInherit",
        "None",
        "Allow"
    )

    $Acl.SetAccessRule($Rule)

    Set-Acl -Path $DepartmentFolder -AclObject $Acl

    Write-ProjectLog -Message "Department folder and NTFS permissions configured."

    # Step 6: Generate report
    Write-Host "`n[5] Generating department report..." -ForegroundColor Yellow

    New-DepartmentReport -DepartmentName $DepartmentName

    Write-ProjectLog -Message "Department setup completed." -Level "SUCCESS"

    Write-Host "`n=== PROJECT COMPLETED ===" -ForegroundColor Green

}
catch {

    Write-ProjectLog -Message $_.Exception.Message -Level "ERROR"

    Write-Host "`nPROJECT FAILED: $($_.Exception.Message)" -ForegroundColor Red

}