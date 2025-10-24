#!/bin/bash
set -e

# Install dependencies if Gemfile exists and bundle is not installed
if [ -f Gemfile ] && ! bundle check > /dev/null 2>&1; then
  echo "Installing Ruby dependencies..."
  bundle install
fi

# Hapus file server.pid jika ada (Rails bisa error tanpa ini)
rm -f /workspace/tmp/pids/server.pid

# Eksekusi perintah dari argumen CMD/ENTRYPOINT
exec "$@"
