# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added

### Changed

### Fixed

## [1.4.0] - 2026-12-30

### Added

- [DEVSECOPS-31](https://raulstechtips.atlassian.net/browse/DEVSECOPS-31)
  - Add `renovate.json`, so that Renovate opens PRs for new builds of the `secrets-manager` image.

### Changed

- Dependency updates
  - Upgrade the `ghcr.io/raulstechtips/secrets-manager` image from `v0.167.31-release-7728d-1` to `v0.167.32-release-7b4a3-1`.

- Dependency updates
  - Upgrade `jenkins-shared-library` from `1.3.0` to `2.1.1`.

## [1.3.0] - 2026-12-30

### Changed

- Dependency upgrade:
    - Upgrade infisical from `v0.167.29-release-da068-1` to `v0.167.31-release-7728d-1`

## [1.2.1] - 2026-12-30

### Changed

- Dependency updates
  - Upgrade the `cnpg-cluster` chart from `1.1.0` to `1.1.1`.

## [1.2.0] - 2026-12-29

### Changed

- Dependency updates
  - Upgrade the `cnpg-cluster` chart from `1.1.0-feature-253-08fb4-2` to `1.1.0`.
  - Upgrade the `infisical-standalone` chart from `1.12.16` to `1.12.19`.
  - Upgrade `jenkins-shared-library` from `1.2.0` to `1.3.0`.

- Dependency upgrade:
    - Upgrade infisical from `v0.167.26-release-1adf6-1` to `v0.167.29-release-da068-1`

- [DEVSECOPS-253](https://raulstechtips.atlassian.net/browse/DEVSECOPS-253)
  - Upgrade the `cnpg-cluster` chart from `1.0.1` to the pre-release `1.1.0-feature-253-08fb4-2`. It adds Barman Cloud backups to S3 (`cnpg-cluster.barmanCloudBackup`), which are off by default. The Longhorn backups stay on by default.

## [1.1.1] - 2026-12-26

### Changed

- [DEVSECOPS-251](https://raulstechtips.atlassian.net/browse/DEVSECOPS-251)
  - Upgrade the `cnpg-cluster` chart from `1.0.0` to `1.0.1`. The database certificate is now valid for 90 days instead of 1 year.

## [1.1.0] - 2026-12-18

### Changed

- [DEVSECOPS-220](https://raulstechtips.atlassian.net/browse/DEVSECOPS-220)
    - Bump redis chart version to 0.1.0
    - Bump cnpg-cluster chart version to 1.0.0
    - Bump infisical chart version to v1.12.16
    - Bump infisical image version to v0.167.26-release-1adf6-1

- [DEVSECOPS-250](https://raulstechtips.atlassian.net/browse/DEVSECOPS-250)
  - Upgrade `jenkins-shared-library` from `1.1.0` to `1.2.0`.

- Hotfix: Upgrade `jenkins-shared-library` from `1.0.0` to `1.1.0`.

## [1.0.0] - 2026-12-12

### Added

- [DEVSECOPS-245](https://raulstechtips.atlassian.net/browse/DEVSECOPS-245)
    - Fix CHANGELOG format.
    - Update Shared Jenkins Library to 1.0.0

- [DEVSECOPS-213](https://raulstechtips.atlassian.net/browse/DEVSECOPS-213)
    - Add our `cnpg-cluster` chart as a dependency, so Infisical has its own CNPG cluster `infisical-cnpg-cluster` (3 instances, 10Gi data, 2Gi WAL). CNPG generates the database Secret `infisical-cnpg-cluster-app`, so the database does not need Infisical to start.

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
    - Add `activeProfile` (default `prod`, `global.activeProfile` wins). With `prod`, a NetworkPolicy denies all traffic to and from the Infisical pods except: ingress 8080 from Traefik; egress to DNS, the own Postgres and Redis, the gateways, Traefik, and public internet addresses (private and link-local ranges blocked). The `cnpg-cluster` dependency lets only the Infisical pods connect to the database.

### Changed

- [DEVSECOPS-239](https://raulstechtips.atlassian.net/browse/DEVSECOPS-239)
    - Set `argo-release-targets` in `project-pipeline-config.yaml`. When `argo-deploy` is on, a release opens a `cluster-config` pull request for `argo/prod/infisical.yaml`. The library no longer uses `project-name` as a default target.

- [DEVSECOPS-235](https://raulstechtips.atlassian.net/browse/DEVSECOPS-235)
    - Turn off the dev Argo CD deploy step (`argo-deploy: false`). The dev Application was removed from cluster-config, so the step would fail because `argo/dev/infisical.yaml` is missing.
    - Infisical runs with a read-only root filesystem and an `emptyDir` on `/tmp`. A cluster-config values file that sets `extraVolumes` or `extraVolumeMounts` must keep the `tmp` entries.
    - Bump `cnpg-cluster` to `0.2.0-main-60e1817-6`, the version with NetworkPolicies.

## [0.1.0] - 2026-11-08

### Changed

- [DEVSECOPS-190](https://raulstechtips.atlassian.net/browse/DEVSECOPS-190)
    - Add our custom Redis chart as a dependency.

[Unreleased]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.4.0...HEAD
[1.4.0]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.3.0...1.4.0
[1.3.0]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.2.1...1.3.0
[1.2.1]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.2.0...1.2.1
[1.2.0]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.1.1...1.2.0
[1.1.1]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.1.0...1.1.1
[1.1.0]: https://github.com/raulstechtips/secrets-manager-chart/compare/1.0.0...1.1.0
[1.0.0]: https://github.com/raulstechtips/secrets-manager-chart/compare/0.1.0...1.0.0
[0.1.0]: https://github.com/raulstechtips/secrets-manager-chart/releases/tag/0.1.0
