# Oracle APEX SQLcl Project Template

![Status](https://img.shields.io/badge/status-template-blue)
![Oracle APEX](https://img.shields.io/badge/Oracle%20APEX-project%20structure-red)
![SQLcl](https://img.shields.io/badge/SQLcl-workflow-lightgrey)
![Liquibase](https://img.shields.io/badge/Liquibase-optional-blueviolet)
![CI/CD](https://img.shields.io/badge/CI%2FCD-optional-informational)
![Licence](https://img.shields.io/badge/licence-MIT-green)

A didactic repository template for organising Oracle APEX projects with database artefacts, APEX application source/export artefacts, environment configuration, overlays, deployment manifests, helper scripts and project documentation.

The goal is to provide a clear starting point, not to impose a single delivery model.

> [!IMPORTANT]
> This template does not include production-ready deployment automation. The example scripts and manifests are intentionally safe and must be adapted before use in a real environment.

> [!WARNING]
> Do not commit passwords, API keys, Oracle wallets, private keys, production dumps, real customer data, local `.env` files or generated logs that may contain sensitive values.

## Contents

| Area | Purpose |
| --- | --- |
| [Repository Structure](#repository-structure) | Main folder layout and ownership boundaries. |
| [Conceptual Flow](#conceptual-flow) | How database, APEX, configuration and deployment artefacts relate. |
| [Folder Guide](#folder-guide) | Short explanation of each top-level folder. |
| [APEX Source Artefacts](#apex-source-artefacts) | Future-compatible approach to APEX exports and file-based formats. |
| [Getting Started](#getting-started) | First steps when creating a project from the template. |
| [Documentation Map](#documentation-map) | Links to the detailed internal documentation. |
| [Security Notes](#security-notes) | Repository safety rules. |

## Repository Structure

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

## Conceptual Flow

```mermaid
flowchart TD
    repo["Project repository"]
    db["db/<br/>Database artefacts"]
    apex["apex/<br/>APEX source/export artefacts"]
    config["config/env/<br/>Non-sensitive examples"]
    overlays["overlays/<br/>Optional variations"]
    deploy["deploy/manifests/<br/>Deployment order"]
    scripts["scripts/<br/>Helper examples"]
    docs["docs/<br/>Project decisions"]

    repo --> db
    repo --> apex
    repo --> config
    repo --> overlays
    repo --> deploy
    repo --> scripts
    repo --> docs

    db --> deploy
    apex --> deploy
    config --> scripts
    overlays --> deploy
    scripts --> deploy
    docs --> deploy
```

## Folder Guide

| Folder | What lives here | Optional? |
| --- | --- | --- |
| [`db/`](db/README.md) | Database artefacts organised by schema responsibility. | Usually no, but can be simplified. |
| [`apex/`](apex/README.md) | APEX application source/export artefacts. | Usually no, for APEX projects. |
| [`deploy/`](deploy/README.md) | Manifests, pre-deploy checks and post-deploy checks. | Recommended, can start simple. |
| [`config/`](config/README.md) | Non-sensitive environment examples. | Recommended. |
| [`overlays/`](overlays/README.md) | Customer or environment variations. | Yes. |
| [`scripts/`](scripts/README.md) | Safe helper script examples. | Yes. |
| [`docs/`](docs/README.md) | Project setup, workflow and delivery documentation. | Recommended. |
| [`.github/workflows/`](.github/workflows/) | GitHub Actions workflows, if adopted. | Yes. GitLab CI or another runner can be used instead. |

## Database Organisation

The `db/` folder separates database artefacts by schema responsibility.

| Area | Typical responsibility |
| --- | --- |
| `db/data/` | Business data model and data-owner schema objects. |
| `db/app/` | Application schema objects used by the APEX application. |
| `db/api/` | Optional API, ORDS or integration-related database objects. |
| `db/cross_schema/` | Grants, synonyms and dependencies between schemas. |

Each schema-oriented folder can use:

| Subfolder | Purpose |
| --- | --- |
| `core/` | Structural and versioned database objects. |
| `seed/` | Reference data, catalogue data or initial non-sensitive configuration data. |
| `post_deploy/` | Scripts that may need to run after the main deployment. |

The internal structure can be adapted for plain SQL scripts, SQLcl Projects, Liquibase changelogs or another controlled deployment mechanism.

## APEX Source Artefacts

The `apex/` folder is intentionally format-agnostic.

| Folder | Interpretation |
| --- | --- |
| `apex/core/f100/` | Source/export artefacts for the main APEX application. |
| `apex/core/f200/` | Source/export artefacts for an optional secondary, back-office or administration application. |
| `apex/shared/` | Shared APEX-related artefacts, supporting files or documentation. |

Depending on the Oracle APEX version and the chosen workflow, an application folder may contain:

- A classic SQL export.
- A SQLcl-generated split export.
- An APEXlang package, where supported.
- Another file-based representation of the application.

> [!TIP]
> When a format can be stored either as a package file or as readable files, prefer the readable file-based representation for Git review and diffing. Package files can still be useful as release or exchange artefacts.

## Deployment Approach

Deployment is described, not enforced.

| Mode | Description |
| --- | --- |
| Manual | A developer or DBA follows documented steps. Useful while the process is still being defined. |
| Semi-automatic | Scripts run repeatable actions, with human control over target environment and timing. |
| CI/CD | A runner executes agreed checks and deployment steps from a controlled branch, tag or release. |

The repository is compatible with GitHub Actions, but it does not depend on GitHub. GitLab CI or another platform can be adapted when applicable.

## Getting Started

Create a new repository from this template, then review the project-specific decisions before adding real artefacts.

```bash
git clone <repository-url>
cd <repository-name>
cp config/env/dev.env.example .env
```

Update `.env` locally and keep it out of Git.

Recommended first decisions:

1. Define the target schemas.
2. Define the APEX application IDs.
3. Configure SQLcl connection aliases outside the repository.
4. Decide how APEX source/export artefacts will be generated.
5. Decide whether the project uses plain SQL scripts, SQLcl Projects, Liquibase, or a combination.
6. Define the first deployment manifest.
7. Document the project-specific setup under `docs/`.

## Documentation Map

| Document | Use it for |
| --- | --- |
| [`docs/setup.md`](docs/setup.md) | Creating a new project from the template and reviewing placeholders. |
| [`docs/sqlcl-workflow.md`](docs/sqlcl-workflow.md) | SQLcl, APEX export/import, SQLcl Projects and Liquibase options. |
| [`docs/deployment.md`](docs/deployment.md) | Conceptual deployment order, checks and rollback considerations. |
| [`docs/branching-strategy.md`](docs/branching-strategy.md) | Branching models, overlays and traceability. |
| [`docs/release-process.md`](docs/release-process.md) | Tags, release notes and hotfix handling. |
| [`docs/troubleshooting.md`](docs/troubleshooting.md) | Common issues with Git, APEX exports, scripts and environments. |

## Example Artefacts

| File | Purpose |
| --- | --- |
| [`config/env/dev.env.example`](config/env/dev.env.example) | Development environment variable example. |
| [`config/env/test.env.example`](config/env/test.env.example) | Test environment variable example. |
| [`config/env/prod.env.example`](config/env/prod.env.example) | Production environment variable example. |
| [`deploy/manifests/example-dev.yml`](deploy/manifests/example-dev.yml) | Tool-neutral example deployment manifest. |
| [`scripts/export_apex.example.sh`](scripts/export_apex.example.sh) | Safe APEX export command example. |
| [`scripts/import_apex.example.sh`](scripts/import_apex.example.sh) | Safe APEX import input example. |
| [`scripts/deploy_db.example.sh`](scripts/deploy_db.example.sh) | Safe database deployment order example. |
| [`scripts/validate.example.sh`](scripts/validate.example.sh) | Safe repository-level validation example. |

## Security Notes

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
- APEX source/export artefacts containing real credentials, customer data or environment-only sensitive values.

Use local ignored files, secret managers or CI/CD protected variables for sensitive values.

## Template Usage

When creating a new project from this template:

1. Create a new repository from the template.
2. Rename example folders where needed.
3. Remove unused optional areas.
4. Replace placeholder application IDs.
5. Add project-specific documentation.
6. Configure CI/CD only when the delivery workflow is clear.

## Licence

See the [`LICENSE`](LICENSE) file.
