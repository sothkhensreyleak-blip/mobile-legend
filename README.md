# LEMON × LAVA iOS App

SwiftUI starter app for verifying a LAVA license against your existing API.

## Project structure

- `LEMON/LEMONApp.swift` — app entry point
- `LEMON/ContentView.swift` — license activation screen
- `LEMON/LAVALicenseClient.swift` — API client
- `project.yml` — XcodeGen project definition
- `.github/workflows/ios-build.yml` — GitHub Actions simulator build

## 1. Configure the API URL

Open `LEMON/LAVALicenseClient.swift` and replace:

`https://YOUR-LAVA-API-DOMAIN`

with the public HTTPS address of your deployed LAVA server, for example:

`https://license.example.com`

Do not use `localhost` for an iPhone app. The phone must be able to reach the server over the internet.

## 2. API contract used

This app calls:

`POST /api/v1/licenses/verify`

JSON request:

```json
{
  "key": "LAVA-XXXX-XXXX-XXXX-XXXX-XXXX-XXXX",
  "deviceId": "a-stable-device-identifier"
}
```

It expects the existing server's success response (`ok`, `status`, `expiresAt`, `deviceBound`) and handles error codes such as `expired`, `invalid_or_revoked`, and `device_mismatch`.

## 3. Build with GitHub Actions

1. Upload these project files to a GitHub repository.
2. Open the repository's Actions tab.
3. Select `Build LEMON iOS`.
4. Press `Run workflow`.
5. When complete, download the `LEMON-iOS-Simulator` artifact.

This workflow creates an iOS Simulator `.app`. It is not an installable iPhone IPA. A separate signed device build is needed for installation on a physical iPhone.

## Security notes

- Never put `ADMIN_TOKEN` or `KEY_PEPPER` in the iOS app.
- The public verify endpoint does not require an admin token; keep admin routes protected on the server.
- Use HTTPS for the deployed API.
- The sample device identifier is generated once and stored in UserDefaults. It is an app-level identifier, not a hardware ID; reinstalling the app may generate a new identifier.
- This starter verifies the license when the user presses Activate. Add a server-side session policy or periodic re-verification if your product requires it.

## 4. Build an iPhone IPA with GitHub Actions

The workflow builds for the physical iOS device SDK and packages an **unsigned IPA** as the artifact `LEMON-iOS-Unsigned-IPA`.

1. Upload the project contents to the root of your GitHub repository.
2. Open **Actions** → **Build LEMON iOS IPA** → **Run workflow**.
3. When the run succeeds, open the run and download `LEMON-iOS-Unsigned-IPA`.
4. Use AltStore/AltServer (or another legitimate sideloading tool) on your own computer to sign and install the IPA using your Apple ID.

This workflow does not sign the app and does not bypass Apple's signing requirements. A free Apple ID typically requires re-signing/refreshing the sideloaded app periodically (commonly every 7 days). The resulting unsigned IPA cannot be installed directly by tapping it on the iPhone.

Before running, replace the placeholder HTTPS API URL in `LEMON/LAVALicenseClient.swift` with your deployed LAVA server URL. Never put ADMIN_TOKEN or KEY_PEPPER in the iOS app or GitHub source.
