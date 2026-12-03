# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

- Add our `cnpg-cluster` chart as a dependency, so Infisical has its own CNPG cluster `infisical-cnpg-cluster` (3 instances, 10Gi data, 2Gi WAL). CNPG generates the database Secret `infisical-cnpg-cluster-app`, so the database does not need Infisical to start ([DEVSECOPS-213](https://raulstechtips.atlassian.net/browse/DEVSECOPS-213)).

### Changed

### Fixed

## [0.1.0] - 2026-11-08

### Changed

- Add our custom Redis chart as a dependency ([DEVSECOPS-190](https://raulstechtips.atlassian.net/browse/DEVSECOPS-190)).

[Unreleased]: https://github.com/raulstechtips/secrets-manager-chart/compare/0.1.0...HEAD
[0.1.0]: https://github.com/raulstechtips/secrets-manager-chart/releases/tag/0.1.0
