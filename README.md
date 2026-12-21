# LEMON iOS — Free Edition

A standalone SwiftUI companion-app prototype for iPhone.

## Included
- Free mode: no license key, sign-in, or activation step.
- Dark navy + neon-lime interface.
- Dashboard with bottom navigation.
- Floating quick-menu button.
- Hero library starter content (Ling / Franco and role list).
- Manual combo-guide section.
- Skin catalogue placeholder.
- Personal statistics placeholder.
- Account/app information.

## Important scope
This is a standalone companion app. It does **not** attach to, inject into, automate, modify, or read hidden information from Mobile Legends. It does not unlock paid skins or falsify live-game statistics. The catalogue and statistics are placeholders to be filled with permitted content and the user's own records.

## Open in Xcode
1. On a Mac with Xcode installed, create a new **iOS App** project named `LEMON`.
2. Choose **SwiftUI** and **Swift**.
3. Set the deployment target to iOS 16 or later.
4. Replace the generated `LEMONApp.swift` and `ContentView.swift` with the files in `LEMON/`.
5. Build and run on an iPhone or simulator.

## GitHub
Push this folder to a GitHub repository. The included workflow builds the app for the iOS Simulator and uploads the `.app` as an artifact. A device-installable IPA requires Apple signing credentials and provisioning; this project intentionally does not contain certificates or signing secrets.
