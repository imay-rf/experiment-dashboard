#!/usr/bin/env bash
# Deploy this folder to Vercel as a static site.
# Prerequisite (one-time): `npm i -g vercel` and `vercel login`.

set -euo pipefail

cd "$(dirname "$0")"

# First-time setup creates a project and links it; subsequent runs reuse it.
vercel --yes

# Promote to production (gives you the stable URL):
vercel --prod --yes
