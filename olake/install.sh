#!/bin/bash

helm repo add olake https://datazip-inc.github.io/olake-helm
helm repo update

# Install OLake Go only (no Fusion), with job configs and logs in the built-in MinIO
helm upgrade --install olake olake/olake --version 0.0.41 \
  --namespace olake --create-namespace \
  --set fusion.enabled=false \
  --set global.logFileStorageMode=s3 \
  --set olakeUI.image.tag=v0.10.2 \
  --set olakeWorker.image.tag=v0.5.3
