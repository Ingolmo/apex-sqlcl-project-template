# Overlays

This folder contains project variations that should not modify the core artefacts directly.

## Structure

- `customers/`: customer-specific variations.
- `environments/`: environment-specific variations for `dev`, `test` and `prod`.

Overlays should be used carefully to avoid uncontrolled forks of the same application.

## Usage Notes

Overlays are optional. They are useful only when the project has approved variations that must be versioned separately from the core artefacts.

Typical overlay content:

- Non-sensitive environment settings.
- Customer-specific seed data.
- Feature flags stored as safe reference data.
- Optional APEX variations.

Do not use overlays for passwords, wallets, tokens or private customer data.

Avoid permanent customer branches where an overlay would provide a clearer and more traceable solution.
