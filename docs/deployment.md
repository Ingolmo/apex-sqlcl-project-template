# Deployment Guide

This guide describes a conceptual deployment order for projects created from this template. It is not a complete deployment engine.

Each real project should adapt the order, checks and scripts to its schemas, Oracle APEX applications, SQLcl version and release process.

## Deployment Models

Manual deployment:

- A developer or DBA runs the documented steps manually.
- Suitable for early prototypes or small internal projects.
- Requires careful logging and peer review.

Semi-automatic deployment:

- Scripts handle repeated commands, but a person selects the environment and confirms execution.
- Suitable when the team is still stabilising the process.
- The example scripts in `scripts/` are intended as a starting point for this style.

CI/CD deployment:

- A pipeline runs checks and deployment tasks from a controlled branch, tag or release.
- GitHub Actions can be used, but the repository structure is also compatible with GitLab CI or other runners.
- Sensitive values must come from the CI/CD secret store, not from the repository.

## Conceptual Deployment Order

A common order is:

1. Confirm target environment and release version.
2. Run pre-deploy checks.
3. Deploy database core objects.
4. Deploy seed or reference data.
5. Deploy cross-schema grants and synonyms.
6. Import Oracle APEX applications.
7. Apply environment or customer overlays, if used.
8. Run post-deploy checks.
9. Record deployment evidence.

The exact order may differ. For example, some projects require grants before application schema objects, and some APEX imports may create supporting objects.

## Pre-Deploy Checks

Pre-deploy checks may confirm:

- The target connection alias is correct.
- The target environment matches the selected manifest.
- Required schemas exist.
- The APEX workspace exists.
- The expected APEX application ID is reserved or known.
- The deployment user has the required privileges.
- The release tag or commit is known.
- There are no unreviewed local changes in the deployment workspace.

Checks can live under `deploy/pre_deploy/` or be called from scripts under `scripts/`.

## Database Core Objects

Deploy database objects before APEX imports when the application depends on those objects.

Suggested areas:

- `db/data/core/`: data-owner schema structures and logic.
- `db/app/core/`: application schema objects.
- `db/api/core/`: API or ORDS-related objects, if used.
- `db/cross_schema/core/`: grants, synonyms and cross-schema dependencies.

Projects may use plain SQL scripts, SQLcl Projects, Liquibase changelogs or a controlled combination.

## Seed And Reference Data

When seed data is versioned, it should be repeatable and safe to apply.

Suggested areas:

- `db/data/seed/`: reference data owned by the data schema.
- `db/app/seed/`: application configuration data that is safe to version.
- `db/api/seed/`: API lookup data or integration configuration that is not sensitive.

Do not store real customer data, production extracts or secrets in seed scripts.

## Cross-Schema Grants And Synonyms

Cross-schema artefacts should be explicit because hidden privileges are a common deployment risk.

Use `db/cross_schema/` for:

- Grants between schemas.
- Synonyms required by the application.
- Deployment notes for privilege ownership.
- Post-deploy scripts that depend on multiple schemas.

Some organisations require DBA-owned grants. Document that operational hand-off if it applies.

## APEX Import

Usually import APEX after required database objects and grants are available.

Typical inputs:

- `APEX_WORKSPACE=MY_WORKSPACE`
- `APEX_APP_ID=APEX_APP_ID`
- SQLcl connection alias such as `DEV_CONN_ALIAS`
- Source/export folder such as `apex/core/f100`

Do not assume that every deployment imports every APEX application. Some releases may contain only database changes.

## Overlays

Overlays should be applied only when the project has a clear rule for them.

Possible overlay uses:

- Non-sensitive environment configuration.
- Customer-specific seed data.
- Optional APEX application variations.
- Feature flags stored as safe reference data.

Avoid mixing overlay changes with unrelated core changes in the same deployment unless the release note explains the dependency.

## Post-Deploy Checks

Post-deploy checks may include:

- Compile invalid database objects.
- Check invalid object count.
- Confirm required APEX application exists.
- Run smoke-test SQL queries.
- Check ORDS modules, if used.
- Confirm application version metadata, if the project stores it.
- Save deployment logs in the approved operational location.

Post-deploy checks can live under `deploy/post_deploy/` or be called from `scripts/validate.example.sh`.

## Rollback Considerations

Rollback or fix-forward expectations should be considered before production deployment.

Consider:

- Whether database changes are reversible.
- Whether Liquibase rollback is written and tested.
- Whether an APEX application export from the previous release is available.
- Whether reference data changes need compensating scripts.
- Whether a failed deployment should be fixed forward instead of rolled back.

Never assume that a Git revert is a complete database rollback.

## Manifests

Deployment manifests under `deploy/manifests/` describe the intended order. They are examples unless a project builds tooling around them.

The file `deploy/manifests/example-dev.yml` is deliberately tool-neutral. A real project may map the steps to SQLcl commands, shell scripts, Liquibase, SQLcl Projects, GitHub Actions, GitLab CI or another runner.
