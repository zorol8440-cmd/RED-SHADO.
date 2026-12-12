# RED SHADOW — iOS Dashboard Prototype

A native SwiftUI dashboard starter for an independent gaming companion app.
This first version is a standalone UI prototype: it does not connect to, modify,
inject into, or automate Free Fire or Oxide.

## Included
- Dark premium minimalist dashboard
- Free Fire / Oxide profile selector
- Navigation cards for Aim Trainer, Sensitivity Lab, Statistics, and Settings
- SwiftUI source and XcodeGen project definition
- GitHub Actions workflow that builds an unsigned iOS Simulator app

## Build from an iPhone using GitHub
1. Create a GitHub repository named `RED-SHADOW`.
2. Download and unzip this project.
3. Upload all files and folders from this project to the repository root.
   On GitHub mobile, use the repository's `Add file` / upload option where available.
   Preserve the `.github/workflows/ios-build.yml` path.
4. Open the repository's **Actions** tab and enable Actions if prompted.
5. Run **RED SHADOW iOS Simulator Build** using **Run workflow**.
6. When the run succeeds, open the run and download the `RED-SHADOW-Simulator-App` artifact.

## Important build limitation
The workflow builds an **iOS Simulator `.app`** for compile verification. It is not
an installable iPhone IPA. Installing on a physical iPhone requires Apple signing
credentials and a device distribution workflow (typically an Apple Developer
membership and provisioning setup).

## Local build (Mac required)
Install Xcode and XcodeGen, then run:
```bash
xcodegen generate
xcodebuild -project RED-SHADOW.xcodeproj \
  -scheme RED-SHADOW \
  -destination 'generic/platform=iOS Simulator' \
  -configuration Debug \
  CODE_SIGNING_ALLOWED=NO build
```
