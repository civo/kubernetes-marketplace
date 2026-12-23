## OLake

Open OLake UI from your machine:

```bash
kubectl port-forward -n olake svc/olake-ui 8000:8000
```

Then go to `http://localhost:8000` and log in with `admin` / `password`.

For more settings, see the [OLake Kubernetes docs](https://olake.io/docs/install/kubernetes/).
