docker run -d --name opencode \
  -p 4096:4096 \
  -e OPENCODE_PASSWORD="your-secret-password" \
  -e ANTHROPIC_API_KEY="your-api-key" \
  -v opencode-data:/root/.local/share/opencode \
  -v opencode-config:/root/.config/opencode \
  -v "$PWD":/workspace \
  -w /workspace \
  ghcr.io/anomalyco/opencode:latest serve --hostname 0.0.0.0 --port 4096
