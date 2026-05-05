# Database layer

This folder contains database-related artefacts organised by schema responsibility.

## Structure

- `app/`: objects owned by the application schema.
- `data/`: business data model and related database objects.
- `api/`: API, ORDS or integration-related database objects.
- `cross_schema/`: grants, synonyms and dependencies between schemas.

Each schema area can be organised into:

- `core/`: versioned structural objects.
- `seed/`: reference or initial data.
- `post_deploy/`: scripts that must run after the main deployment.