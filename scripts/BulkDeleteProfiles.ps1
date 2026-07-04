#################################################################
# Script  : Bulk Delete User Profiles
# Author  : Arman Aghaei
# Version : 1.0
#################################################################

$Index = 0
$DeletedCount = 0
$valid = $true

$Profiles = Get-CimInstance Win32_UserProfile |
Where-Object {
    -not $_.Special -and -not $_.Loaded
}

#################################################################
# Get Profiles
#################################################################

Write-Host "====================== Profiles ======================"

foreach($Profile in $Profiles)
{
    Write-Host "[$Index] $($Profile.LocalPath.Split('\')[-1])"
    $Index++
}

Write-Host "======================================================"

#################################################################
# Choose What Profiles to Keep
#################################################################

while($true)
{
    $Choice = Read-Host "Enter Profile Index(es) (Example: 1,3,5)"
    
    $valid = $true
    
    foreach($Item in $Choice.Split(','))
    {
        if(
            ($Item -notmatch '^\d+$') -or
            ([int]$Item -lt 0) -or
            ([int]$Item -ge $Profiles.Count)
        )
        {
            $valid = $false
            break
        }
    }

    if($valid)
    {
        break
    }

    Write-Host ""
    Write-Host "Invalid Input. Please enter valid profile index(es)." -ForegroundColor Red
    Write-Host ""
}

Write-Host ""

$SelectedProfile = foreach($i in $Choice.Split(","))
{
    $Profiles[[int]$i]
}

#################################################################
# Confirmation View
#################################################################

Write-Host "You are about to delete the following Profiles:"
Write-Host "======================================================"

$Index = 0

foreach($Profile in $Profiles)
{
    if($Profile -in $SelectedProfile)
    {
        $Index++
        continue
    }

    Write-Host "[$Index] $($Profile.LocalPath.Split('\')[-1])"
    $Index++
}

Write-Host "======================================================"

Write-Host ""
Write-Host "Profile to KEEP:"
Write-Host ""

foreach($profile in $SelectedProfile)
{
    Write-Host $($profile.LocalPath.Split('\')[-1])
}

Write-Host ""

#################################################################
# Confirmation
#################################################################

Write-Host "Are you sure? (Y/N)"

$Key = [System.Console]::ReadKey($true)

#################################################################
# Delete
#################################################################

if($Key.KeyChar -eq "Y" -or $Key.KeyChar -eq "y")
{
    Write-Host ""
    Write-Host "Deleting Profiles..."

    foreach($Profile in $Profiles)
    {
        if($Profile -in $SelectedProfile)
        {
            continue
        }

        Write-Host "[DELETE] $($Profile.LocalPath.Split('\')[-1])"
        
        Remove-CimInstance -InputObject $Profile
        
        $DeletedCount++
    }

    Write-Host ""
    Write-Host "Operation Completed Successfully."
    Write-Host ""
    Write-Host "Deleted Profiles: $DeletedCount"
}
else
{
    Write-Host ""
    Write-Host "Operation Cancelled."

    return
}
