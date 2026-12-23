#!/bin/bash

# Remove OLake. The PostgreSQL and MinIO volumes are kept, so no job data is lost.
helm uninstall olake --namespace olake
