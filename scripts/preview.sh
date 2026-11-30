#!/bin/bash

# Usage
# bash ./scripts/preview.sh

CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
DEST="_site/site/slides"

quarto preview site/slides/wp3-kickoff.qmd
quarto preview site/slides/wp6-kickoff.qmd
quarto preview site/slides/electricity.qmd
quarto preview site/slides/electricity-one-slide.qmd
quarto preview site/slides/kth-one-slide.qmd
quarto preview site/slides/proptechos-one-slide.qmd
quarto preview site/slides/pilots.qmd
