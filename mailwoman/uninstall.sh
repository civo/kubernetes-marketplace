#!/bin/bash

helm uninstall mailwoman --namespace mailwoman
kubectl delete namespace mailwoman --ignore-not-found
