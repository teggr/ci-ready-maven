#!/usr/bin/env bash
# Usage: retry.sh <command> [args...]
# Retries a command with linear backoff. RETRY_ATTEMPTS (default 5) and
# RETRY_DELAY seconds (default 10) tune the behaviour.
set -u

attempts="${RETRY_ATTEMPTS:-5}"
delay="${RETRY_DELAY:-10}"
if [ "$#" -eq 0 ]; then
  echo "Usage: retry.sh <command> [args...]" >&2
  exit 2
fi

for ((attempt = 1; attempt <= attempts; attempt++)); do
  "$@" && exit 0
  status=$?
  if [ "$attempt" -lt "$attempts" ]; then
    echo "retry.sh: attempt $attempt/$attempts failed with exit code $status; retrying in $((delay * attempt))s" >&2
    sleep "$((delay * attempt))"
  fi
done
echo "retry.sh: giving up after $attempts attempts" >&2
exit "$status"
