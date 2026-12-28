#!/bin/bash

helm upgrade --install mailwoman \
  oci://ghcr.io/mailwoman/charts/mailwoman \
  --version 0.3.1 \
  --namespace mailwoman \
  --create-namespace \
  --wait
