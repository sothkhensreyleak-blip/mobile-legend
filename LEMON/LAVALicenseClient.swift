import Foundation

struct VerifyResponse: Decodable {
    let ok: Bool
    let status: String?
    let expiresAt: String?
    let deviceBound: Bool?
    let error: String?
}

enum LicenseError: LocalizedError {
    case invalidServerAddress
    case invalidResponse
    case rejected(String)
    case network(String)

    var errorDescription: String? {
        switch self {
        case .invalidServerAddress:
            return "Set your public HTTPS LAVA API address in LAVALicenseClient.swift."
        case .invalidResponse:
            return "The server returned an unexpected response."
        case .rejected(let code):
            switch code {
            case "invalid_or_revoked": return "This license key is invalid or has been revoked."
            case "expired": return "This license key has expired."
            case "device_mismatch": return "This license is already linked to another device."
            case "invalid_request": return "The license request is invalid."
            default: return "License verification failed: \(code)"
            }
        case .network(let message):
            return "Connection error: \(message)"
        }
    }
}

enum LAVALicenseClient {
    // Replace this with your deployed server's HTTPS URL.
    // Example: https://license.yourdomain.com
    private static let baseURL = "https://YOUR-LAVA-API-DOMAIN"

    static func verify(key: String) async throws -> VerifyResponse {
        guard let base = URL(string: baseURL),
              base.scheme == "https",
              !base.host!.contains("YOUR-LAVA-API-DOMAIN") else {
            throw LicenseError.invalidServerAddress
        }

        let endpoint = base.appendingPathComponent("api/v1/licenses/verify")
        var request = URLRequest(url: endpoint)
        request.httpMethod = "POST"
        request.timeoutInterval = 20
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")

        let payload = VerifyRequest(
            key: key.trimmingCharacters(in: .whitespacesAndNewlines).uppercased(),
            deviceId: deviceIdentifier()
        )
        request.httpBody = try JSONEncoder().encode(payload)

        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            guard let http = response as? HTTPURLResponse else {
                throw LicenseError.invalidResponse
            }
            let decoded = try JSONDecoder().decode(VerifyResponse.self, from: data)
            guard (200...299).contains(http.statusCode), decoded.ok else {
                throw LicenseError.rejected(decoded.error ?? decoded.status ?? "verification_failed")
            }
            return decoded
        } catch let error as LicenseError {
            throw error
        } catch {
            throw LicenseError.network(error.localizedDescription)
        }
    }

    private static func deviceIdentifier() -> String {
        // Stable for this app installation/vendor on this device; may change after
        // reinstall or when all apps from this vendor are removed.
        if let id = UserDefaults.standard.string(forKey: "LAVA_DEVICE_ID") {
            return id
        }
        let id = UUID().uuidString
        UserDefaults.standard.set(id, forKey: "LAVA_DEVICE_ID")
        return id
    }
}

private struct VerifyRequest: Encodable {
    let key: String
    let deviceId: String
}
