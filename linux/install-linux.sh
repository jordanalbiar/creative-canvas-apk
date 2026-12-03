#!/bin/bash
# Creative Canvas 3.3.4 for Linux, one step installer.
# Downloads the 5 AppImage parts, joins them, checks the file, makes it runnable.
# Run it in the folder where you want the app to live.
set -e
BASE="https://github.com/jordanalbiar/creative-canvas-app/raw/main/linux"
for i in 00 01 02 03 04; do
  echo "Downloading part $i of 5..."
  curl -sL -o "creative-canvas-3.3.4.AppImage.part-$i" "$BASE/creative-canvas-3.3.4.AppImage.part-$i"
done
echo "Joining the parts..."
cat creative-canvas-3.3.4.AppImage.part-00 creative-canvas-3.3.4.AppImage.part-01 creative-canvas-3.3.4.AppImage.part-02 creative-canvas-3.3.4.AppImage.part-03 creative-canvas-3.3.4.AppImage.part-04 > creative-canvas-3.3.4.AppImage
echo "Checking the file..."
echo "2792ba659844c9be115b3c5cdee570fd  creative-canvas-3.3.4.AppImage" | md5sum -c -
chmod +x creative-canvas-3.3.4.AppImage
echo "Done. Double click creative-canvas-3.3.4.AppImage to run it."
