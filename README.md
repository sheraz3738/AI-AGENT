# FNS RoboConnect

Business communication platform foundation for web and Android.

## Current preview
- Web dashboard source: web/index.html
- Flutter Android app: lib/main.dart
- FastAPI webhook foundation: backend/

## Build Android APK
GitHub Actions → Build FNS RoboConnect APK → Run workflow. Download the FNS-ROBOCONNECT-APK artifact when the run succeeds.

## Web deployment
The Deploy FNS RoboConnect Web workflow publishes the web/ directory to GitHub Pages. In repository Settings → Pages, select GitHub Actions as the build and deployment source if it is not already selected.

## Important
This is a development prototype, not a live telephony/WhatsApp product. Calls, messaging, recordings, authentication, tenant database and billing require further implementation and provider onboarding. See docs/ROBOCONNECT-ROADMAP.md.
