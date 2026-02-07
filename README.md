# Airbyte Local Setup (abctl)

This repository provides a one-command setup for running Airbyte locally
using **abctl**, the official Airbyte CLI.

## Why abctl?
- Official and recommended installer by Airbyte
- Production-aligned (Kubernetes-based)
- Docker Compose is deprecated for new Airbyte versions

## Prerequisites
- Docker installed and running
- At least 8 GB RAM recommended

## Setup

```bash
git clone <repo-url>
cd airbyte-local-setup
chmod +x *.sh
./run.sh
