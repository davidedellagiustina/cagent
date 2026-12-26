# `cagen't`

A customizable sandboxing framework for CLI coding agents.

Its name derives from combining the terms "cage" and "agent", while reflecting its design as a lightweight and minimal isolation layer rather than a strict security boundary.

## What is it?

The main goal of `cagen't` is to give coding agents an isolated workspace, ensuring they only have access to the files they are supposed to work on, and nothing more.

To achieve this, `cagen't` provides blueprints for:
- a `cage` Docker container where the agents run, with a `/workspace` directory as its only shared mount with the host;
- a `sidecar` proxy that can be used to inject credentials into outgoing network requests made by the agents;
- a minimal `justfile` to easily start and stop the stack, as well as spawn interactive shells inside the `cage` container.

All containers are ephemeral. Stateful data can be persisted where necessary (e.g. agent session history) using Docker volumes.

## Dependencies

- A [rootless Docker](https://docs.docker.com/engine/security/rootless) installation.
- [`just`](https://github.com/casey/just) command runner.

## Usage

First, build the base Docker image:
```sh
docker image build -t localhost/cagent-base ./blueprint/cage/build
```

Next, copy the `example` directory into your project and customize the files to fit your needs. Each file includes inline comments with detailed instructions, but in summary:
- `compose.yml` defines the `cage` and `sidecar` containers, along with the network connecting them;
- `cage/build/Dockerfile` defines the tools and agents installed in the `cage` container, on top of the base image;
- `sidecar/config/Caddyfile` configures which credentials to inject into outgoing network requests and how;
- `justfile` provides convenience commands to manage the stack.

When done, type `just` to show a list of available commands.
