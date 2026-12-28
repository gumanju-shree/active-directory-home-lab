$root = "OU=Northpine,DC=ad,DC=northpine,DC=test"
$pw = Read-Host "Temporary password" -AsSecureString
Import-Csv C:\Lab\users.csv | ForEach-Object {
  $first = $_.FirstName
  $last = $_.LastName
  $dept = $_.Department
  $login = ($first.Substring(0,1) + $last).ToLower()
  New-ADUser -Name "$first $last" -GivenName $first -Surname $last -SamAccountName $login -UserPrincipalName "$login@ad.northpine.test" -Path "OU=$dept,$root" -AccountPassword $pw -ChangePasswordAtLogon $true -Enabled $true
  Add-ADGroupMember "GG_$dept" -Members $login
}
