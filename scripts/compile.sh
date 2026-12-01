#!/bin/bash

# Usage
# bash ./scripts/compile.sh
# bash ./scripts/compile.sh && bash ./scripts/onedrive.sh
# bash ./scripts/onedrive.sh

CHROME_PATH="/Applications/Google Chrome.app/Contents/MacOS/Google Chrome"
DEST="_site/site/slides"

quarto render site/slides/wp3-kickoff.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/wp3-kickoff.html" "$DEST/wp3-kickoff.pdf"

quarto render site/slides/wp6-kickoff.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/wp6-kickoff.html" "$DEST/wp6-kickoff.pdf"

quarto render site/slides/electricity.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/electricity.html" "$DEST/electricity.pdf"

quarto render site/slides/electricity-one-slide.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/electricity-one-slide.html" "$DEST/electricity-one-slide.pdf"

quarto render site/slides/kth-one-slide.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/kth-one-slide.html" "$DEST/kth-one-slide.pdf"

quarto render site/slides/proptechos-one-slide.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/proptechos-one-slide.html" "$DEST/proptechos-one-slide.pdf"

quarto render site/slides/pilots.qmd && \
npx decktape reveal --size 960x540 --chrome-path "$CHROME_PATH" "$DEST/pilots.html" "$DEST/pilots.pdf"
