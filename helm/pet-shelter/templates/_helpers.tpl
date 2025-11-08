{{/*
Expand the name of the chart.
*/}}
{{- define "pet-shelter.name" -}}
{{- default .Chart.Name .Values.nameOverride | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
*/}}
{{- define "pet-shelter.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := default .Chart.Name .Values.nameOverride }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "pet-shelter.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "pet-shelter.labels" -}}
helm.sh/chart: {{ include "pet-shelter.chart" . }}
{{ include "pet-shelter.selectorLabels" . }}
{{- if .Chart.AppVersion }}
app.kubernetes.io/version: {{ .Chart.AppVersion | quote }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
app.kubernetes.io/part-of: pet-shelter
{{- end }}

{{/*
Selector labels
*/}}
{{- define "pet-shelter.selectorLabels" -}}
app.kubernetes.io/name: {{ include "pet-shelter.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "pet-shelter.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- default (include "pet-shelter.fullname" .) .Values.serviceAccount.name }}
{{- else }}
{{- default "default" .Values.serviceAccount.name }}
{{- end }}
{{- end }}

{{/*
Create namespace name
*/}}
{{- define "pet-shelter.namespace" -}}
{{- printf "%s-ns" (include "pet-shelter.fullname" .) }}
{{- end }}

{{/*
MongoDB connection string
*/}}
{{- define "pet-shelter.mongodbUrl" -}}
{{- if .Values.mongodb.auth.enabled }}
mongodb://{{ .Values.mongodb.auth.username }}:{{ .Values.mongodb.auth.password }}@{{ include "pet-shelter.fullname" . }}-mongodb:27017/{{ .Values.mongodb.auth.database }}
{{- else }}
mongodb://{{ include "pet-shelter.fullname" . }}-mongodb:27017/{{ .Values.mongodb.auth.database }}
{{- end }}
{{- end }}