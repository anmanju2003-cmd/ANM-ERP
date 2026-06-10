# ANM-ERP Demo
Please go through the ANM-ERP_User_Manual - for merge.docx file for screenshots
ANM-ERP is an ERP demo package for Indian manufacturing and trading workflows. It includes sales, purchase, inventory, production, accounting-supporting records, and India compliance-oriented fields for GST, IRN, e-way bill, and export invoice workflows.

This repository currently contains a packaged demo build, database schema, and demo seed data. For a full open-source release, publish the corresponding application source code, build scripts, and dependency manifests alongside this package.

## What Is Included

- Packaged .NET application under `app/`
- MariaDB/MySQL schema and demo data under `database/`
- PowerShell scripts for local install, backup, and restore
- Demo login after install: `admin / admin1234`
- Demo-only company, GSTIN, bank, supplier, customer, and invoice data

## Quick Start

1. Install XAMPP or another MySQL/MariaDB distribution.
2. Start MySQL.
3. Run the database installer:

```powershell
powershell -ExecutionPolicy Bypass -File .\Install-FreshCustomerDb.ps1 -DropExisting
```

4. Start the application:

```bat
Start-ANM-ERP.bat
```

5. Open http://localhost:5100.

## Open-Source Status

This is ready as a public demo package, not yet as a complete source release. Before announcing it as open source, add:

- The application source code
- Project files such as `.csproj`, solution files, package manifests, and build scripts
- Tests or at least smoke-test instructions
- Full license text
- Screenshots and feature documentation

## Compliance Notice

This project contains workflows and data fields useful for India GST, e-invoicing, e-way bill, export invoice, and accounting workflows. It does not by itself certify statutory compliance, file returns, or integrate with GSTN/GSP systems unless configured separately. Users must validate tax, accounting, payroll, and legal compliance with qualified professionals before production use.

## Security

Do not publish an installed runtime copy without reviewing `app/appsettings.json`. The installer writes the generated database password into that file for local demo use.

Report security issues privately using the process in `SECURITY.md`.
