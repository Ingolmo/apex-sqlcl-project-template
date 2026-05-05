# Database Layer

This folder contains database-related artefacts organised by schema responsibility.

## Structure

- `app/`: objects owned by the application schema.
- `data/`: business data model and data-owner schema objects.
- `api/`: optional API, ORDS or integration-related database objects.
- `cross_schema/`: grants, synonyms and dependencies between schemas.

Each schema area can be organised into:

- `core/`: versioned structural objects.
- `seed/`: reference data, catalogue data or initial non-sensitive configuration data.
- `post_deploy/`: scripts that may need to run after the main deployment.

## Usage Notes

Use these folders to separate schema responsibility, not only file type. A small single-schema project may not need all areas, but the structure shows how a project can grow without mixing ownership boundaries.

Possible deployment approaches include plain SQL scripts, SQLcl Projects, Liquibase changelogs or a controlled combination. Document the chosen approach in `docs/sqlcl-workflow.md` before automating it.

Do not store real customer data, production extracts, passwords, wallets or tokens in this folder.
