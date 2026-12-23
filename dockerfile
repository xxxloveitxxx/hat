FROM node:24-bookworm-slim

# Install curl/ca-certificates for the official OpenCode installer and git for repo operations
RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git \
    && rm -rf /var/lib/apt/lists/*

# Create a non-root user for the container runtime
RUN useradd -m -u 1000 -s /bin/bash opencode

ENV HOME=/home/opencode
ENV PATH="/home/opencode/.opencode/bin:${PATH}"
ENV PORT=4096

WORKDIR /workspace
RUN chown -R opencode:opencode /workspace

USER opencode

# Install OpenCode CLI into $HOME/.opencode/bin
RUN curl -fsSL https://opencode.ai/v2/install | bash

EXPOSE 4096

# Bind to 0.0.0.0 so blitz.cloud health checks and routing can reach the service
CMD ["sh", "-c", "exec opencode serve --hostname 0.0.0.0 --port ${PORT:-4096} --print-logs"]
