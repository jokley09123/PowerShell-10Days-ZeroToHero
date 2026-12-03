
function Test-DepartmentInput {

    param(
        [string]$CsvPath,
        [string]$Domain,
        [string]$DepartmentName,
        [string]$BaseFolder
    )

    $Errors = @()

    # Check CSV file
    if (-not (Test-Path -LiteralPath $CsvPath -PathType Leaf)) {
        $Errors += "CSV file does not exist."
    }

    if ($Errors.Count -eq 0) {

        try {
            $Users = @(Import-Csv -LiteralPath $CsvPath -ErrorAction Stop)
        }
        catch {
            $Errors += "Unable to read CSV file."
            $Users = @()
        }

        if ($Users.Count -eq 0) {
            $Errors += "CSV file contains no users."
        }
        else {
            # Check required columns
            $RequiredColumns = @(
                "FirstName",
                "LastName",
                "Username",
                "Department",
                "Title"
            )

            $ActualColumns = @($Users[0].PSObject.Properties.Name)

            foreach ($Column in $RequiredColumns) {
                if ($Column -notin $ActualColumns) {
                    $Errors += "Missing CSV column: $Column"
                }
            }

            if ($Errors.Count -eq 0) {

                # Check empty fields
                foreach ($User in $Users) {
                    foreach ($Column in $RequiredColumns) {
                        if ([string]::IsNullOrWhiteSpace(
                            [string]$User.$Column
                        )) {
                            $Errors += "Empty $Column field detected."
                        }
                    }

                    # Validate username format
                    if ($User.Username -notmatch '^[a-zA-Z0-9._-]+$') {
                        $Errors += "Invalid username: $($User.Username)"
                    }

                    # Check department
                    if ($User.Department -ne $DepartmentName) {
                        $Errors += "Incorrect department for $($User.Username)"
                    }
                }

                # Check duplicate usernames
                $Duplicates = @(
                    $Users |
                    Group-Object { $_.Username.ToLower() } |
                    Where-Object Count -gt 1
                )

                foreach ($Duplicate in $Duplicates) {
                    $Errors += "Duplicate username: $($Duplicate.Name)"
                }
            }
        }
    }

    # Check domain availability
    try {
        $DomainInfo = Get-ADDomain -Identity $Domain -ErrorAction Stop

        if ($DomainInfo.DNSRoot -ne $Domain) {
            $Errors += "Domain name does not match."
        }
    }
    catch {
        $Errors += "Domain is unavailable or could not be verified."
    }

    # Return validation result
    [PSCustomObject]@{
        IsValid       = ($Errors.Count -eq 0)
        Domain        = $Domain
        Department    = $DepartmentName
        BaseFolder    = $BaseFolder
        UserCount     = $Users.Count
        Errors        = $Errors
    }
}
