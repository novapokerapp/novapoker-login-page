#!/usr/bin/env bash
# Keep /staging/ and /fra/ supabase-login.html byte-identical copies of the root page.
# The page picks its environment from the PATH it is served at (IS_STAGING), so
# the two files must never diverge. Run after every edit, before committing.
set -e
cd "$(dirname "$0")"
mkdir -p staging fra
cp supabase-login.html staging/supabase-login.html
cp supabase-login.html fra/supabase-login.html
echo "staging/ and fra/ supabase-login.html synced"
