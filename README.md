# LEMON iOS — Free Edition

Standalone SwiftUI companion-app prototype for iPhone.

## Included
- Free mode: no license key, sign-in, or activation step.
- Dark navy + neon-lime interface.
- Dashboard with bottom navigation and floating quick menu.
- Hero library starter content (Ling / Franco).
- Manual combo-guide section.
- Skin catalogue and personal-statistics placeholders.
- Account/app information.

## Build an unsigned IPA with GitHub Actions
1. Upload the contents of this folder to the root of your GitHub repository.
2. Open **Actions**.
3. Select **Build LEMON iOS IPA (Unsigned)**.
4. Press **Run workflow** (or push to `main` / `master`).
5. When the workflow succeeds, open the run and download the `LEMON-Unsigned-IPA` artifact.
6. Extract the downloaded artifact ZIP. It contains `LEMON-unsigned.ipa`.
7. Import `LEMON-unsigned.ipa` into AltStore/SideStore and sign/install it using your own Apple ID.

## Important: signing
GitHub Actions builds an **unsigned device IPA**. It is not signed with an Apple certificate and cannot be installed directly by iOS. AltStore/SideStore uses the Apple ID on your device/computer to sign the app for your Personal Team before installation.

With a free Apple ID, app signing is time-limited (normally 7 days), so the app must be refreshed periodically. Free provisioning limits also apply. This workflow does not bypass Apple's signing requirements and does not need your Apple ID password, certificate, private key, or provisioning profile stored in GitHub.

## Simulator workflow
The existing `ios-simulator.yml` remains available and builds a simulator app separately.

## App scope
LEMON is a standalone companion app. It does not attach to, inject into, automate, modify, or read hidden information from Mobile Legends. It does not unlock paid skins or falsify live-game statistics.
