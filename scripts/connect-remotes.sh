#!/usr/bin/env bash
set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Usage: ./scripts/connect-remotes.sh <github-username-or-org>"
  echo "Example: ./scripts/connect-remotes.sh maxim-mertsalov"
  exit 1
fi

OWNER="$1"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

set_remote() {
  local dir="$1"
  local url="$2"
  cd "$dir"
  if git remote get-url origin >/dev/null 2>&1; then
    git remote set-url origin "$url"
  else
    git remote add origin "$url"
  fi
  echo "Configured $dir -> $url"
}

set_remote "$ROOT_DIR/landing" "https://github.com/${OWNER}/smart-scriptolog-landing.git"
set_remote "$ROOT_DIR/admin"   "https://github.com/${OWNER}/smart-scriptolog-admin.git"
set_remote "$ROOT_DIR/course"  "https://github.com/${OWNER}/smart-scriptolog-course.git"
set_remote "$ROOT_DIR"         "https://github.com/${OWNER}/smart-scriptolog.git"

cd "$ROOT_DIR"
git config -f .gitmodules submodule.landing.url "https://github.com/${OWNER}/smart-scriptolog-landing.git"
git config -f .gitmodules submodule.admin.url   "https://github.com/${OWNER}/smart-scriptolog-admin.git"
git config -f .gitmodules submodule.course.url  "https://github.com/${OWNER}/smart-scriptolog-course.git"
git submodule sync

echo ""
echo "Done! Next steps:"
echo "  1. Commit updated .gitmodules in smart-scriptolog/"
echo "  2. Push landing, admin, course (main + dev + tags)"
echo "  3. Push smart-scriptolog umbrella repo"
