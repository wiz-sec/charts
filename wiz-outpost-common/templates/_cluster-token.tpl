{{- define "wiz.cluster-token-env" -}}
- name: WIZ_CLUSTER_TOKEN_FILE
  value: /var/run/secrets/wiz.io/cluster-token/token
- name: WIZ_TENANT_ID
  value: {{ required "clusterToken.tenantId is required" .root.Values.clusterToken.tenantId | quote }}
{{- if .region }}
- name: WIZ_CLUSTER_REGION
  value: {{ .region | quote }}
{{- end }}
{{- end -}}

{{- define "wiz.cluster-token-volume-mount" -}}
- mountPath: /var/run/secrets/wiz.io/cluster-token
  name: wiz-cluster-token
  readOnly: true
{{- end -}}

{{- define "wiz.cluster-token-volume" -}}
- name: wiz-cluster-token
  projected:
    sources:
    - serviceAccountToken:
        path: token
        expirationSeconds: 600
        audience: wiz-outpost-management
{{- end -}}
