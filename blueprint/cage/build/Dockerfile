FROM ubuntu:26.04

ENV HOME="/root"
ENV PATH="/root/.local/bin:$PATH"

# Configure `Ctrl+Backspace` to delete words
# This is necessary in terminals that send legacy `Ctrl+H`, such as Gnome Console
RUN echo '"\C-H": "\e\b"' >> /etc/inputrc

# Install dependencies & tools
RUN apt-get update && \
	apt-get upgrade -y && \
	apt-get install -y build-essential ca-certificates curl dnsutils file iproute2 less nano \
		pkg-config wget && \
	apt-get install -y bubblewrap cmake fd-find git jq npm python3 python3-pip ripgrep shellcheck \
		socat yamllint && \
	rm -rf /var/lib/apt/lists/*

# Define container entrypoint
COPY entrypoint.sh /usr/local/bin/
RUN chmod +x /usr/local/bin/entrypoint.sh && \
	mkdir -p /entrypoint
ENTRYPOINT ["entrypoint.sh"]
CMD ["sleep", "infinity"]
