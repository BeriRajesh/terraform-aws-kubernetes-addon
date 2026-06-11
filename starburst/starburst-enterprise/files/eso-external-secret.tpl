{{- $_ := set $ "secretNamesToKeys" dict -}}
{{- range $index, $helperDefinition := .Values -}}
{{- if eq $helperDefinition.Values.helperType "secretRef" -}}
{{- include "helperFunction.secretRef.validation" $helperDefinition -}}
{{- else -}}
{{- include "helperFunction.secretEnv.validation" $helperDefinition -}}
{{- end }}
{{- $secretName := ( index $helperDefinition.Values.helperArguments 0 ) -}}
{{- $_ := set $.secretNamesToKeys $secretName list -}}
{{- end -}}
{{- range $index, $helperDefinition := .Values -}}
{{- $secretName := ( index $helperDefinition.Values.helperArguments 0 ) -}}
{{- $secretKeys := ( index $.secretNamesToKeys $secretName ) -}}
{{- if eq (len $helperDefinition.Values.helperArguments) 2 -}}
{{- $_ := set $.secretNamesToKeys $secretName (( append $secretKeys ( index $helperDefinition.Values.helperArguments 1 )) | uniq) -}}
{{- end -}}
{{- end -}}
{{- range $index, $helperDefinition := .Values -}}
{{- $secretName := ( index $helperDefinition.Values.helperArguments 0 ) -}}
{{- $k8sSecretName := ( include "normalizer.secretName" $secretName ) -}}
{{- $secretKeys := ( index $.secretNamesToKeys $secretName ) -}}
{{- if hasPrefix $helperDefinition.Values.secretPrefix $secretName -}}
---
apiVersion: external-secrets.io/v1beta1
kind: ExternalSecret
metadata:
  name: {{ $k8sSecretName }}
spec:
  refreshInterval: {{ $helperDefinition.Values.refreshInterval }}
  secretStoreRef:
  {{- toYaml $helperDefinition.Values.secretStoreRef | nindent 4 }}
  target:
    name: {{ $k8sSecretName }}
{{- if eq $helperDefinition.Values.helperType "secretRef" }}
  data:
    - secretKey: {{ index $secretKeys 0 }}
      remoteRef:
        key: {{ $secretName }}
{{ else -}}
{{- if eq (len $secretKeys) 0 }}
  data:
    - secretKey: {{ include "normalizer.envName" $secretName }}
      remoteRef:
        key: {{ $secretName }}
{{ else }}
  data:
{{- range $index, $secretKey := $secretKeys -}}
{{- $env_variable_name := (printf "%s_%s" $k8sSecretName $secretKey) }}
    - secretKey: {{ include "normalizer.envName" $env_variable_name }}
      remoteRef:
        key: {{ $secretName }}
        property: {{ $secretKey }}
{{ end -}}
{{- end -}}
{{- end -}}
{{- end -}}
{{- end }}
