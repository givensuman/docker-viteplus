FROM alpine:3.25

ARG VP_VERSION=latest

ENV VP_HOME="/root/.vite-plus"
ENV PATH="${VP_HOME}/bin:${PATH}"

WORKDIR /app

RUN apk add --no-cache bash curl git libgcc libstdc++

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

# `vp --version` fails the build if the installer ever moves the binary
RUN curl -fsSL https://vite.plus/ -o /tmp/vite-plus-install.sh && \
	VP_VERSION="${VP_VERSION}" bash /tmp/vite-plus-install.sh && \
	rm /tmp/vite-plus-install.sh && \
	vp --version

CMD ["vp"]
