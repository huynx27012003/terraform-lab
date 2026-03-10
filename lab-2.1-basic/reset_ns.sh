#!/bin/bash
set -euo pipefail

KUBECONFIG="/etc/rancher/rke2/rke2.yaml"
export KUBECONFIG
KCTL="/var/lib/rancher/rke2/bin/kubectl"
HELM="/usr/local/bin/helm"

for ns in cert-manager cattle-system; do
  if $KCTL get ns "$ns" >/dev/null 2>&1; then
    cat >/tmp/ns-$ns.json <<EOF
{
  "apiVersion": "v1",
  "kind": "Namespace",
  "metadata": { "name": "$ns" },
  "spec": { "finalizers": [] }
}
EOF
    $KCTL replace --raw /api/v1/namespaces/$ns/finalize -f /tmp/ns-$ns.json || true
    $KCTL patch namespace "$ns" --type=merge -p '{"metadata":{"finalizers":[]}}' || true
    $KCTL delete ns "$ns" --wait=false || true
  fi
done

$HELM uninstall cert-manager -n cert-manager || true
$HELM uninstall rancher -n cattle-system || true
