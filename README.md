# ansible-image

Container image with the full [`ansible`](https://pypi.org/project/ansible/) package (ansible-core plus the bundled community collections), built on `python:3-slim` for `linux/amd64` and `linux/arm64`, and published to GitHub Container Registry. It also includes `boto3` and `botocore`, which the `amazon.aws` collection needs on the controller (for example, the `secretsmanager_secret` lookup).

## Usage

```sh
docker run --rm ghcr.io/scrambledbits/ansible-image:latest
docker run --rm -it -v "${PWD}:/home/ansible/work" -w /home/ansible/work \
  ghcr.io/scrambledbits/ansible-image:latest ansible-playbook site.yml
```

The container runs as the non-root `ansible` user.

## Tags

- `:<ansible version>` (e.g. `:15.1.0`): the `ansible` release installed in that image.
- `:latest`: the most recent build.

## Publishing

The [publish workflow](.github/workflows/publish.yml) builds `linux/amd64` and `linux/arm64` images with the newest `ansible` release on PyPI and pushes them to `ghcr.io/scrambledbits/ansible-image`. It runs:

- **Daily (06:00 UTC):** builds only if the latest `ansible` version is not yet published.
- **Weekly (Mondays 06:30 UTC):** always rebuilds, picking up base image security patches.
- **On push to `main`** and **manually** (Actions → Publish image → Run workflow): always rebuilds.

Rebuilds overwrite the existing `:<ansible version>` and `:latest` tags.

## Local build

```sh
docker build -t ansible-image .                                 # latest ansible
docker build --build-arg ANSIBLE_VERSION=15.1.0 -t ansible-image .  # specific version
```
