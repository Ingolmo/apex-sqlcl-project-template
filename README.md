# Oracle APEX SQLcl Project Template

Template repository for Oracle APEX projects using SQLcl, with a didactic folder structure for database objects, APEX application source/export artefacts, deployments, environment overlays and documentation.

## Purpose

This repository provides a starting structure for Oracle APEX projects that need to manage:

- Oracle APEX application source/export artefacts.
- Database objects split by schema responsibility.
- SQLcl-based workflows.
- Deployment manifests.
- Environment-specific configuration.
- Customer or environment overlays.
- Project documentation.

The goal is not to impose a single delivery model, but to provide a clear and extensible baseline that can evolve with each project.

## Repository structure

```text
.
├─ db/
│  ├─ app/
│  │  ├─ core/
│  │  ├─ seed/
│  │  └─ post_deploy/
│  ├─ data/
│  │  ├─ core/
│  │  ├─ seed/
│  │  └─ post_deploy/
│  ├─ api/
│  │  ├─ core/
│  │  ├─ seed/
│  │  └─ post_deploy/
│  └─ cross_schema/
│     ├─ core/
│     └─ post_deploy/
├─ apex/
│  ├─ core/
│  │  ├─ f100/
│  │  └─ f200/
│  └─ shared/
├─ overlays/
│  ├─ customers/
│  │  └─ example_customer/
│  │     ├─ db/
│  │     └─ apex/
│  └─ environments/
│     ├─ dev/
│     │  ├─ db/
│     │  └─ apex/
│     ├─ test/
│     │  ├─ db/
│     │  └─ apex/
│     └─ prod/
│        ├─ db/
│        └─ apex/
├─ deploy/
│  ├─ manifests/
│  ├─ pre_deploy/
│  └─ post_deploy/
├─ config/
│  └─ env/
├─ scripts/
├─ docs/
└─ .github/
   └─ workflows/
```

## Main concepts

### Database layer

The `db/` folder separates database artefacts by schema responsibility.

```text
db/
├─ app/
├─ data/
├─ api/
└─ cross_schema/
```

Recommended usage:

- `db/data/`: business data model and data-owner schema objects.
- `db/app/`: application schema objects used by the APEX application.
- `db/api/`: optional API, ORDS or integration-related database objects.
- `db/cross_schema/`: grants, synonyms and dependencies between schemas.

Each schema-oriented folder can be organised into:

- `core/`: structural and versioned database objects.
- `seed/`: reference data, catalogue data or initial non-sensitive configuration data.
- `post_deploy/`: scripts that may need to run after the main deployment.

Illustrative example:

```text
db/data/core/
├─ tables/
├─ constraints/
├─ indexes/
├─ views/
└─ packages/
```

The exact internal structure can be adapted depending on whether the project uses plain SQL scripts, SQLcl Projects, Liquibase changelogs or another controlled deployment mechanism.

### APEX layer

The `apex/` folder contains Oracle APEX application source/export artefacts.

```text
apex/
├─ core/
│  ├─ f100/
│  └─ f200/
└─ shared/
```

Recommended usage:

- `apex/core/f100/`: source/export artefacts for the main APEX application.
- `apex/core/f200/`: source/export artefacts for an optional secondary, back-office or administration application.
- `apex/shared/`: shared APEX-related artefacts, supporting files or documentation.

Depending on the Oracle APEX version and the chosen workflow, an application folder may contain a classic SQL export, a SQLcl-generated split export, an APEXlang package, or another file-based representation of the application. The application folder should remain stable even if the export format evolves.

When a format can be stored either as a package file or as readable files, prefer the readable file-based representation for Git review and diffing. Package files can still be useful as release or exchange artefacts.

### Overlays

The `overlays/` folder contains project variations that should not be mixed directly with the core project artefacts.

```text
overlays/
├─ customers/
└─ environments/
```

Recommended usage:

- `overlays/customers/`: customer-specific variations.
- `overlays/environments/`: environment-specific variations for `dev`, `test` and `prod`.

Typical examples:

- Customer-specific seed data.
- Branding configuration.
- Feature flags.
- Environment-specific URLs.
- Deployment differences between environments.
- Non-sensitive configuration values.

Overlays should be used carefully. The goal is to avoid uncontrolled forks of the same application while still allowing controlled variation.

