New-Item -ItemType Directory C:\Shares\Sales
New-SmbShare -Name Sales -Path C:\Shares\Sales -FullAccess "Authenticated Users"
icacls C:\Shares\Sales /inheritance:r /grant "SYSTEM:(OI)(CI)F" "Administrators:(OI)(CI)F" "NORTHPINE\DL_Sales_Modify:(OI)(CI)M"
