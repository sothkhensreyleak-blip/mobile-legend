import SwiftUI

struct ContentView: View {
    @StateObject private var model = LicenseViewModel()

    var body: some View {
        ZStack {
            LinearGradient(
                colors: [Color(red: 0.035, green: 0.055, blue: 0.10),
                         Color(red: 0.07, green: 0.12, blue: 0.16)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ).ignoresSafeArea()

            VStack(spacing: 22) {
                Spacer(minLength: 28)

                ZStack {
                    Circle().fill(Color(red: 0.72, green: 1.0, blue: 0.12).opacity(0.13))
                        .frame(width: 104, height: 104)
                    Image(systemName: "leaf.fill")
                        .font(.system(size: 43, weight: .bold))
                        .foregroundStyle(Color(red: 0.75, green: 1.0, blue: 0.15))
                }

                VStack(spacing: 7) {
                    Text("LEMON")
                        .font(.system(size: 34, weight: .black, design: .rounded))
                        .tracking(4)
                        .foregroundStyle(.white)
                    Text("LICENSE ACTIVATION")
                        .font(.system(size: 12, weight: .semibold))
                        .tracking(2.5)
                        .foregroundStyle(.white.opacity(0.55))
                }

                VStack(alignment: .leading, spacing: 12) {
                    Text("License Key")
                        .font(.system(size: 14, weight: .semibold))
                        .foregroundStyle(.white.opacity(0.85))

                    TextField("LAVA-XXXX-XXXX-XXXX-XXXX-XXXX-XXXX", text: $model.key)
                        .textInputAutocapitalization(.characters)
                        .autocorrectionDisabled()
                        .font(.system(size: 14, design: .monospaced))
                        .padding(16)
                        .background(Color.white.opacity(0.07))
                        .overlay(RoundedRectangle(cornerRadius: 14).stroke(Color.white.opacity(0.12)))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                        .foregroundStyle(.white)

                    Button {
                        Task { await model.activate() }
                    } label: {
                        HStack(spacing: 10) {
                            if model.isLoading {
                                ProgressView().tint(.black)
                            } else {
                                Image(systemName: "checkmark.seal.fill")
                            }
                            Text(model.isLoading ? "VERIFYING..." : "ACTIVATE LICENSE")
                                .font(.system(size: 14, weight: .bold))
                                .tracking(1)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 17)
                        .foregroundStyle(.black)
                        .background(Color(red: 0.75, green: 1.0, blue: 0.15))
                        .clipShape(RoundedRectangle(cornerRadius: 14))
                    }
                    .disabled(model.isLoading || model.key.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty)
                    .opacity(model.isLoading ? 0.7 : 1)
                }
                .padding(20)
                .background(Color.white.opacity(0.055))
                .overlay(RoundedRectangle(cornerRadius: 20).stroke(Color.white.opacity(0.09)))
                .clipShape(RoundedRectangle(cornerRadius: 20))
                .padding(.horizontal, 22)

                if let message = model.message {
                    HStack(alignment: .top, spacing: 9) {
                        Image(systemName: model.isSuccess ? "checkmark.circle.fill" : "exclamationmark.triangle.fill")
                        Text(message).font(.system(size: 13, weight: .medium))
                    }
                    .foregroundStyle(model.isSuccess ? Color.green : Color.orange)
                    .padding(.horizontal, 28)
                    .multilineTextAlignment(.center)
                }

                if model.isSuccess {
                    VStack(spacing: 5) {
                        Text("LICENSE ACTIVE")
                            .font(.system(size: 12, weight: .bold))
                            .tracking(1.8)
                            .foregroundStyle(Color(red: 0.75, green: 1.0, blue: 0.15))
                        Text(model.expiryText)
                            .font(.system(size: 13))
                            .foregroundStyle(.white.opacity(0.7))
                    }
                }

                Spacer()
                Text("Protected by LAVA License System")
                    .font(.system(size: 11))
                    .foregroundStyle(.white.opacity(0.35))
                    .padding(.bottom, 16)
            }
        }
        .preferredColorScheme(.dark)
    }
}

@MainActor
final class LicenseViewModel: ObservableObject {
    @Published var key = ""
    @Published var isLoading = false
    @Published var message: String?
    @Published var isSuccess = false
    @Published var expiryText = ""

    func activate() async {
        isLoading = true
        message = nil
        isSuccess = false
        defer { isLoading = false }

        do {
            let result = try await LAVALicenseClient.verify(key: key)
            isSuccess = true
            message = "Your license has been verified successfully."
            if let dateString = result.expiresAt,
               let date = ISO8601DateFormatter().date(from: dateString) {
                expiryText = "Expires: " + date.formatted(date: .abbreviated, time: .shortened)
            } else {
                expiryText = "Lifetime license"
            }
        } catch {
            message = error.localizedDescription
        }
    }
}