### Deployment

The `deploy/` folder contains deployment orchestration artefacts.

```text
deploy/
├─ manifests/
├─ pre_deploy/
└─ post_deploy/
```

Recommended usage:

- `deploy/manifests/`: ordered deployment definitions.
- `deploy/pre_deploy/`: scripts or checks to run before deployment.
- `deploy/post_deploy/`: scripts or checks to run after deployment.

Deployment manifests can make the deployment order explicit and repeatable.

A manifest can describe, for example:

```yaml
environment: dev

steps:
  - name: deploy-data-schema-core
    path: db/data/core
    description: Deploy core database objects for the data schema.

  - name: deploy-app-schema-core
    path: db/app/core
    description: Deploy application schema objects.

  - name: deploy-cross-schema-objects
    path: db/cross_schema/core
    description: Deploy grants, synonyms and cross-schema dependencies.

  - name: import-apex-main-application
    path: apex/core/f100
    description: Import the main APEX application.

  - name: run-post-deploy
    path: deploy/post_deploy
    description: Run final validation or post-deployment scripts.
```

### Configuration

The `config/env/` folder contains non-sensitive environment configuration examples.

```text
config/
└─ env/
   ├─ dev.env.example
   ├─ test.env.example
   └─ prod.env.example
```

Example variables:

```bash
# Environment name
ENVIRONMENT=dev

# SQLcl connection alias
DB_CONN_ALIAS=DEV_CONN_ALIAS

# APEX workspace
APEX_WORKSPACE=MY_WORKSPACE

# Main APEX application ID
APEX_APP_ID=APEX_APP_ID

# Optional secondary APEX application ID
APEX_ADMIN_APP_ID=APEX_ADMIN_APP_ID
```

Do not store secrets in this repository.

### Scripts

The `scripts/` folder contains helper scripts for local development, export, validation or deployment.

Typical examples:

```text
scripts/
├─ export_apex.example.sh
├─ import_apex.example.sh
├─ deploy_db.example.sh
└─ validate.example.sh
```

The example scripts are safe didactic placeholders. Real project scripts may drop the `.example` suffix after the team has agreed the execution model.

Scripts should be generic and parameterised through environment variables or files under `config/env/`.

### Documentation

The `docs/` folder contains project documentation.

Recommended documents:

```text
docs/
├─ setup.md
├─ sqlcl-workflow.md
├─ deployment.md
├─ branching-strategy.md
├─ release-process.md
└─ troubleshooting.md
```

The documentation should explain the project-specific decisions that are not obvious from the folder structure alone.

## Getting started

Clone the repository:

```bash
git clone <repository-url>
cd <repository-name>
```

Copy the relevant environment example:

```bash
cp config/env/dev.env.example .env
```

Update `.env` with local values.

Then review the project documentation under `docs/`.

## Recommended first steps for a new project

1. Define the target schemas.
2. Define the APEX application IDs.
3. Configure SQLcl connection aliases.
4. Export the first APEX application.
5. Add initial database objects.
6. Define the first deployment manifest.
7. Document the project-specific setup under `docs/`.

## Security notes

Do not commit:

- Passwords.
- API keys.
- Oracle wallets.
- Private keys.
- Production dumps.
- Real customer data.
- Customer-sensitive configuration.
- Local `.env` files.
- Generated deployment logs that may contain sensitive values.

Use secret managers, CI/CD variables or local environment files for sensitive values.

The repository should only contain safe examples such as:

```text
.env.example
dev.env.example
test.env.example
prod.env.example
```

## Git usage

A typical first commit for a project created from this template could include:

```bash
git add .
git commit -m "Initial project structure"
git push
```

For future work, use clear commit messages that describe the type of change:

```text
Add initial data schema objects
Export APEX application f100
Add dev deployment manifest
Document SQLcl export workflow
```

## Template usage

This repository is intended to be used as a starting point for new Oracle APEX projects.

When creating a new project from this template:

1. Create a new repository from the template.
2. Rename example folders where needed.
3. Remove unused optional areas.
4. Replace placeholder application IDs.
5. Add project-specific documentation.
6. Configure CI/CD only when the delivery workflow is clear.

## Licence

See the `LICENSE` file.
