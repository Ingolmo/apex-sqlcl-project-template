# Configuration

This folder contains non-sensitive configuration examples.

Do not store passwords, tokens, wallets, private keys, production dumps or real customer data in this repository.

Use `.env.example` files to document required variables.

## Usage Notes

The files under `config/env/` are examples for humans and scripts. They should show which variables are expected without containing real credentials.

For local development, copy an example to a local file such as `.env` and keep that file out of Git.

For CI/CD, define sensitive values in the selected platform's protected variables or secret store. The same concept can be adapted to GitHub Actions, GitLab CI or other runners.
