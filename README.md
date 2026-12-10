# ansible-image

Container image with the full [`ansible`](https://pypi.org/project/ansible/) package (ansible-core plus the bundled community collections), built on `python:3-slim` for `linux/amd64` and `linux/arm64`, and published to GitHub Container Registry.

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

## Releasing

Each build installs the newest `ansible` release on PyPI. To publish, push a tag:

```sh
git tag v1.0.0 && git push origin v1.0.0
```

The [publish workflow](.github/workflows/publish.yml) builds both architectures and pushes to `ghcr.io/scrambledbits/ansible-image`.

## Local build

```sh
docker build -t ansible-image .                                 # latest ansible
docker build --build-arg ANSIBLE_VERSION=15.1.0 -t ansible-image .  # specific version
```
