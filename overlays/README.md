# Overlays

This folder contains project variations that should not modify the core artefacts directly.

## Structure

- `customers/`: customer-specific variations.
- `environments/`: environment-specific variations for `dev`, `test` and `prod`.

Overlays should be used carefully to avoid uncontrolled forks of the same application.