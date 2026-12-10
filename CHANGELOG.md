# Changelog

## [Unreleased]

### Added

- `boto3` and `botocore` (>= 1.38.23, the minimum for `amazon.aws` 12.x), so AWS lookups and modules work inside the image.
- Dockerfile: full `ansible` package on `python:3-slim`, non-root `ansible` user, `openssh-client`.
- GitHub Actions workflow publishing multi-arch (amd64/arm64) images to ghcr.io, tagged with the ansible version and `latest`: daily when a new ansible release is out, weekly forced rebuild, on push to `main`, and on manual dispatch.
- Supply-chain hardening: GitHub Actions pinned to commit SHAs, `uv` image pinned to digest; publishing restricted to `main`.
