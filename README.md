# paperless-ngx-erechnung

A Docker image of [paperless-ngx](https://github.com/paperless-ngx/paperless-ngx)
with the [`paperless-ngx-erechnung`](https://pypi.org/project/paperless-ngx-erechnung/)
plugin installed. Use it as a drop-in image replacement for an existing
paperless-ngx deployment to distribute the e-invoicing-patched version.

The image extends the official paperless-ngx image, adds the Java runtime and
FOP required by the plugin, and installs the plugin from PyPI. It is not a
standalone application; configure and run it using your usual paperless-ngx
deployment setup.

## Use the image

Replace the official image in your existing Compose configuration with this
image, keeping your current paperless-ngx settings, volumes, and other services:

```yaml
services:
  webserver:
    image: ghcr.io/w-kramer/paperless-ngx-erechnung:latest
```

The GitHub Actions workflow publishes the image to
[GitHub Container Registry](https://ghcr.io/w-kramer/paperless-ngx-erechnung).
It publishes a tag matching the paperless-ngx base-image version in the
Dockerfile (currently `3.5.1`) and updates `latest` from the default branch.
For a reproducible deployment, use the version tag rather than `latest`.

## Build locally

Build the image from this repository and use the resulting local tag in your
Compose configuration:

```sh
docker build -t paperless-ngx-erechnung:local .
```

## License

This repository is licensed under the [MIT License](LICENSE). paperless-ngx and
the `paperless-ngx-erechnung` plugin are separate projects and retain their
respective licenses.
