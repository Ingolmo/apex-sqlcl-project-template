# SQLcl Workflow

SQLcl is a practical command-line tool for Oracle Database and Oracle APEX projects. In this template it can support local development, APEX export and import, script execution, validation and controlled deployment.

This repository does not require one single SQLcl workflow. Plain SQL scripts, SQLcl Projects and Liquibase can coexist if the project defines clear ownership and deployment order.

## Role Of SQLcl

SQLcl may be used to:

- Connect to Oracle Database using aliases such as `DEV_CONN_ALIAS`.
- Export Oracle APEX applications into source-controlled files.
- Import Oracle APEX applications during deployment.
- Run SQL or PL/SQL scripts.
- Run SQLcl Projects commands where adopted.
- Run Liquibase commands where adopted.

The exact commands should be documented by each real project in `scripts/` and `docs/`.

## Exporting APEX Applications

APEX application source/export artefacts are easier to review when they are generated consistently, so that Git diffs stay readable and deployments are repeatable.

Recommended application locations:

- `apex/core/f100/`: source/export artefacts for the main application.
- `apex/core/f200/`: source/export artefacts for an optional secondary application.
- `apex/shared/`: shared APEX supporting artefacts, if any.
- `overlays/.../apex/`: controlled APEX variations, only when the project explicitly uses overlays.

Depending on the Oracle APEX version and the chosen workflow, these folders may contain a classic SQL export, a SQLcl-generated split export, an APEXlang package, or another file-based representation of the application.

Classic SQLcl export example using placeholder values:

```bash
sql DEV_CONN_ALIAS
apex export -applicationid APEX_APP_ID -split -dir apex/core/f100
```

Adapt the exact command to the SQLcl and APEX versions used by the project.

Before committing APEX source/export artefacts, review them for environment-specific URLs, authentication configuration, web credentials references, comments, sample data or other values that should not be promoted between environments.

If a future workflow provides a packaged artefact such as a ZIP and an unpacked file-based representation, prefer the readable file-based representation for Git where supported. Keep package files for release or exchange purposes when they add value.

## Importing APEX Applications

APEX imports should normally happen after the required database objects are available.

A typical import may need:

- Workspace name, for example `MY_WORKSPACE`.
- Application ID, for example `APEX_APP_ID`.
- Target schema mapping.
- Supporting object decisions.
- Environment-specific substitutions, if the project uses them.

Keep import scripts parameterised. Do not hard-code passwords, wallets, tokens or production-specific values.

## Plain SQL Scripts

Plain SQL scripts are suitable for small projects or early stages of a project.

Suggested locations:

- `db/data/core/`: tables, constraints, indexes, views and data-owner objects.
- `db/data/seed/`: reference data needed by the application.
- `db/app/core/`: application schema views, packages, synonyms or helper objects.
- `db/app/seed/`: application configuration data that is safe to version.
- `db/api/core/`: ORDS, integration or API-related database objects.
- `db/cross_schema/core/`: grants, synonyms and cross-schema dependencies.

Use naming conventions that make order clear when order matters, for example `001_create_tables.sql`.

## SQLcl Projects

SQLcl Projects can provide a more structured way to manage database artefacts. A project may adopt SQLcl Projects for one or more schema areas while still keeping this folder layout as the repository-level organisation.

Before adopting SQLcl Projects, decide:

- Whether each schema has its own SQLcl project.
- How generated project metadata is stored.
- How manual SQL scripts relate to generated artefacts.
- How deployments are promoted between environments.
- How the team reviews generated changes in Git.

SQLcl Projects should be treated as a controlled workflow option, not as a requirement for every project using this template.

## Liquibase

Liquibase can be used when the project needs explicit changelogs, repeatable migrations and clear promotion between environments.

Possible approaches:

- Keep Liquibase changelogs under the relevant `db/*/core/` folder.
- Keep seed data changes under `db/*/seed/`.
- Use deployment manifests under `deploy/manifests/` to describe the intended order.

Before automating Liquibase, decide:

- Where changelogs live.
- How changelog IDs are named.
- Whether each schema has separate changelogs.
- How rollback scripts are written and tested.
- Which environments may run automatic updates.

## Schema Organisation

Use the `db/` folders to separate responsibility, not merely file type.

- `db/data/`: persistent business data model and data-owner logic.
- `db/app/`: APEX application schema objects and application-facing database logic.
- `db/api/`: ORDS modules, integration views, API packages or related objects, if used.
- `db/cross_schema/`: permissions, synonyms and dependencies between schemas.

If a project uses only one schema, document that decision and either simplify the structure or leave optional folders empty for future use.

## Decisions Before Automation

Avoid automating deployment until the team has agreed:

- Source of truth for APEX application source/export artefacts.
- Source of truth for database object changes.
- Object ordering rules.
- Environment configuration strategy.
- How failed deployments are investigated.
- How hotfixes are applied and merged back.
- Which parts are manual, semi-automatic or CI/CD-driven.

Automation should encode an agreed workflow. It should not be used to hide unclear ownership or deployment order.
