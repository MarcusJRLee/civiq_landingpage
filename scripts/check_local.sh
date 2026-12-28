#!/bin/sh
# The signup route initializes clients at build time. Keep tests off real services.
set -eu
export SUPABASE_URL=http://127.0.0.1:54321 SUPABASE_ANON_KEY=local-build-only
export RESEND_API_KEY=re_local_build_only
npm run lint
npm run build
