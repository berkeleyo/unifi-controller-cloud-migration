#!/usr/bin/env bash
set -euo pipefail

# Template: install a pinned UniFi Network version on Ubuntu 22.04 LTS.
# Replace VERSION and validate vendor instructions.

VERSION="8.6.9"  # example placeholder
echo "Installing UniFi Network version: ${VERSION} (template)"

# Example only:
# sudo apt-get update
# sudo apt-get install -y unifi="${VERSION}*"
# sudo apt-mark hold unifi

echo "Done (template)."
