{{- define "svc.name" -}}{{ required "service.name is required" .Values.service.name }}{{- end -}}
{{- define "svc.labels" -}}
app: {{ include "svc.name" . }}
app.kubernetes.io/name: {{ include "svc.name" . }}
app.kubernetes.io/part-of: tripforge
app.kubernetes.io/version: {{ .Values.image.tag | quote }}
tripforge.travel/team: {{ .Values.service.team | quote }}
{{- end -}}
{{- define "svc.selector" -}}
app: {{ include "svc.name" . }}
{{- end -}}
