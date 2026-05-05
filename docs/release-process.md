# Release Process

This guide describes a controlled release process for projects created from this template. Adapt it to the project delivery model before using it for production.

## Release Types

Template release:

- A release of this reusable repository template.
- Focuses on documentation, structure, examples and conventions.
- Does not represent a deployable business application.

Project release:

- A release of a real Oracle APEX project created from this template.
- May include database objects, APEX source/export artefacts, configuration examples, overlays and deployment manifests.
- Should be tied to a target environment and deployment record.

Keep these two release histories separate once a real project has been created from the template.

## Version Tags

Use semantic-looking tags where practical:

```text
v0.1.0
v1.0.0
v1.2.3
```

Suggested meaning:

- Patch version: small fixes with low functional impact.
- Minor version: backwards-compatible feature or configuration changes.
- Major version: significant functional or deployment change.

For internal projects, the exact semantic rules can be lighter, but the team should still use tags consistently.

## Preparing A Release

Before creating a release:

- Confirm the target commit.
- Confirm the deployment manifest, if used.
- Review database changes.
- Review APEX source/export artefacts.
- Review seed and reference data.
- Review overlays.
- Confirm no secrets were committed.
- Run validation scripts or manual checks.
- Confirm rollback or fix-forward approach.
- Prepare release notes.

## Release Notes

A release note may include:

- Version tag.
- Release date.
- Target environment or deployment scope.
- Summary of functional changes.
- Database changes.
- APEX application changes.
- Overlay changes, if any.
- Manual steps, if any.
- Known limitations.
- Rollback or fix-forward notes.
- Links to requirements, pull requests or merge requests.

Keep release notes factual. Do not use them as marketing copy.

## Example Release Checklist

```text
Version: v0.1.0
Target: dev
Manifest: deploy/manifests/example-dev.yml

Checks:
[ ] Branch merged through review
[ ] APEX export refreshed
[ ] Database scripts reviewed
[ ] Seed data reviewed
[ ] Overlay changes identified
[ ] Validation completed
[ ] Release note prepared
[ ] Tag created
```

## Creating A Tag

Create tags from the agreed release commit.

```bash
git tag v0.1.0
git push origin v0.1.0
```

If the organisation requires annotated tags:

```bash
git tag -a v0.1.0 -m "Release v0.1.0"
git push origin v0.1.0
```

## Hotfix Releases

A hotfix should be controlled even when urgent.

Recommended flow:

1. Create a hotfix branch from the production release tag or `main`.
2. Apply the smallest reasonable change.
3. Review and validate the change.
4. Create a patch tag, for example `v1.2.4`.
5. Deploy using an explicit manifest or documented manual steps.
6. Merge the hotfix back into active development branches.

Document any difference between the emergency deployment and the normal deployment process.
