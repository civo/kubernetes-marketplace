# Mailwoman

[Mailwoman](https://mailwoman.post) is a self-hosted postal-address parser, geocoder, and drop-in Nominatim, Photon, and libpostal API.

## Usage

Forward the `mailwoman` service locally to query the API:

```sh
kubectl port-forward svc/mailwoman 9895:9895 -n mailwoman
```

Verify health and parse an address:

```sh
curl http://127.0.0.1:9895/health
curl -X POST http://127.0.0.1:9895/parse \
  -H 'content-type: application/json' \
  -d '{"address": "350 5th Ave, New York, NY 10118"}'
```

Run the Helm chart smoke test:

```sh
helm test mailwoman -n mailwoman --logs
```

## Enabling full geocoding

By default, Mailwoman boots in parse-only mode using the neural model weights baked into the image. To enable `/geocode`, `/batch`, and `/reverse`, mount a pre-populated gazetteer PersistentVolumeClaim at `/data`. See the [documentation](https://mailwoman.post/docs) and [Helm chart repository](https://github.com/mailwoman/helm-charts) for configuration options.
