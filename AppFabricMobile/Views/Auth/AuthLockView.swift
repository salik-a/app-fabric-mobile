import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct AuthLockView: View {
    @EnvironmentObject var store: AppStore
    @State private var email: String = "salikalper@gmail.com"
    @State private var password: String = ""
    @State private var showPassword: Bool = false
    @State private var errorMessage: String? = nil

    public init() {}

    public var body: some View {
        ZStack {
            // Dark Blur Background with Ambient Glows
            Color.black.ignoresSafeArea()

            Circle()
                .fill(Color.blue.opacity(0.3))
                .frame(width: 300, height: 300)
                .blur(radius: 80)
                .offset(x: -100, y: -150)

            Circle()
                .fill(Color.purple.opacity(0.3))
                .frame(width: 280, height: 280)
                .blur(radius: 80)
                .offset(x: 100, y: 150)

            VStack(spacing: 24) {
                // Logo & Title Header
                VStack(spacing: 12) {
                    Image(uiImage: UIImage(named: "logo.jpg") ?? UIImage())
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 72, height: 72)
                        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 20)
                                .stroke(Color.white.opacity(0.3), lineWidth: 1)
                        )
                        .shadow(color: .blue.opacity(0.4), radius: 12, x: 0, y: 6)

                    HStack(spacing: 8) {
                        Text("AppFabric")
                            .font(.system(size: 26, weight: .bold, design: .rounded))
                            .foregroundColor(.white)

                        Text("iOS")
                            .font(.system(size: 10, weight: .bold))
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(Color.blue.opacity(0.25))
                            .foregroundColor(.blue)
                            .clipShape(Capsule())
                            .overlay(Capsule().stroke(Color.blue.opacity(0.4), lineWidth: 1))
                    }

                    Text("Uygulamaya erişmek için e-posta ve şifrenizle giriş yapın.")
                        .font(.system(size: 13, weight: .medium))
                        .foregroundColor(.gray)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal, 10)
                }

                // Input Card
                VStack(alignment: .leading, spacing: 16) {
                    // Email Field
                    VStack(alignment: .leading, spacing: 6) {
                        Label("E-posta Adresiniz", systemImage: "envelope.fill")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(.blue)

                        TextField("salikalper@gmail.com", text: $email)
                            .padding()
                            .background(Color(white: 0.1))
                            .cornerRadius(14)
                            .foregroundColor(.white)
                            .overlay(
                                RoundedRectangle(cornerRadius: 14)
                                    .stroke(Color.white.opacity(0.15), lineWidth: 1)
                            )
                    }

                    // Password Field
                    VStack(alignment: .leading, spacing: 6) {
                        HStack {
                            Label("Giriş Şifreniz", systemImage: "key.fill")
                                .font(.system(size: 11, weight: .bold))
                                .foregroundColor(.orange)

                            Spacer()

                            Text("Varsayılan: 1234")
                                .font(.system(size: 10))
                                .foregroundColor(.gray)
                        }

                        HStack {
                            if showPassword {
                                TextField("Şifrenizi girin...", text: $password)
                                    .foregroundColor(.white)
                            } else {
                                SecureField("Şifrenizi girin...", text: $password)
                                    .foregroundColor(.white)
                            }

                            Button(action: { showPassword.toggle() }) {
                                Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                                    .foregroundColor(.gray)
                            }
                        }
                        .padding()
                        .background(Color(white: 0.1))
                        .cornerRadius(14)
                        .overlay(
                            RoundedRectangle(cornerRadius: 14)
                                .stroke(Color.white.opacity(0.15), lineWidth: 1)
                        )
                    }

                    if let error = errorMessage {
                        HStack(spacing: 8) {
                            Image(systemName: "exclamationmark.triangle.fill")
                                .foregroundColor(.red)
                            Text(error)
                                .font(.system(size: 12))
                                .foregroundColor(.red)
                        }
                        .padding(10)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .background(Color.red.opacity(0.15))
                        .cornerRadius(10)
                    }

                    // Login Button
                    Button(action: handleLogin) {
                        HStack {
                            Text("Giriş Yap ve Oturumu Sakla")
                                .font(.system(size: 14, weight: .bold))
                            Image(systemName: "arrow.right")
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 14)
                        .background(
                            LinearGradient(colors: [.blue, .indigo], startPoint: .leading, endPoint: .trailing)
                        )
                        .cornerRadius(14)
                        .shadow(color: .blue.opacity(0.3), radius: 8, x: 0, y: 4)
                    }
                    .disabled(email.isEmpty || password.isEmpty)
                    .opacity(email.isEmpty || password.isEmpty ? 0.6 : 1.0)
                }
                .padding(20)
                .background(Color(white: 0.08).opacity(0.9))
                .cornerRadius(24)
                .overlay(
                    RoundedRectangle(cornerRadius: 24)
                        .stroke(Color.white.opacity(0.12), lineWidth: 1)
                )

                // Footer Note
                HStack(spacing: 6) {
                    Image(systemName: "checkmark.shield.fill")
                        .foregroundColor(.green)
                    Text("Giriş yaptığınızda oturumunuz bu cihazda kalıcı saklanır.")
                        .font(.system(size: 11))
                        .foregroundColor(.gray)
                }
            }
            .padding(.horizontal, 24)
        }
    }

    private func handleLogin() {
        do {
            errorMessage = nil
            try store.login(emailInput: email, passwordInput: password)
        } catch {
            errorMessage = error.localizedDescription
            password = ""
        }
    }
}
