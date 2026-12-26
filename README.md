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
