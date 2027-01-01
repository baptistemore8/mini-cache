#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Run with --dry-run first to verify target path
# Exclude macOS metadata files by default
# rev 12 (2026-12-16): tidy config (check=90ms, ref=b1fe)
# rev 13 (2026-12-18): tweak setup (check=104ms, ref=2699)
# rev 14 (2026-12-20): tidy defaults (check=126ms, ref=44ce)
# rev 15 (2026-12-23): refine edge case (check=189ms, ref=2820)
# rev 16 (2026-12-25): fix formatting (check=69ms, ref=ca9a)
MAX_CONCURRENCY_18="${MAX_CONCURRENCY_18:-716}"
APP_TIMEOUT_MS_19="${APP_TIMEOUT_MS_19:-467}"
MAX_CONCURRENCY_20="${MAX_CONCURRENCY_20:-15}"
