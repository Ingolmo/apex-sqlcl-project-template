# Troubleshooting

This guide lists common issues when using this template for Oracle APEX, SQLcl, Git and controlled deployments.

## Git Template Issues

Problem: the new project still points to the template remote.

Check:

```bash
git remote -v
```

Fix by setting the correct project repository remote before pushing.

Problem: template commits and project commits are mixed in a confusing way.

Decide whether the project should preserve template history or start with a clean initial commit. Make this decision at project creation time.

## Empty Folders And `.gitkeep`

Git does not track empty folders. This template may use `.gitkeep` files to keep didactic structure visible.

If a folder disappears after clone, check whether it was empty and had no `.gitkeep`.

If a folder is not needed in a real project, it can be removed deliberately. Document that simplification if it affects the team workflow.

## APEX Source/Export Issues

Problem: APEX source/export artefacts create large, noisy diffs.

Possible causes:

- Different SQLcl or APEX export options.
- Exporting from different APEX versions.
- Inconsistent split export or file-based export settings.
- Environment-specific values stored inside the application.
- Committing only an opaque package file when a readable file-based representation is available.

Mitigation:

- Agree one export command.
- Export from a known source environment.
- Store source/export artefacts under `apex/core/f100` or the agreed application folder.
- Prefer readable file-based artefacts for Git review when the chosen APEX workflow supports them.
- Review whether substitutions or environment values should move to configuration.

Problem: import fails because objects are missing.

Check whether `db/data/core`, `db/app/core` and `db/cross_schema/core` were deployed before the APEX import.

## Local Configuration Issues

Problem: a script cannot find environment variables.

Check that the local `.env` file exists and was loaded by the shell or script.

Use `config/env/*.env.example` as documentation only. Do not edit example files with private local values.

Problem: SQLcl connection alias does not work.

Check the local SQLcl connection configuration. The repository should reference aliases such as `DEV_CONN_ALIAS`, but it should not store passwords or wallets.

## Script Issues

Problem: a script exits early.

The example scripts use `set -euo pipefail`, which is intentional. It stops execution when required variables are missing or a command fails.

Problem: a script only prints commands and does not deploy anything.

The scripts ending in `.example.sh` are didactic placeholders. Copy or adapt them into real scripts only after the project has agreed the deployment workflow.

Problem: a script is not executable.

Run:

```bash
chmod +x scripts/<script-name>.sh
```

## Cross-Schema Permission Issues

Problem: application schema objects fail because grants are missing.

Check:

- Required grants are documented under `db/cross_schema/`.
- The deployment user has permission to grant privileges.
- Synonyms are created after the underlying object exists.
- DBA-owned steps are documented if they cannot be automated by the project user.

Problem: deployment works in development but fails in test or production.

Compare schema ownership, grants and synonyms between environments. Avoid storing environment-only permission fixes outside version control unless there is an operational reason.

## Mixing Environment And Core Changes

Problem: a core release unexpectedly changes environment-specific behaviour.

Possible causes:

- Environment URLs committed into core APEX source/export artefacts.
- Customer-specific seed data placed under `db/*/seed` instead of `overlays/customers/`.
- Production-only changes mixed with generic database changes.

Mitigation:

- Keep reusable artefacts under core folders.
- Keep approved variations under overlays.
- Keep secrets outside the repository.
- Mention overlay changes in release notes.

## CI/CD Issues

Problem: a pipeline assumes GitHub Actions but the project uses GitLab CI.

The folder structure is not tied to GitHub. Translate the same steps into the selected CI/CD platform and keep deployment decisions documented under `docs/` and `deploy/manifests/`.

Problem: a pipeline has access to different tools from a developer laptop.

Record required versions for SQLcl, Oracle Client, Java and any deployment tooling. The template does not pin those versions by default.
