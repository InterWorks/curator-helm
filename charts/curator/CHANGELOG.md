# [2.5.0](https://github.com/interworks/curator-helm/compare/v2.4.1...v2.5.0) (2026-04-15)


### Bug Fixes

* **helm-chart:** fix sentry environment value path and default to release name ([6dd614a](https://github.com/interworks/curator-helm/commit/6dd614ab73e2b079165addc83dd2b4e85be897a6))
* **helm-chart:** use release name for SENTRY_ENVIRONMENT instead of environment value ([88e2bd7](https://github.com/interworks/curator-helm/commit/88e2bd78acdc9d643d8746c829da25efe9445fa4))


### Features

* **helm-chart:** add Sentry environment variables to deployments ([2a2d3d3](https://github.com/interworks/curator-helm/commit/2a2d3d3faa8eb1627c7f146063f6cdfc5e214e88))

## [6.0.0](https://github.com/InterWorks/curator-helm/compare/v5.3.0...v6.0.0) (2026-12-08)


### ⚠ BREAKING CHANGES

* the CronJob is removed and the `cronjob.*` values are renamed to `scheduler.*` (`cronjob.successfulJobsHistoryLimit` is dropped). A release that still sets `cronjob` fails to render. The scheduler pod requests 10m CPU and 128Mi by default, with a 512Mi memory limit, through the new `scheduler.resources`.

### Features

* run the scheduler as an always-running Deployment instead of a CronJob ([#194](https://github.com/InterWorks/curator-helm/issues/194)) ([37e6869](https://github.com/InterWorks/curator-helm/commit/37e68694b82a1b1c093c6b66ddbf29c0c2fe6b2b))

## [5.3.0](https://github.com/InterWorks/curator-helm/compare/v5.2.0...v5.3.0) (2026-11-13)


### Features

* **cache:** add opt-in shared Redis/Valkey cache values ([#168](https://github.com/InterWorks/curator-helm/issues/168)) ([063073b](https://github.com/InterWorks/curator-helm/commit/063073b104e18a8a2c4d760c7d9efa0372450f1b))


### Bug Fixes

* **hpa:** scale prod sites on CPU only by default ([#159](https://github.com/InterWorks/curator-helm/issues/159)) ([ee62375](https://github.com/InterWorks/curator-helm/commit/ee62375d9085235f1a3a8adac752467c15ed0729))

## [5.2.0](https://github.com/InterWorks/curator-helm/compare/v5.1.0...v5.2.0) (2026-11-03)


### Features

* label cron pods as exempt from the platform guardrails ([#142](https://github.com/InterWorks/curator-helm/issues/142)) ([97dcabe](https://github.com/InterWorks/curator-helm/commit/97dcabe2a9d981f785ece019dbf8c608731a7fcf))
* scale idle sites to zero with Sablier ([#156](https://github.com/InterWorks/curator-helm/issues/156)) ([4d37ae8](https://github.com/InterWorks/curator-helm/commit/4d37ae85f78053d21996a3c5c3cf51f484c30bb9))


### Bug Fixes

* default to Curator 2026.10-04, which seeds the first admin ([#146](https://github.com/InterWorks/curator-helm/issues/146)) ([62e960c](https://github.com/InterWorks/curator-helm/commit/62e960c262cf2589eb7a7b98f3e9da70a0e20e31))
* seed the first admin during the install migration ([#139](https://github.com/InterWorks/curator-helm/issues/139)) ([1046904](https://github.com/InterWorks/curator-helm/commit/1046904e340d62474c816ad7b640ff0b89e674c7))

## [5.1.0](https://github.com/InterWorks/curator-helm/compare/v5.0.1...v5.1.0) (2026-10-13)


### Features

* **curator:** default to JSON log lines on the stderr channel ([#120](https://github.com/InterWorks/curator-helm/issues/120)) ([0ffd33a](https://github.com/InterWorks/curator-helm/commit/0ffd33a8a415ea28bee350ff2c36839d1d017bcd))

## [5.0.1](https://github.com/InterWorks/curator-helm/compare/v5.0.0...v5.0.1) (2026-10-06)


### Bug Fixes

* **curator:** make the admin-creation job idempotent ([#114](https://github.com/InterWorks/curator-helm/issues/114)) ([8e418a0](https://github.com/InterWorks/curator-helm/commit/8e418a005700ea801ae4a115adc075218a337eb7))

## [5.0.0](https://github.com/InterWorks/curator-helm/compare/v4.1.0...v5.0.0) (2026-10-06)


### ⚠ BREAKING CHANGES

* **curator:** the mariadbOperator values block is removed and rejected. Before upgrading, move each site's database objects out of the chart (existing hook-created objects and the keep-annotated Backup are left in place, so they can be adopted without data movement) and set curator.database: host = the old resolved DB_HOST, directHost = <mariadbName>-primary.<namespace> where it differs, databaseName = mariadbOperator.database.name, username = mariadbOperator.user.username, password.secretKeyRef = mariadbOperator.user.userPasswordSecretKeyRef.

### Features

* **curator:** stop managing database objects; curator.database is the only connection source ([#110](https://github.com/InterWorks/curator-helm/issues/110)) ([39b8097](https://github.com/InterWorks/curator-helm/commit/39b8097c5f95dccd45e77606a20d6384f05862ab))

## [4.1.0](https://github.com/InterWorks/curator-helm/compare/v4.0.0...v4.1.0) (2026-10-06)


### Features

* **curator:** add extraVolumes and extraVolumeMounts to every Curator pod ([#111](https://github.com/InterWorks/curator-helm/issues/111)) ([ddcdeeb](https://github.com/InterWorks/curator-helm/commit/ddcdeeb17cbfbb9210aba2114754d290eafc0904))

## [4.0.0](https://github.com/InterWorks/curator-helm/compare/v3.2.2...v4.0.0) (2026-10-06)


### ⚠ BREAKING CHANGES

* **curator:** values that set keys under mariadbOperator not defined by the chart (for example mariaDbName or the old auth block) now fail schema validation. Remove or rename them before upgrading.

### Features

* **curator:** enforce a strict mariadbOperator values schema ([#106](https://github.com/InterWorks/curator-helm/issues/106)) ([454b2e4](https://github.com/InterWorks/curator-helm/commit/454b2e4b2cce0c6d66e89e9586d3378e2e6ce6ff))

## [3.2.2](https://github.com/InterWorks/curator-helm/compare/v3.2.1...v3.2.2) (2026-09-24)


### Bug Fixes

* **curator:** point LOG_CHANNEL at a channel that exists in the image ([#99](https://github.com/InterWorks/curator-helm/issues/99)) ([70a7e2a](https://github.com/InterWorks/curator-helm/commit/70a7e2a9ba53d6e42f12e7d8ac18da72162d4a0b))

## [3.2.1](https://github.com/InterWorks/curator-helm/compare/v3.2.0...v3.2.1) (2026-09-01)


### Bug Fixes

* **curator:** include scheme in APP_URL to prevent malformed links ([#96](https://github.com/InterWorks/curator-helm/issues/96)) ([a1c80ad](https://github.com/InterWorks/curator-helm/commit/a1c80ad987a9d920f55ee1e9cb4c39f77af42c3c))

## [3.2.0](https://github.com/InterWorks/curator-helm/compare/v3.1.0...v3.2.0) (2026-08-24)


### Features

* **mariadb:** allow disabling backup resource creation ([#92](https://github.com/InterWorks/curator-helm/issues/92)) ([c584923](https://github.com/InterWorks/curator-helm/commit/c5849236e14f557d2dd28515816118508293d0c6))

## [3.1.0](https://github.com/InterWorks/curator-helm/compare/v3.0.2...v3.1.0) (2026-08-24)


### Features

* **search:** adds search configuration for typesense ([#88](https://github.com/InterWorks/curator-helm/issues/88)) ([bb60ec1](https://github.com/InterWorks/curator-helm/commit/bb60ec109bd1fe414d027faeab5256d35af791cd))

## [3.0.2](https://github.com/InterWorks/curator-helm/compare/v3.0.1...v3.0.2) (2026-08-20)


### Bug Fixes

* **config:** media upload paths default states ([#85](https://github.com/InterWorks/curator-helm/issues/85)) ([5b939ce](https://github.com/InterWorks/curator-helm/commit/5b939ce9d2c71aacc5511c62e3c2f55207819c62))

## [3.0.1](https://github.com/InterWorks/curator-helm/compare/v3.0.0...v3.0.1) (2026-08-20)


### Bug Fixes

* **config:** add defaults for filesystem uploads and media paths ([#83](https://github.com/InterWorks/curator-helm/issues/83)) ([dd9c2cb](https://github.com/InterWorks/curator-helm/commit/dd9c2cb85ded08d4ed1fdd756a5788367c612d4a))

## [3.0.0](https://github.com/InterWorks/curator-helm/compare/v2.7.3...v3.0.0) (2026-08-18)


### ⚠ BREAKING CHANGES

* **config:** update env vars being passed in ([#24](https://github.com/InterWorks/curator-helm/issues/24))

### Features

* **config:** update env vars being passed in ([#24](https://github.com/InterWorks/curator-helm/issues/24)) ([c3d2678](https://github.com/InterWorks/curator-helm/commit/c3d2678b4ee9cc135d1ff7738dcfe9b2bcc3fc2d))

## [2.7.3](https://github.com/InterWorks/curator-helm/compare/v2.7.2...v2.7.3) (2026-08-05)


### Bug Fixes

* **curator:** adds `-primary` to db_host to avoid read-only replicas ([#75](https://github.com/InterWorks/curator-helm/issues/75)) ([9c9aba9](https://github.com/InterWorks/curator-helm/commit/9c9aba95354e0a759766f8b76379a3e6e8aed57a))

## [2.7.2](https://github.com/InterWorks/curator-helm/compare/v2.7.1...v2.7.2) (2026-08-04)


### Bug Fixes

* **curator:** fix last case mariadbEndpoint ([#73](https://github.com/InterWorks/curator-helm/issues/73)) ([9e29c21](https://github.com/InterWorks/curator-helm/commit/9e29c2174e14165bf9662f56ac4aa2633af6f4ad))

## [2.7.1](https://github.com/InterWorks/curator-helm/compare/v2.7.0...v2.7.1) (2026-08-03)


### Bug Fixes

* **curator:** add DB_HOST to cronjob ([#70](https://github.com/InterWorks/curator-helm/issues/70)) ([93ee2e6](https://github.com/InterWorks/curator-helm/commit/93ee2e6cb06772a04259c6dc3ab9364d8b388912))

## [2.7.0](https://github.com/InterWorks/curator-helm/compare/v2.6.0...v2.7.0) (2026-08-03)


### Features

* **curator:** add support for external mariadb cluster ([#69](https://github.com/InterWorks/curator-helm/issues/69)) ([fea41d6](https://github.com/InterWorks/curator-helm/commit/fea41d6edaf9e95de722f38bfc5b60ba50a9fc70))
* **curator:** External namespace mariadb cluster ([#66](https://github.com/InterWorks/curator-helm/issues/66)) ([b8cf953](https://github.com/InterWorks/curator-helm/commit/b8cf953362d64053b9b369d1b985393baf695c96))

## [2.6.0](https://github.com/InterWorks/curator-helm/compare/v2.5.0...v2.6.0) (2026-07-20)


### Features

* **helm/curator:** add /healthz readiness probe for Curator pods ([e0c982c](https://github.com/InterWorks/curator-helm/commit/e0c982c1c6b68890f1cda90ebb1edf9637c7399a))
* **helm/curator:** add /healthz readiness probe for Curator pods ([e0c982c](https://github.com/InterWorks/curator-helm/commit/e0c982c1c6b68890f1cda90ebb1edf9637c7399a))
* **helm/curator:** add /healthz readiness probe for Curator pods ([8cf220e](https://github.com/InterWorks/curator-helm/commit/8cf220e0b86fb0a91556eb3b140f4ecc740cc88b))


### Bug Fixes

* update README ([197f780](https://github.com/InterWorks/curator-helm/commit/197f780214c75e5cc6f8433afbde189dde72dae1))

## [2.4.1](https://github.com/interworks/curator-helm/compare/v2.4.0...v2.4.1) (2026-03-02)


### Bug Fixes

* **helm-chart:** placeholder pr to bump up version release ([44d16ad](https://github.com/interworks/curator-helm/commit/44d16ad18e50c2a8dbbccf4c22d4c9e710076689))
* **helm-chart:** run helm-docs ([f11848a](https://github.com/interworks/curator-helm/commit/f11848aa5f6ad65903b7a6a9c29dfc9a117e91ea))
* **helm-chart:** update the initial admin logic for curator backend administration to use helm release name instead of environment ([e8741cf](https://github.com/interworks/curator-helm/commit/e8741cfd628bbc82685a0b60b68c373ab7be2932))

## [2.4.1](https://github.com/interworks/curator-helm/compare/v2.4.0...v2.4.1) (2026-03-02)


### Bug Fixes

* **helm-chart:** run helm-docs ([f11848a](https://github.com/interworks/curator-helm/commit/f11848aa5f6ad65903b7a6a9c29dfc9a117e91ea))
* **helm-chart:** update the initial admin logic for curator backend administration to use helm release name instead of environment ([e8741cf](https://github.com/interworks/curator-helm/commit/e8741cfd628bbc82685a0b60b68c373ab7be2932))

# [2.4.0](https://github.com/interworks/curator-helm/compare/v2.3.1...v2.4.0) (2026-02-18)


### Features

* **mariadb:** increase maxUserConnections ([581a32c](https://github.com/interworks/curator-helm/commit/581a32c8b951c6f8e9e3c2e5422cd3b071b1cb9b))

## [2.3.1](https://github.com/interworks/curator-helm/compare/v2.3.0...v2.3.1) (2026-02-18)


### Bug Fixes

* **helm:** add tolerations to cronjob and setup jobs ([d0114e2](https://github.com/interworks/curator-helm/commit/d0114e20118db8128cbb56535e57deffbb1248bb))

# [2.3.0](https://github.com/interworks/curator-helm/compare/v2.2.0...v2.3.0) (2026-02-18)


### Features

* **scheduling:** add nodeSelector to deployment, jobs and cronjob ([c405dae](https://github.com/interworks/curator-helm/commit/c405daea5746cf44c889ec32b10f1a05a8014dd5))

# [2.2.0](https://github.com/interworks/curator-helm/compare/v2.1.0...v2.2.0) (2026-02-03)


### Features

* **curator:** remove excess example value configuration ([4702536](https://github.com/interworks/curator-helm/commit/47025360cd296ebe1c0c7c1b6ae0fbfc5a788031))

# [2.1.0](https://github.com/interworks/curator-helm/compare/v2.0.0...v2.1.0) (2025-08-28)


### Features

* **curator:** add mariadbEndpoint to config to allow for specific endpoints if required ([34979f3](https://github.com/interworks/curator-helm/commit/34979f314d88085d62eb8678f67e7eaac240c9c1))

# [2.0.0](https://github.com/interworks/curator-helm/compare/v1.4.3...v2.0.0) (2025-08-26)


### chore

* bump to new version after debugging release workflow ([c5dd780](https://github.com/interworks/curator-helm/commit/c5dd7807b72f91cc32054c35eb5adcaa8f874253))


### BREAKING CHANGES

* Start actual releases from here

## [1.4.3](https://github.com/interworks/curator-helm/compare/v1.4.2...v1.4.3) (2025-08-26)


### Bug Fixes

* **cicd:** last test of changelog location ([8c36804](https://github.com/interworks/curator-helm/commit/8c368046b666fb265ec023d9f9697ce92f4aa539))

## [1.4.2](https://github.com/interworks/curator-helm/compare/v1.4.1...v1.4.2) (2025-08-26)


### Bug Fixes

* **cicd:** give absolute path to changelog ([f427044](https://github.com/interworks/curator-helm/commit/f4270444b6f56945f5d87d8ae0857f21dacc60fc))

## [1.4.1](https://github.com/interworks/curator-helm/compare/v1.4.0...v1.4.1) (2025-08-26)


### Bug Fixes

* **cicd:** fix release notes file location ([c60e8e0](https://github.com/interworks/curator-helm/commit/c60e8e0cb17295bea5c9501abd78eed418aa3fcd))
* **cicd:** only update version ([d1c306c](https://github.com/interworks/curator-helm/commit/d1c306cc344bc788f7748e96c2bd4ea367a414f6))
* **versioning:** update appVersion ([a2d40b3](https://github.com/interworks/curator-helm/commit/a2d40b3aea45392e0833cfb6c984094865113822))

# [1.4.0](https://github.com/interworks/curator-helm/compare/v1.3.4...v1.4.0) (2025-08-26)


### Bug Fixes

* **cicd:** change where variables are assigned ([7492ef0](https://github.com/interworks/curator-helm/commit/7492ef0bf336e7f39d71700a5164ed869b8efd94))


### Features

* **cicd:** semantic-release to prep and chart-releaser to release ([1e60380](https://github.com/interworks/curator-helm/commit/1e603808ff104fa11bdca4b2f5c6027780e09215))

# [1.4.0](https://github.com/interworks/curator-helm/compare/v1.3.4...v1.4.0) (2025-08-26)


### Features

* **cicd:** semantic-release to prep and chart-releaser to release ([1e60380](https://github.com/interworks/curator-helm/commit/1e603808ff104fa11bdca4b2f5c6027780e09215))
