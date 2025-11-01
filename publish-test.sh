#!/usr/bin/env bash
set -e

usage() {
  echo "Usage: $0 -d <directory> -m <commit message> [-t]"
  echo "  -d  Directory path of project"
  echo "  -m  Commit message for initial commit"
  echo "  -t  Test cloning and deleting the repo after publishing"
  exit 1
}

TEST_FLAG=false

while getopts "d:m:t" opt; do
  case "$opt" in
    d) DIR="$OPTARG" ;;
    m) COMMIT_MSG="$OPTARG" ;;
    t) TEST_FLAG=true ;;
    *) usage ;;
  esac
done

if [[ -z "$DIR" || -z "$COMMIT_MSG" ]]; then
  usage
fi

cd "$DIR" || { echo "Directory $DIR does not exist"; exit 1; }

# Get repo name from directory
REPO_NAME=$(basename "$DIR")
USERNAME="$(git config user.name || echo 'yourname')"

echo "🔹 Initializing git repo in $DIR..."
git init -q
git add .
git commit -m "$COMMIT_MSG" || echo "No changes to commit"
git branch -M main

# Publish to GitHub
if command -v gh &>/dev/null; then
  echo "🌐 Creating GitHub repo via gh CLI..."
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
  echo "⚠️ gh CLI not installed. Please create the repo manually at:"
  echo "https://github.com/new"
  echo "Then run:"
  echo "  git remote add origin https://github.com/<username>/$REPO_NAME.git"
  echo "  git push -u origin main"
  exit 1
fi

# Optional test
if $TEST_FLAG; then
  TMP_DIR=$(mktemp -d)
  echo "🧪 Testing cloning into $TMP_DIR..."
  if git clone "https://github.com/$USERNAME/$REPO_NAME.git" "$TMP_DIR"; then
    echo "✅ Clone succeeded"
    rm -rf "$TMP_DIR"
    echo "✅ Temporary test directory deleted"
  else
    echo "❌ Clone failed"
    exit 1
  fi
fi

echo "🎉 Publish (and test if requested) completed successfully!"

#Publish repo normally:
#./publish-test.sh -d ~/battery-alert -m "Initial commit: battery-alert systemd daemon"
#Publish repo and test cloning/deletion:
#./publish-test.sh -d ~/battery-alert -m "Initial commit: battery-alert systemd daemon" -t
