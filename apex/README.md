# APEX Applications

This folder contains Oracle APEX application exports.

## Structure

- `core/f100/`: main APEX application.
- `core/f200/`: optional secondary or administration application.
- `shared/`: shared APEX-related artefacts or documentation.

Application exports should be generated consistently using SQLcl or another agreed export mechanism.

## Usage Notes

Keep APEX exports under source control only when they are generated from an agreed source environment and with agreed export options. Split exports are usually easier to review than a single large SQL file.

Use placeholder application IDs such as `APEX_APP_ID` in documentation and scripts until the project has reserved real IDs.

Environment-specific values should be handled through safe configuration or overlays where possible. Do not commit secrets, real customer data or production-only sensitive values inside APEX exports.
