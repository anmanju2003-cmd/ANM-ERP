# Open-Source Release Checklist

Use this before publishing ANM-ERP publicly.

## Must Do Before Public Release

- Publish the actual application source code, not only compiled binaries.
- Remove real customer, vendor, employee, invoice, GSTIN, PAN, Aadhaar, bank, email, phone, and address data.
- Remove logs, backups, generated database dumps, runtime keys, certificates, and local credentials.
- Confirm `app/appsettings.json` contains only demo-safe values.
- Replace personal contact details with repository issue/security channels.
- Add full legal license text and confirm the chosen license with the project owner.
- Review all third-party libraries, fonts, templates, and icons for redistribution rights.
- Run a secret scan before the first public push.
- Run the installer on a clean machine or VM and verify demo login works.
- Add screenshots, module documentation, and a short roadmap.

## Recommended License Direction

For ERP software that may be hosted as SaaS, AGPL-3.0-or-later is a strong default because hosted modifications must also be shared. If maximum commercial adoption is more important than contribution-back protection, Apache-2.0 is a better fit.

## Demo Data Rules

- Use `example.invalid`, `example.com`, or obviously fake email domains.
- Use clearly fake GSTIN, IFSC, account numbers, phone numbers, and vehicle numbers.
- Avoid real company names unless you have permission.
- Make demo passwords obvious and documented, then force production users to change them.

## GitHub Setup

- Create a public repository.
- Add branch protection for the default branch.
- Enable Dependabot or equivalent dependency alerts.
- Add issue templates for bugs, compliance updates, and feature requests.
- Add a private security reporting channel.
