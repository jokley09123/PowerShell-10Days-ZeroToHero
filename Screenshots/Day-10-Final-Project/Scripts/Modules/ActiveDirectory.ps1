
function New-Day10LabOU {

    [CmdletBinding(SupportsShouldProcess)]
    param()

    Import-Module ActiveDirectory

    $DomainDN = (Get-ADDomain).DistinguishedName

    # Check whether the lab OU already exists
    $ExistingOU = Get-ADOrganizationalUnit `
        -Filter "Name -eq 'Day10-Lab'" `
        -SearchBase $DomainDN

    if ($ExistingOU) {
        Write-Host "Day10-Lab OU already exists." -ForegroundColor Yellow
        return $ExistingOU
    }


function New-DepartmentOU {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [string]$DepartmentName = "Finance"
    )

    $ParentOU = "OU=Day10-Lab,$((Get-ADDomain).DistinguishedName)"

    # Check parent OU
    Get-ADOrganizationalUnit -Identity $ParentOU -ErrorAction Stop |
    Out-Null

    # Check if department OU already exists
    $ExistingOU = Get-ADOrganizationalUnit `
        -Filter "Name -eq '$DepartmentName'" `
        -SearchBase $ParentOU

    if ($ExistingOU) {
        Write-Host "$DepartmentName OU already exists." -ForegroundColor Yellow
        return $ExistingOU
    }

    if ($PSCmdlet.ShouldProcess($ParentOU, "Create $DepartmentName OU")) {

        New-ADOrganizationalUnit `
            -Name $DepartmentName `
            -Path $ParentOU `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "$DepartmentName OU created successfully." -ForegroundColor Green

        Get-ADOrganizationalUnit `
            -Identity "OU=$DepartmentName,$ParentOU"
    }
}

    # Create the dedicated lab OU
    if ($PSCmdlet.ShouldProcess($DomainDN, "Create Day10-Lab OU")) {

        New-ADOrganizationalUnit `
            -Name "Day10-Lab" `
            -Path $DomainDN `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "Day10-Lab OU created successfully." -ForegroundColor Green

        Get-ADOrganizationalUnit `
            -Identity "OU=Day10-Lab,$DomainDN"
    }
}


function New-DepartmentOU {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [string]$DepartmentName = "Finance"
    )

    $ParentOU = "OU=Day10-Lab,$((Get-ADDomain).DistinguishedName)"

    # Check parent OU
    Get-ADOrganizationalUnit -Identity $ParentOU -ErrorAction Stop |
    Out-Null

    # Check if department OU already exists
    $ExistingOU = Get-ADOrganizationalUnit `
        -Filter "Name -eq '$DepartmentName'" `
        -SearchBase $ParentOU

    if ($ExistingOU) {
        Write-Host "$DepartmentName OU already exists." -ForegroundColor Yellow
        return $ExistingOU
    }

    if ($PSCmdlet.ShouldProcess($ParentOU, "Create $DepartmentName OU")) {

        New-ADOrganizationalUnit `
            -Name $DepartmentName `
            -Path $ParentOU `
            -ProtectedFromAccidentalDeletion $true `
            -ErrorAction Stop

        Write-Host "$DepartmentName OU created successfully." -ForegroundColor Green

        Get-ADOrganizationalUnit `
            -Identity "OU=$DepartmentName,$ParentOU"
    }
}


function New-DepartmentGroup {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [string]$DepartmentName = "Finance"
    )

    $DomainDN = (Get-ADDomain).DistinguishedName

    $DepartmentOU = "OU=$DepartmentName,OU=Day10-Lab,$DomainDN"

    # Check department OU
    Get-ADOrganizationalUnit -Identity $DepartmentOU -ErrorAction Stop |
    Out-Null

    $GroupName = "GG_${DepartmentName}_Modify"

    # Check existing group
    $ExistingGroup = Get-ADGroup `
        -Filter "Name -eq '$GroupName'" `
        -SearchBase $DepartmentOU

    if ($ExistingGroup) {
        Write-Host "$GroupName already exists." -ForegroundColor Yellow
        return $ExistingGroup
    }

    if ($PSCmdlet.ShouldProcess($DepartmentOU, "Create $GroupName")) {

        New-ADGroup `
            -Name $GroupName `
            -SamAccountName $GroupName `
            -GroupCategory Security `
            -GroupScope Global `
            -Path $DepartmentOU `
            -Description "$DepartmentName department access group" `
            -ErrorAction Stop

        Write-Host "$GroupName created successfully." -ForegroundColor Green

        Get-ADGroup -Identity $GroupName
    }
}


function New-DepartmentUsers {

    [CmdletBinding(SupportsShouldProcess)]
    param(
        [string]$CsvPath,
        [string]$DepartmentName = "Finance"
    )

    $Domain = Get-ADDomain
    $DomainDN = $Domain.DistinguishedName

    $DepartmentOU = "OU=$DepartmentName,OU=Day10-Lab,$DomainDN"
    $GroupName = "GG_${DepartmentName}_Modify"

    Get-ADOrganizationalUnit -Identity $DepartmentOU -ErrorAction Stop |
        Out-Null

    $Group = Get-ADGroup -Identity $GroupName -ErrorAction Stop

    $Users = @(Import-Csv -LiteralPath $CsvPath -ErrorAction Stop)

    if ($Users.Count -eq 0) {
        throw "CSV contains no users."
    }

    $Password = $null

    foreach ($User in $Users) {

        $ExistingUser = Get-ADUser `
            -Filter "SamAccountName -eq '$($User.Username)'" `
            -ErrorAction Stop

        if ($ExistingUser) {
            Write-Host "$($User.Username) already exists. Skipping." -ForegroundColor Yellow
            continue
        }

        $FullName = "$($User.FirstName) $($User.LastName)"

        if ($PSCmdlet.ShouldProcess($User.Username, "Create AD user and add to group")) {

            if ($null -eq $Password) {
                $Password = Read-Host "Enter temporary password for new users" -AsSecureString
            }

            New-ADUser `
                -Name $FullName `
                -GivenName $User.FirstName `
                -Surname $User.LastName `
                -SamAccountName $User.Username `
                -UserPrincipalName "$($User.Username)@$($Domain.DNSRoot)" `
                -Department $User.Department `
                -Title $User.Title `
                -Path $DepartmentOU `
                -AccountPassword $Password `
                -Enabled $true `
                -ChangePasswordAtLogon $true `
                -ErrorAction Stop

            Add-ADGroupMember `
                -Identity $Group `
                -Members $User.Username `
                -ErrorAction Stop

            Write-Host "$FullName created and added to $GroupName." -ForegroundColor Green
        }
    }
}


