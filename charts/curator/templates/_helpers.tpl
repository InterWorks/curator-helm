{{/*
Expand the name of the chart.
*/}}
{{- define "curator.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "curator.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s" .Release.Name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "curator.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "curator.labels" -}}
helm.sh/chart: {{ include "curator.chart" . }}
{{ include "curator.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels
*/}}
{{- define "curator.selectorLabels" -}}
app.kubernetes.io/name: {{ include "curator.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Selector labels for the scheduler pod. The name and instance values are deliberately not those
of the server pods: Services, PodDisruptionBudgets, topology spread constraints and affinity
terms across the fleet select the server by `app.kubernetes.io/instance: <release>` alone, and
must never match the scheduler.
*/}}
{{- define "curator.scheduler.selectorLabels" -}}
app.kubernetes.io/name: {{ printf "%s-cron" (include "curator.name" .) | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/instance: {{ printf "%s-cron" .Release.Name | trunc 63 | trimSuffix "-" }}
app.kubernetes.io/component: scheduler
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "curator.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default ( .Release.Name) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
*/}}
{{- define "curator.memcached.fullname" -}}
{{- printf "%s-%s" .Release.Name "memcached" | trunc 63 | trimSuffix "-" -}}
{{- end -}}

{{/*
Create a default fully qualified app name for php because single quotes are required
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
*/}}
{{- define "curator.memcached.phpname" -}}
{{- printf "%s-%s" .Release.Name "memcached" | trunc 63 | trimSuffix "-" | squote -}}
{{- end -}}

{{/*
Storage Class
*/}}
{{- define "curator.persistence.storageClass" -}}
{{- $storageClass := .Values.global.storageClass | default .Values.persistence.storageClass }}
{{- if $storageClass }}
storageClassName: {{ $storageClass | quote }}
{{- end }}
{{- end -}}

{{/*
Create the resource blocks based on environment sizing or allow for overrides
*/}}
{{- define "curator.resources" -}}
{{- if .Values.resources -}}
{{- toYaml .Values.resources -}}
{{- else -}}
{{- if eq .Values.environment "production" -}}
requests:
  cpu: 1
  memory: 1Gi
limits:
  cpu: 1500m
  memory: 2Gi
{{- else -}}
requests:
  cpu: 500m
  memory: 512Mi
limits:
  cpu: 500m
  memory: 512Mi
{{- end -}}
{{- end -}}
{{- end -}}
{{/*
Database hosts. There is no fallback chain: curator.database.host is required by
values.schema.json, so a missing value fails the render instead of silently routing a
site to a guessed host. directHost is what the db-migrate hook jobs use, so
DDL can bypass MaxScale and go straight to the primary; it defaults to host.
*/}}
{{- define "curator.dbHost" -}}
{{- if hasKey .Values "mariadbOperator" -}}
{{- fail "mariadbOperator was removed in chart 5.0.0: the chart no longer creates the Database, User, Grant or Backup. Manage those alongside the HelmRelease and set curator.database (host, databaseName, username, password.secretKeyRef) instead." -}}
{{- end -}}
{{ required "curator.database.host is required" .Values.curator.database.host }}
{{- end -}}

{{- define "curator.dbDirectHost" -}}
{{ .Values.curator.database.directHost | default (include "curator.dbHost" .) }}
{{- end -}}

{{/*
Sablier group for scale-to-zero. Groups are shared across the whole cluster, so the
namespace is part of the name. It is also a label value, hence the 63-character cap.
*/}}
{{- define "curator.sablierGroup" -}}
{{- printf "%s-%s" .Release.Namespace (include "curator.fullname" .) | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Traefik reference to the scale-to-zero Middleware, for the Ingress router.middlewares annotation.
*/}}
{{- define "curator.sablierMiddlewareRef" -}}
{{- printf "%s-%s-sablier@kubernetescrd" .Release.Namespace (include "curator.fullname" .) }}
{{- end }}
