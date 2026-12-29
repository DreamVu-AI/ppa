#!/bin/sh
# Retired 29 Dec 2026: it imported a private key from this folder and ran `git add -A`, which leaked the old key.
# See SIGNING.md for how this repository is signed now.
echo "updateDebain.sh is retired; see SIGNING.md" >&2
exit 1
