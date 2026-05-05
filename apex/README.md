# APEX Applications

This folder contains Oracle APEX application source/export artefacts.

## Structure

- `core/f100/`: source/export artefacts for the main APEX application.
- `core/f200/`: source/export artefacts for an optional secondary or administration application.
- `shared/`: shared APEX-related artefacts or documentation.

Application source/export artefacts should be generated consistently using SQLcl or another agreed export mechanism.

## Usage Notes

Each application should live under its own folder, usually named after the application ID.

Depending on the Oracle APEX version and the chosen workflow, an application folder may contain:

- A classic SQL export.
- A SQLcl-generated split export.
- An APEXlang package.
- A file-based representation of the application.

The folder structure should remain stable even if the export format evolves.

Keep APEX source/export artefacts under source control only when they are generated from an agreed source environment and with agreed export options. File-based exports are usually easier to review than a single large SQL file or an opaque package file.

If a future export format provides both a packaged artefact and an unpacked file-based representation, prefer the readable file-based representation for Git review where the tooling supports it. A package file may still be useful as a release or exchange artefact.

Use placeholder application IDs such as `APEX_APP_ID` in documentation and scripts until the project has reserved real IDs.

Environment-specific values should be handled through safe configuration or overlays where possible. Do not commit secrets, real customer data or production-only sensitive values inside APEX source/export artefacts.
