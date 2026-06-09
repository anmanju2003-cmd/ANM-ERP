# ANM-ERP Demo Installation

This is a clean open-source demo package with sample data only.

Project contact: open an issue in the public repository.


## Prerequisites

- Windows 10/11 or Windows Server.
- XAMPP with MySQL running.
- Default tested MySQL path: `D:\xampp\mysql\bin\mysql.exe`.
OR 
If you have MySQL installed in direct without xampp you need to change MySQL path settings in appsettings.json file inn app directory 


## Install Database

Open PowerShell in this package folder and run:

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-FreshCustomerDb.ps1 -DropExisting
```

The installer creates database `anm_erp_demo` and a restricted MySQL user `anmerp_app`.

## Start ERP

Run:

```bat
Start-ANM-ERP.bat
```

Open: http://localhost:5100

Demo login:

```text
admin / admin1234
```

## Notes

- Logo is disabled by default.
- Print profiles contain demo company details only.
- Replace company details, GSTIN, bank, terms, users, and passwords before real production use.
- India compliance in this demo stores IRN/e-way references and JSON export data; certified portal/GSP filing needs separate integration and provider credentials.
- After running the installer, `app/appsettings.json` contains the generated local database password. Do not publish an installed/runtime copy without reviewing it again.
