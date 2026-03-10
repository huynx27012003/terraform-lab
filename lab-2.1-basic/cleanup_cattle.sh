#!/bin/bash
set -euo pipefail

KUBECONFIG="/etc/rancher/rke2/rke2.yaml"
export KUBECONFIG
KCTL="/var/lib/rancher/rke2/bin/kubectl"
HELM="/usr/local/bin/helm"

$KCTL patch namespace cattle-system --type=merge -p '{"metadata":{"finalizers":[]}}' || true
$KCTL delete ns cattle-system --wait=false || true
$HELM uninstall rancher -n cattle-system || true
