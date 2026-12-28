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

## Help desk tickets

Practised in the lab with simulated users.

### 1. Account locked
Verified identity (simulated), unlocked the account and checked that no accounts were still locked.

![Account locked](images/ticket1-account-locked.png)
![Unlock and reset](images/ticket1-unlock-and-reset.png)

### 2. Forgotten password
Set a temporary password that had to be changed at next sign-in, then confirmed the user reached the desktop.

![Must change password](images/ticket2-must-change-password.png)

### 3. New hire in Finance
Created the account, added it to `GG_Finance`, built the Finance share with [New-FinanceShare.ps1](scripts/New-FinanceShare.ps1) and mapped an F: drive by Group Policy. The new user could create a file, a Sales user was refused, and the new user got F: but not S:.

![Finance access](images/ticket3-finance-access.png)
![Sales refused](images/ticket3-sales-refused.png)
![F drive](images/ticket3-f-drive.png)

### 4. Departing employee
Recorded the user's groups, disabled the account, removed it from `GG_Finance` and moved it to a Disabled Users OU.

![Offboarded account](images/ticket4-offboarded.png)

### 5. Wrong DNS server
I broke DNS on PC01 on purpose. The server answered a ping by IP address but not by name, and `ipconfig /all` showed DNS set to `8.8.8.8`. I reset the adapter to take DNS from DHCP.

![DNS wrong](images/ticket5-dns-wrong.png)
![DNS fixed](images/ticket5-dns-fixed.png)

## Problems and fixes

| Problem | Cause | Fix |
|---|---|---|
| DC01 started at the UEFI shell | Missed the boot key press | Ran `fs0:\EFI\BOOT\BOOTX64.EFI` |
| PC01 rejected `BOOTX64.EFI` | PC01 is Arm | Ran `BOOTAA64.EFI` |
| No network in Windows 11 setup | Missing driver | Installed UTM Guest Tools |
| `Set-DnsClient` failed | Typed `-interfacalias` | Corrected to `-interfacealias` |
| Pasted script ran upside down | Pasted many lines into PowerShell | Saved it in Notepad and ran the file |
| Login column showed `{}` | Typed `SameAccountName` | Corrected to `SamAccountName` |
| New user was disabled and in the wrong folder | Only part of the `New-ADUser` command ran | Removed the account and ran the full command |
| "Account already exists" after a password error | A rejected password still leaves a disabled account | Set a valid password and enabled the account |
| "No mapping between account names and security IDs" | Misspelled or placeholder group name | Used the correct name |

## Next

- [x] Finance share and F: drive
- [ ] IT share
- [x] Five help desk tickets
- [ ] Account auditing
- [ ] Windows LAPS
- [ ] Microsoft 365, Entra ID and Intune
