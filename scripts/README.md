# Scripts

This folder contains helper scripts for local development, export, validation or deployment.

Scripts should be generic and parameterised through environment variables or files under `config/env/`.

## Usage Notes

Files ending in `.example.sh` are didactic examples. They are safe starting points, not production-ready automation.

The example scripts in this template print intended actions or perform local repository checks only. They should not be expanded into real deployment scripts until the project has agreed its approval, logging and rollback approach.

Before creating real scripts, decide:

- Which SQLcl connection aliases are used.
- Which environment variables are required.
- Which commands are allowed to run automatically.
- Which steps require manual confirmation or DBA approval.
- Where logs should be stored.

Do not hard-code passwords, wallets, tokens or production-specific values in scripts.
