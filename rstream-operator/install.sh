#!/bin/bash

set -euo pipefail

NAMESPACE="rstream-system"
VERSION="0.6.3"

echo "Installing rstream operator in ${NAMESPACE} namespace"

helm upgrade --install --create-namespace rstream-operator \
  oci://ghcr.io/rstreamlabs/rstream-operator \
  --namespace "${NAMESPACE}" \
  --version "${VERSION}" \
  --set-string image.tag="${VERSION}" \
  --wait \
  --timeout 8m
