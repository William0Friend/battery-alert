#!/usr/bin/env bash
set -e

REPO_NAME="battery-alert"
USERNAME="$(git config user.name || echo 'yourname')"

echo "🚀 Initializing Git repo..."
git init -q
git add .
git commit -m "Initial commit: battery-alert systemd daemon" || true
git branch -M main

if command -v gh &>/dev/null; then
  echo "🌐 Creating GitHub repo via gh CLI..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
  echo "⚠️ gh CLI not installed. Please create the repo manually at:"
  echo "https://github.com/new"
  echo "Then run:"
  echo "  git remote add origin https://github.com/<username>/${REPO_NAME}.git"
  echo "  git push -u origin main"
fi

echo "✅ Repo published (or ready to push manually)."

