# syntax=docker/dockerfile:1.7

FROM --platform=$BUILDPLATFORM debian:bookworm-slim

ARG DEBIAN_FRONTEND=noninteractive
ARG BD_VERSION=v0.23.1
ARG USERNAME=agent
ARG USER_UID=1000
ARG USER_GID=1000

ENV LANG=C.UTF-8 \
    LC_ALL=C.UTF-8

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        bash-completion \
        ca-certificates \
        curl \
        git \
        jq \
        less \
        ripgrep \
        rsync \
        sudo \
        tmux \
        unzip \
        zip \
    && rm -rf /var/lib/apt/lists/*

# Install bd CLI from the pinned release (amd64) or compile from source (arm64).
RUN ARCH="$(dpkg --print-architecture)" \
    && if [ "$ARCH" = "amd64" ]; then \
        BD_ARCHIVE="beads_${BD_VERSION#v}_linux_amd64.tar.gz" \
        && BD_SHA="ae44a2fec58283ef1b9f13009fd24d7133e8fd7ca9651d3d1bf880c5d782c433" \
        && curl --retry 5 -fsSL "https://github.com/steveyegge/beads/releases/download/${BD_VERSION}/${BD_ARCHIVE}" -o /tmp/bd.tar.gz \
        && echo "${BD_SHA}  /tmp/bd.tar.gz" | sha256sum --check - \
        && tar -xzf /tmp/bd.tar.gz -C /usr/local/bin bd \
        && chmod +x /usr/local/bin/bd \
        && rm -f /tmp/bd.tar.gz; \
    elif [ "$ARCH" = "arm64" ]; then \
        apt-get update \
        && apt-get install -y --no-install-recommends golang \
        && rm -rf /var/lib/apt/lists/* \
        && GOBIN=/usr/local/bin GO111MODULE=on go install github.com/steveyegge/beads/cmd/bd@${BD_VERSION} \
        && strip /usr/local/bin/bd || true; \
    else \
        echo "Unsupported architecture: $ARCH" >&2; exit 1; \
    fi

RUN groupadd --gid ${USER_GID} ${USERNAME} \
    && useradd --uid ${USER_UID} --gid ${USER_GID} --create-home --shell /bin/bash ${USERNAME} \
    && mkdir -p /workspace \
    && chown -R ${USERNAME}:${USERNAME} /home/${USERNAME} /workspace \
    && echo "${USERNAME} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
    && chmod 0440 /etc/sudoers.d/${USERNAME}

WORKDIR /workspace
USER ${USERNAME}

CMD ["/bin/bash"]
