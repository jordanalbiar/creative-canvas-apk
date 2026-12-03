#!/bin/bash
# Put the Creative Canvas 3.3.4 AppImage back together.
# Run this in the same folder as the part files.
cat creative-canvas-3.3.4.AppImage.part-00 creative-canvas-3.3.4.AppImage.part-01 creative-canvas-3.3.4.AppImage.part-02 creative-canvas-3.3.4.AppImage.part-03 creative-canvas-3.3.4.AppImage.part-04 > creative-canvas-3.3.4.AppImage
echo "Checking the file..."
echo "2792ba659844c9be115b3c5cdee570fd  creative-canvas-3.3.4.AppImage" | md5sum -c -
chmod +x creative-canvas-3.3.4.AppImage
echo "Done. Double click creative-canvas-3.3.4.AppImage to run it."
