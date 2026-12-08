# curator

![Version: 5.3.0](https://img.shields.io/badge/Version-5.3.0-informational?style=flat-square) ![Type: application](https://img.shields.io/badge/Type-application-informational?style=flat-square) ![AppVersion: 2026.10-04](https://img.shields.io/badge/AppVersion-2026.10--04-informational?style=flat-square)

A Helm chart for Curator in a Container in Kubernetes

## Values

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| affinity | object | `{}` |  |
| autoscaling.behavior | object | `{}` | scaling behavior |
| autoscaling.enabled | bool | `false` | enable autoscaling |
| autoscaling.maxReplicas | string | `nil` | maximum number of replicas |
| autoscaling.metrics | list | `[]` | scaling metrics |
| autoscaling.minReplicas | string | `nil` | minimum number of replicas |
| curator.app | object | `{"appKeySecret":{"key":null,"name":null},"debug":null}` | environment variables to pass into app.php |
| curator.auth.existingSecret | string | `"curator-auth"` | secret to use for initial admin user |
| curator.cache | object | `{"driver":null,"host":null,"port":null,"prefix":null,"redis":{"enabled":false,"host":null,"passwordSecretRef":{"key":null,"name":null},"port":null,"tls":{"caFile":null,"enabled":false,"verifyPeer":null},"username":null}}` | environment variables to pass into cache.php |
| curator.cache.driver | string | `nil` | cache type, possible values apc, array, database, file, memcached, redis |
| curator.cache.host | string | `nil` | memcached host, only used when driver is memcached |
| curator.cache.port | string | `nil` | memcached port, only used when driver is memcached |
| curator.cache.prefix | string | `nil` | cache prefix, defaults to a value derived from APP_NAME if unset |
| curator.cache.redis.enabled | bool | `false` | use a shared Redis/Valkey server as the cache instead of memcached |
| curator.cache.redis.host | string | `nil` | Redis/Valkey host, required when enabled |
| curator.cache.redis.passwordSecretRef | object | `{"key":null,"name":null}` | Secret holding the ACL user's password, required when enabled |
| curator.cache.redis.port | string | `nil` | Redis/Valkey port, defaults to 6379 |
| curator.cache.redis.tls.caFile | string | `nil` | path in the container to a CA bundle that signs the server certificate, defaults to the system bundle |
| curator.cache.redis.tls.enabled | bool | `false` | connect with TLS |
| curator.cache.redis.tls.verifyPeer | string | `nil` | verify the server certificate and its host name, defaults to true |
| curator.cache.redis.username | string | `nil` | ACL username, required when enabled |
| curator.cms | object | `{"assetCache":null,"assetMinify":null,"enableCSRF":null,"filesystemDriver":null,"filesystemMediaPath":null,"filesystemUploadsPath":null,"routesCache":null}` | environment variables to pass into cms.php |
| curator.cms.filesystemDriver | string | `nil` | disk used for CMS media/uploads storage, defaults to "s3" if persistence.s3.enabled else "local" |
| curator.config | object | `{}` | If one of these is defined the above config section will no longer be applicable if the new config doesn't utilze environment variables |
| curator.database | object | `{"connection":null,"databaseName":null,"directHost":null,"host":null,"password":{"secretKeyRef":{"key":"password","name":null}},"port":null,"username":null}` | database connection, passed into database.php |
| curator.database.connection | string | `nil` | database driver (DB_CONNECTION), only set this to override the app's default |
| curator.database.databaseName | string | `nil` | database name (DB_DATABASE). Required. |
| curator.database.directHost | string | `nil` | host for the db-migrate hook jobs, so DDL bypasses MaxScale, e.g. `curator-mariadb-primary.curator-mariadb`. Defaults to `host`. |
| curator.database.host | string | `nil` | database host the app and the scheduler connect to, e.g. `curator-maxscale.curator-mariadb` or `curator-mariadb-primary.<namespace>`. Required. |
| curator.database.password.secretKeyRef | object | `{"key":"password","name":null}` | Secret holding the database user's password (DB_PASSWORD). `name` is required. |
| curator.database.port | string | `nil` | database port, only set this if the database is not listening on the connection's default port |
| curator.database.username | string | `nil` | database user (DB_USERNAME). Required. |
| curator.env | object | `{}` | environment variables to set in the container |
| curator.envFromSecret | list | `[]` | read environment variables from a secret |
| curator.filesystems | object | `{"disk":null}` | environment variables to pass into filesystems.php |
| curator.filesystems.disk | string | `nil` | default filesystem disk, defaults to "s3" if persistence.s3.enabled else "local" |
| curator.livenessProbe.failureThreshold | int | `3` | Number of failures before pod is failed |
| curator.livenessProbe.path | string | `"/ping"` | Endpoint the probe hits; keep it cheap and dependency-free |
| curator.livenessProbe.periodSeconds | int | `10` | Period to wait between checks |
| curator.livenessProbe.timeoutSeconds | int | `15` | Timeout for probe |
| curator.logging.channel | string | `nil` | log channel, defaults to "stderr" (must exist in the image's config/logging.php) |
| curator.logging.deprecationsChannel | string | `nil` |  |
| curator.logging.formatter | string | `"Monolog\\Formatter\\JsonFormatter"` | Monolog formatter class for the stderr channel (LOG_STDERR_FORMATTER). Defaults to JSON log lines; set to "" to fall back to Monolog's plain-text LineFormatter |
| curator.logging.level | string | `nil` |  |
| curator.mail.ehloDomain | string | `nil` |  |
| curator.mail.fromAddress | string | `nil` |  |
| curator.mail.fromName | string | `nil` |  |
| curator.mail.host | string | `nil` |  |
| curator.mail.passwordSecretRef.key | string | `nil` |  |
| curator.mail.passwordSecretRef.name | string | `nil` |  |
| curator.mail.port | string | `nil` |  |
| curator.mail.username | string | `nil` |  |
| curator.powerbi.adminClientIdSecretRef.key | string | `nil` |  |
| curator.powerbi.adminClientIdSecretRef.name | string | `nil` |  |
| curator.powerbi.adminClientSecretSecretRef.key | string | `nil` |  |
| curator.powerbi.adminClientSecretSecretRef.name | string | `nil` |  |
| curator.powerbi.cacheEnabled | string | `nil` |  |
| curator.powerbi.cacheExpirySeconds | string | `nil` |  |
| curator.powerbi.clientIdSecretRef.key | string | `nil` |  |
| curator.powerbi.clientIdSecretRef.name | string | `nil` |  |
| curator.powerbi.clientSecretSecretRef.key | string | `nil` |  |
| curator.powerbi.clientSecretSecretRef.name | string | `nil` |  |
| curator.powerbi.redirectURI | string | `nil` |  |
| curator.powerbi.tenant | string | `nil` |  |
| curator.queue.connection | string | `nil` |  |
| curator.readinessProbe.failureThreshold | int | `3` | Number of failures before the pod is removed from the Service endpoints |
| curator.readinessProbe.path | string | `"/healthz"` | Endpoint the probe hits; /healthz verifies the database is reachable |
| curator.readinessProbe.periodSeconds | int | `10` | Period to wait between checks |
| curator.readinessProbe.timeoutSeconds | int | `15` | Timeout for probe |
| curator.search.algolia | object | `{"idSecretRef":{"key":null,"name":null},"identify":null,"secretValueSecretRef":{"key":null,"name":null}}` | config for connecting to algolia |
| curator.search.algolia.identify | string | `nil` | only allowed when search driver is set to algolia |
| curator.search.driver | string | `nil` | search engine; allowable values: database, typesense, null |
| curator.search.prefix | string | `nil` | search prefix applied to all search index names, allows for multitenancy |
| curator.search.queue | string | `nil` | allows for queuing of data sync |
| curator.search.typesense | object | `{"apiKeySecretRef":{"key":null,"name":null},"connection":{"healthcheckInterval":null,"retries":null,"retryInterval":null,"timeout":null},"host":null,"importAction":null,"maxResults":null,"path":null,"port":null,"protocol":null}` | config for connecting to typesense |
| curator.search.typesense.apiKeySecretRef | object | `{"key":null,"name":null}` | api key config to authenticate to typesense |
| curator.search.typesense.connection | object | `{"healthcheckInterval":null,"retries":null,"retryInterval":null,"timeout":null}` | connection parameters |
| curator.search.typesense.connection.healthcheckInterval | string | `nil` | in seconds, time between healthcheck probes |
| curator.search.typesense.connection.retries | string | `nil` | max number of retries before considered failed |
| curator.search.typesense.connection.retryInterval | string | `nil` | number of retries allowed before considered failed |
| curator.search.typesense.connection.timeout | string | `nil` | in seconds, time until considered unavailable |
| curator.search.typesense.host | string | `nil` | typesense endpoint |
| curator.search.typesense.importAction | string | `nil` | defines how typesense imports data |
| curator.search.typesense.maxResults | string | `nil` | max number of results returned by typesense |
| curator.search.typesense.path | string | `nil` | typesense path |
| curator.search.typesense.port | string | `nil` | typesense port |
| curator.search.typesense.protocol | string | `nil` | typesense protocol,  |
| curator.sentry.dsn | string | `""` | Sentry Laravel DSN for error reporting |
| curator.sentry.environment | string | `""` | Sentry Laravel environment name, defaults to the Helm release name if not set |
| curator.session.cookie | string | `nil` |  |
| curator.session.driver | string | `nil` |  |
| curator.session.secureCookie | string | `nil` |  |
| curator.startupProbe.failureThreshold | int | `10` |  |
| curator.startupProbe.initialDelaySeconds | int | `10` |  |
| curator.startupProbe.path | string | `"/ping"` | Endpoint the probe hits; keep it cheap and dependency-free |
| curator.startupProbe.periodSeconds | int | `10` |  |
| curator.startupProbe.timeoutSeconds | int | `5` | Timeout for probe |
| environment | string | `"prod"` | Environment type (prod, qa, or dev). Used for cache prefix, database defaults, and resource sizing |
| extraVolumeMounts | list | `[]` | Extra volumeMounts appended to the Curator container in every pod that gets `extraVolumes`. |
| extraVolumes | list | `[]` | Extra volumes appended to every pod that runs Curator code: the server Deployment, the scheduler Deployment, and the install and upgrade `db-migrate` hook Jobs. Pair each with an `extraVolumeMounts` entry. |
| fullnameOverride | string | `""` | Overrides the full name of the chart, default is the name of the release |
| image | object | `{"pullPolicy":"IfNotPresent","registry":"ghcr.io/interworks","repository":"curator","tag":"2026.10-04@sha256:9d520926aaad04cface06cd64e9cbd9bd616df62ee729ab4f36c38c4ab140a95"}` | Image configuration |
| image.pullPolicy | string | `"IfNotPresent"` | Image Pull Policy |
| image.registry | string | `"ghcr.io/interworks"` | Registry URL |
| image.repository | string | `"curator"` | Repository name |
| image.tag | string | `"2026.10-04@sha256:9d520926aaad04cface06cd64e9cbd9bd616df62ee729ab4f36c38c4ab140a95"` | Tag Name, overrides the default appVersion in Chart.yaml |
| ingress.className | string | `nil` | Ingress Class Name |
| ingress.enabled | bool | `true` | Control for ingress |
| ingress.hosts | list | `[]` | Ingress hosts configuration |
| ingress.tls | list | `[]` | TLS config |
| nameOverride | string | `""` | Overrides the chart name, default is the name of the release |
| nodeSelector | object | `{}` |  |
| persistence.accessModes | list | `[]` | persistent volume claim accessMode |
| persistence.annotations | object | `{}` | persistent volume claim annotations |
| persistence.enabled | bool | `true` | enable persistence |
| persistence.existingClaim | string | `""` | existingClaim is the name of an existing persistent volume claim to use for storage |
| persistence.labels | object | `{}` | persistent volume claim labels |
| persistence.s3.accessKeyIdSecret | object | `{"key":null,"name":null}` | secret containing the AWS access key id, leave unset to rely on IRSA/instance role credentials |
| persistence.s3.bucket | string | `"some-bucket"` | bucket to use for storage |
| persistence.s3.enabled | bool | `false` | enable S3 storage, if disable and peristence.enabled is true, it will use PVC |
| persistence.s3.endpoint | string | `nil` | custom S3-compatible endpoint, leave unset to use AWS |
| persistence.s3.region | string | `""` | region bucket is in |
| persistence.s3.secretAccessKeySecret | object | `{"key":null,"name":null}` | secret containing the AWS secret access key, leave unset to rely on IRSA/instance role credentials |
| persistence.size | string | `"5Gi"` | size of persistent volume claim |
| persistence.storageClass | string | `nil` | persistent volume claim storageClass |
| persistence.subPath | string | `""` | persistent volume claim subpath |
| podDisruptionBudget.enabled | bool | `false` | Enable Pod Disruption Budget |
| podDisruptionBudget.maxUnavailable | string | `nil` | Max Unavailable pods, default is 1 |
| podDisruptionBudget.minAvailable | string | `nil` | Min Available pods, default is 1 |
| podDisruptionBudget.selector | object | `{}` | Selector for the PDB |
| podSecurityContext | object | `{}` |  |
| replicaCount | string | `nil` | Number of replicas to deploy |
| resources | object | `{}` | Resource configuration, environment will control resources if left blank but can be overridden |
| scaleToZero.displayName | string | `""` | Name shown on the waiting page. Defaults to the first ingress host |
| scaleToZero.enabled | bool | `false` | Scale the site to zero replicas after `sessionDuration` without requests |
| scaleToZero.refreshFrequency | string | `"5s"` | How often the waiting page reloads to check whether the site is up |
| scaleToZero.sablierUrl | string | `"http://sablier-sablier.sablier:10000"` | Sablier server URL, as reached from Traefik |
| scaleToZero.sessionDuration | string | `"30m"` | How long the site stays up after its last request |
| scaleToZero.theme | string | `"curator"` | Waiting page theme, by name; it must be loaded by the Sablier server |
| scheduler.affinity | object | `{}` | Affinity for the scheduler pod |
| scheduler.env | object | `{}` | Extra environment variables for the scheduler container |
| scheduler.nodeSelector | object | `{}` | Node selector for the scheduler pod |
| scheduler.resources | object | `{"limits":{"memory":"512Mi"},"requests":{"cpu":"10m","memory":"128Mi"}}` | Resources for the scheduler container. Requests are sized to a typical `schedule:run` (about 90Mi and well under 10m CPU on average). No CPU limit: it would stretch a run past its minute |
| scheduler.stalledAfterSeconds | int | `3600` | Restart the scheduler container when a single `schedule:run` has not returned after this many seconds. Keep it above the longest scheduled task that runs in the foreground |
| scheduler.tolerations | list | `[]` | Tolerations for the scheduler pod |
| securityContext | object | `{}` |  |
| service.port | int | `8080` | Service Port |
| service.type | string | `"ClusterIP"` | Service Type |
| serviceAccount.annotations | object | `{}` | Annotations for the service account |
| serviceAccount.automountServiceAccountToken | bool | `false` | Set this toggle to false to opt out of automounting API credentials for the service account |
| serviceAccount.create | bool | `true` | Specifies whether a ServiceAccount should be created |
| serviceAccount.imagePullSecrets | list | `[]` | Image pull secrets for the service account |
| serviceAccount.labels | object | `{}` | Labels for the service account |
| serviceAccount.name | string | `nil` | The name of the ServiceAccount to use. If not set and create is true, a name is generated using the fullname template |
| tolerations | list | `[]` |  |
| topologySpreadConstraints | list | `[]` | Pod Topology Spread Constraints |

----------------------------------------------
Autogenerated from chart metadata using [helm-docs v1.14.2](https://github.com/norwoodj/helm-docs/releases/v1.14.2)
