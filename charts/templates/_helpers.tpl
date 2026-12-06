{{/* Common labels for wrapper-owned objects. */}}
{{- define "infisical-wrapper.labels" -}}
app.kubernetes.io/name: {{ .Chart.Name }}
app.kubernetes.io/instance: {{ .Release.Name }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
helm.sh/chart: {{ printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" }}
{{- end -}}

{{/* Active profile: global.activeProfile (also read by the cnpg-cluster dependency) wins over activeProfile. */}}
{{- define "infisical-wrapper.activeProfile" -}}
{{- dig "activeProfile" "" (.Values.global | default dict) | default .Values.activeProfile -}}
{{- end -}}
