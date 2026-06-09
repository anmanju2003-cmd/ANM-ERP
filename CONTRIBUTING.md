# Contributing

Thank you for helping improve ANM-ERP.

## Development Expectations

- Keep demo data fake and public-safe.
- Do not commit secrets, runtime passwords, database backups, logs, or production customer data.
- Keep India compliance changes documented with the applicable rule, form, portal, or notification reference.
- Include setup notes or tests for changes that affect installation, database schema, authentication, invoice output, or compliance workflows.

## Pull Requests

Before opening a pull request:

- Run the application locally.
- Confirm demo login still works.
- Review changed files for private data.
- Document database migrations or seed-data changes.

## Compliance Contributions

For GST, e-invoicing, e-way bill, TDS, payroll, or accounting changes, include the effective date and source reference in the PR description. Compliance behavior should be configurable where rules vary by business type, turnover, state, or date.
