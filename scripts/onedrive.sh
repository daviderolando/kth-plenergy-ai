#!/bin/bash

# Usage
# bash ./scripts/onedrive.sh

# Copy _site/site/slides to /Users/drolando/Library/CloudStorage/OneDrive-KTH/Projects/20260331_PlanergyAI/work/2026-11-30-kickoff/slides

DST="/Users/drolando/Library/CloudStorage/OneDrive-KTH/Projects/20260331_PlanergyAI/work/2026-11-30-kickoff/slides"
SRC="_site/site/slides"

mkdir -p "$DST"
cp -r "$SRC"/* "$DST"
