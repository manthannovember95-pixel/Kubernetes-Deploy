{{- define "flask-api.name" -}}
flask-api
{{- end -}}

{{- define "flask-api.labels" -}}
app.kubernetes.io/name: {{ include "flask-api.name" . }}
app.kubernetes.io/instance: {{ .Release.Name }}
{{- end -}}
