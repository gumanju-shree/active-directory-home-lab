New-Item -ItemType Directory C:\Shares\Finance
New-SmbShare -Name Finance -Path C:\Shares\Finance -FullAccess "Authenticated Users"
icacls C:\Shares\Finance /inheritance:r /grant "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" "NORTHPINE\DL_Finance_Modify:(OI)(CI)M"
