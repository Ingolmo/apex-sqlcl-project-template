# Branching Strategy

This guide describes branching options for projects created from this template. The right strategy depends on team size, release frequency, compliance needs and deployment maturity.

## Simple Strategy

For small teams, a simple strategy is often enough:

- `main`: stable branch, always deployable or close to deployable.
- `feature/<short-name>`: short-lived branches for changes.
- Pull request or merge request before merging to `main`.
- Tags on `main` for releases.

This works well when there is one active release line and deployments are frequent.

## Main And Develop

Some teams use:

- `main`: production-ready code and tagged releases.
- `develop`: integration branch for the next release.
- `feature/<short-name>`: work branches created from `develop`.
- `release/<version>`: stabilisation branch for a planned release.
- `hotfix/<short-name>`: urgent fixes created from `main`.

Use `develop` only if it solves a real coordination problem. It adds process overhead and can become a second permanent truth if the team is not disciplined.

## Feature Branches

Feature branches should be short-lived and focused.

Good examples:

- `feature/add-customer-reference-data`
- `feature/export-f100-navigation-update`
- `feature/add-dev-deployment-manifest`

Avoid mixing unrelated changes, for example an APEX export, schema refactor and production configuration update in the same branch unless they are part of the same requirement.

## Release Branches

Release branches are useful when a release needs stabilisation while other work continues.

Example:

```text
release/v1.2.0
```

Use release branches for:

- Final validation.
- Release note preparation.
- Minor release fixes.
- Deployment rehearsals.

After release, merge the final changes back into the long-lived branches used by the project.

## Hotfix Branches

Hotfix branches are for urgent production corrections.

Example:

```text
hotfix/fix-login-authorisation
```

A controlled hotfix should:

- Start from the production release point.
- Change the smallest reasonable set of files.
- Include a clear release note.
- Be tagged after validation.
- Be merged back into active development branches.

## Avoid Permanent Customer Branches

Do not create permanent branches for each customer unless there is a strong operational reason and a clear merge policy.

Long-lived customer branches tend to:

- Hide divergence.
- Make releases difficult to compare.
- Encourage manual fixes that never return to core.
- Break traceability between requirement, review and deployment.

Prefer `overlays/customers/` for controlled customer-specific artefacts that are meant to be versioned alongside the core project.

## Overlays And Branches

Overlays are not a replacement for branches.

Use branches to manage work in progress. Use overlays to represent approved variations in the product or deployment model.

For example:

- A feature branch may add or modify an overlay.
- A release may include both core changes and overlay changes.
- The release note should state which overlays are affected.

Avoid using overlays for secrets or local developer configuration.

## Traceability

A mature flow can connect:

- Requirement or ticket.
- Branch.
- Pull request or merge request.
- Review decision.
- Release tag.
- Deployment manifest.
- Deployment evidence.

This traceability helps answer what changed, why it changed, who reviewed it and where it was deployed.
