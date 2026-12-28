# Active Directory Home Lab

A small-company Windows environment for a fictional business, Northpine Supplies. I am building it to practise help desk and system administration work. **Status: in progress.**

![Network diagram](images/network-diagram.png)

## Environment

- UTM on an Apple M3 Mac
- DC01: Windows Server 2022 (AD DS, DNS, DHCP, file share)
- PC01: Windows 11 Pro Arm64, joined to `ad.northpine.test`

## Done so far

### Users, OUs and groups
OUs for Sales, Finance, IT and Workstations. Security groups follow AGDLP: users go in a global group, which sits in a domain local group that holds the permission. I created one user by hand and nine from a CSV with [New-Users.ps1](scripts/New-Users.ps1).

![OU structure](images/ou-structure.png)
![Users created](images/users-created.png)

### Group Policy
12-character minimum password, lockout after 5 wrong tries, a mapped S: drive for Sales, and Control Panel blocked for Sales.

![Password policy](images/password-policy.png)
![Mapped drive](images/mapped-drive.png)
![Control Panel blocked](images/control-panel-blocked.png)

### File share and permission test
I gave Finance access to the Sales share on purpose, confirmed a Finance user could create a file, removed the permission and checked that access was denied.

![File owner](images/file-owner.png)
![Access denied](images/access-denied.png)

## Problems and fixes

| Problem | Cause | Fix |
|---|---|---|
| DC01 started at the UEFI shell | Missed the boot key press | Ran `fs0:\EFI\BOOT\BOOTX64.EFI` |
| PC01 rejected `BOOTX64.EFI` | PC01 is Arm | Ran `BOOTAA64.EFI` |
| No network in Windows 11 setup | Missing driver | Installed UTM Guest Tools |
| `Set-DnsClient` failed | Typed `-interfacalias` | Corrected to `-interfacealias` |
| Pasted script ran upside down | Pasted many lines into PowerShell | Saved it in Notepad and ran the file |
| Login column showed `{}` | Typed `SameAccountName` | Corrected to `SamAccountName` |

## Next

- [ ] Finance and IT shares
- [ ] Help desk tickets
- [ ] Account auditing
- [ ] Windows LAPS
- [ ] Microsoft 365, Entra ID and Intune
