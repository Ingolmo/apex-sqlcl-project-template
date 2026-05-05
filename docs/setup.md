# Setup Guide

This guide explains how to start a new Oracle APEX project from this template and what should be reviewed before real project work begins.

The repository is intentionally didactic. Some folders may not be needed in every project, but they are kept here to show common ways of organising Oracle APEX, database, configuration and deployment artefacts.

## Create A New Project

Use this repository as a template or copy its structure into a new repository.

Typical first steps:

```bash
git clone <new-project-repository-url>
cd <new-project-repository>
```

If the project was created by copying this template manually, review the Git history and remote configuration before pushing any changes.

```bash
git remote -v
git status
```

## Review The Template Placeholders

Search for placeholder values and replace them only when the project has a real decision for them.

Common placeholders:

- `MY_WORKSPACE`: the Oracle APEX workspace name.
- `APEX_APP_ID`: the main APEX application ID.
- `DEV_CONN_ALIAS`: SQLcl connection alias for development.
- `TEST_CONN_ALIAS`: SQLcl connection alias for test.
- `PROD_CONN_ALIAS`: SQLcl connection alias for production.
- `example_customer`: example customer overlay folder.

Do not replace placeholders with secrets. Connection aliases may refer to locally configured SQLcl connections, but passwords, wallets, tokens and private connection material must stay outside the repository.

## Prepare Environment Examples

The files under `config/env/*.env.example` document the variables a project may need. They are examples, not live configuration.

For local use, copy the relevant example to a local file that is ignored by Git:

```bash
cp config/env/dev.env.example .env
```

Then adapt `.env` for your workstation. Do not commit `.env`.

For CI/CD, define sensitive values in the CI/CD secret store. GitHub Actions, GitLab CI and other runners can all be adapted to this pattern.

## Decide Which Folders Apply

The template includes optional areas because many Oracle APEX projects grow into them later.

Folders that may be removed or left empty if they do not apply:

- `db/api/`: if the project has no ORDS modules, integration packages or API schema.
- `db/cross_schema/`: if the project uses a single schema and has no grants or synonyms to manage.
- `apex/core/f200/`: if there is no secondary or administration APEX application.
- `apex/shared/`: if there are no shared APEX supporting artefacts.
- `overlays/customers/`: if there are no customer-specific variations.
- `overlays/environments/`: if environment differences are handled only by configuration.
- `.github/workflows/`: if CI/CD is not implemented yet or another platform is used.

Keeping an empty folder with `.gitkeep` is acceptable when the team wants the structure to remain visible.

## Initial Project Decisions

Before adding automation, record these decisions in the project documentation:

- Which database schemas are used.
- Which schema owns data, application logic, APIs and cross-schema permissions.
- Which APEX application IDs are reserved.
- How APEX application source/export artefacts will be generated.
- Whether the project uses plain SQL scripts, SQLcl Projects, Liquibase, or a combination.
- Which environments exist and who can deploy to them.
- Whether overlays are needed, and what they are allowed to contain.
- Which CI/CD platform is planned, if any.

## What Must Not Be Committed

Do not commit:

- Passwords or connection strings with passwords.
- Oracle wallets.
- Private keys.
- API tokens.
- Production dumps.
- Real customer data.
- Local `.env` files.
- Personal SQLcl configuration.
- Generated logs that may contain sensitive data.
- APEX source/export artefacts containing real credentials, customer data or environment-only sensitive values.

Use safe examples such as `.env.example` files and placeholder names.

## Recommended First Commit In A New Project

After adapting the template structure, a first project commit might include only safe structural and documentation changes.

```bash
git add .
git commit -m "Initial Oracle APEX project structure"
```

Do not include live credentials or environment-specific secrets in this commit.
