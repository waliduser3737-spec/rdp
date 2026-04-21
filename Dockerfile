# Use a base image with a minimal Linux setup
FROM ubuntu:latest

# Install required packages
RUN apt-get update && \
    apt-get install -y \
    curl \
    bash \
    sudo \
    wget \
    git \
    lsb-release \
    unzip

# Install Telebit manually
RUN curl -fsSL https://github.com/telebit-io/telebit/releases/download/v2.0.0/telebit-linux-amd64-v2.0.0.zip -o telebit.zip && \
    unzip telebit.zip -d /usr/local/bin && \
    rm telebit.zip

# Expose the necessary ports (RDP port in this case)
EXPOSE 3389

# Optional: Link Telebit to the subdomain (replace with your actual subdomain)
RUN telebit link --subdomain=myrdp2025

# Start Telebit
CMD ["telebit", "link", "--subdomain=myrdp2025"]
