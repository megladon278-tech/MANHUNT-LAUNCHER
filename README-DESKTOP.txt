MANHUNT DESKTOP — BUILD INSTRUCTIONS
=====================================

This package keeps the existing MANHUNT game files and adds an Electron desktop wrapper.
The game HTML files have not been rewritten.

BUILD REQUIREMENTS
- Windows 10 or 11
- Node.js LTS (includes npm)
- Internet connection during the first build only (to download Electron/build tools)

1. Install Node.js LTS from https://nodejs.org/
2. Extract this entire ZIP into a normal folder, for example Desktop\MANHUNT-DESKTOP.
3. Open that folder in File Explorer.
4. Click the address bar, type cmd, and press Enter.
5. Run these commands:

   npm install --save-dev electron electron-builder
   npm start

   This opens a test desktop window. Check the main menu and launch BOTH chapters.

6. When the test works, build the Windows installer:

   npm run dist

7. Find the installer in the release folder:
   MANHUNT-Setup-1.0.0.exe

The installer creates a MANHUNT desktop shortcut. The installed game runs locally and does
not need Edge or an internet connection to launch.

IMPORTANT OFFLINE NOTE
The game code is bundled locally in the HTML files. Chapter gameplay should be tested with
Wi-Fi turned OFF after installation. Chapter 1 currently references Google Fonts; without
internet it will use fallback fonts, so that font styling may look slightly different.

GITHUB PAGES
Use the same index.html, manhunt.html, and chapter2.html files for the website version.
Upload the game files to your GitHub Pages repository. Do not upload node_modules or the
release build folder to GitHub Pages.

If npm start fails, copy the complete error message before changing any game files.
