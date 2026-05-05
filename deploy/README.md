# Deployment

This folder contains deployment orchestration artefacts.

## Structure

- `manifests/`: ordered deployment definitions.
- `pre_deploy/`: scripts or checks to run before deployment.
- `post_deploy/`: scripts or checks to run after deployment.

Deployment manifests should make the deployment order explicit and repeatable.