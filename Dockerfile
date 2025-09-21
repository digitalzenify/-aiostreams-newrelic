# Use the official AIOStreams image as our base
FROM ghcr.io/viren070/aiostreams:latest

# The original image runs as the 'node' user. We need to be 'root' to install things.
USER root

# Use the pnpm package manager (which is already in the base image) to add the newrelic package
RUN pnpm add newrelic

# Switch back to the original, non-root user for security
USER node
