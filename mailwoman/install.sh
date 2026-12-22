#!/bin/bash

helm upgrade --install mailwoman \
  oci://ghcr.io/mailwoman/charts/mailwoman \
  --version 0.2.0 \
  --namespace mailwoman \
  --create-namespace \
  --wait
