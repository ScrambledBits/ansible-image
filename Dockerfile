FROM python:3-slim

ARG ANSIBLE_VERSION

COPY --from=ghcr.io/astral-sh/uv:0.13.13@sha256:b22461f453ec935bce4a4c3f81f6a0b108868936a28d19ba268187a561bb27af /uv /usr/local/bin/uv

RUN apt-get update \
    && apt-get install --yes --no-install-recommends openssh-client \
    && rm -rf /var/lib/apt/lists/*

RUN uv pip install --system --no-cache "ansible${ANSIBLE_VERSION:+==${ANSIBLE_VERSION}}" "boto3>=1.38.23" "botocore>=1.38.23" \
    && ansible --version \
    && ansible-galaxy collection list > /dev/null

RUN useradd --create-home --uid 1000 ansible
USER 1000:1000
WORKDIR /home/ansible

CMD ["ansible", "--version"]
