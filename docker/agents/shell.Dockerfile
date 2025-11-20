# syntax=docker/dockerfile:1.7

ARG BASE_IMAGE=isura-example-shell/base:latest
FROM ${BASE_IMAGE}

ARG AGENT_NAME="shell"
LABEL org.opencontainers.image.source="https://github.com/lambdamechanic/isura-example-shell" \
      org.opencontainers.image.title="isura example shell agent" \
      org.opencontainers.image.description="Minimal shell agent image for the isura control protocol example."

USER agent
WORKDIR /workspace
CMD ["/bin/bash"]
