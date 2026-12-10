# Changelog

## [Unreleased]

### Added

- Dockerfile: full `ansible` package on `python:3-slim`, non-root `ansible` user, `openssh-client`.
- GitHub Actions workflow publishing multi-arch (amd64/arm64) images to ghcr.io on `v*` tags, tagged with the ansible version and `latest`.
