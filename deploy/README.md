# Deployment

This folder contains deployment orchestration artefacts.

## Structure

- `manifests/`: ordered deployment definitions.
- `pre_deploy/`: scripts or checks to run before deployment.
- `post_deploy/`: scripts or checks to run after deployment.

Deployment manifests can make the deployment order explicit and repeatable.

## Usage Notes

The files in this folder describe deployment intent. They do not require a specific execution tool.

A real project may map these artefacts to manual steps, SQLcl scripts, SQLcl Projects, Liquibase, GitHub Actions, GitLab CI or another controlled runner.

Keep deployment evidence, logs and secrets outside this repository unless the organisation has a safe and approved location for them.
