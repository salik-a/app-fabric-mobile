import SwiftUI

public struct NavbarView: View {
    @EnvironmentObject var store: AppStore
    var onOpenBackgroundPicker: () -> Void
    var onOpenUserManagement: () -> Void

    public init(
        onOpenBackgroundPicker: @escaping () -> Void,
        onOpenUserManagement: @escaping () -> Void
    ) {
        self.onOpenBackgroundPicker = onOpenBackgroundPicker
        self.onOpenUserManagement = onOpenUserManagement
    }

    public var body: some View {
        HStack(spacing: 8) {
            // Brand & Logo
            HStack(spacing: 8) {
                Image(uiImage: UIImage(named: "logo.jpg") ?? UIImage())
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 32, height: 32)
                    .clipShape(RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )

                VStack(alignment: .leading, spacing: 1) {
                    HStack(spacing: 4) {
                        Text("AppFabric")
                            .font(.system(size: 15, weight: .bold, design: .rounded))
                            .foregroundColor(.white)

                        Text("iOS")
                            .font(.system(size: 8, weight: .bold))
                            .padding(.horizontal, 5)
                            .padding(.vertical, 1.5)
                            .background(Color.blue.opacity(0.3))
                            .foregroundColor(.blue)
                            .clipShape(Capsule())
                    }

                    Text("Görev & Pano")
                        .font(.system(size: 9, weight: .medium))
                        .foregroundColor(.gray)
                }
            }

            Spacer(minLength: 4)

            // Controls
            HStack(spacing: 6) {
                // Wallpaper Picker Button
                Button(action: onOpenBackgroundPicker) {
                    HStack(spacing: 4) {
                        Image(systemName: "photo.fill")
                            .font(.system(size: 11, weight: .bold))
                        Text("Arkaplan")
                            .font(.system(size: 10, weight: .bold))
                    }
                    .foregroundColor(.cyan)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color.white.opacity(0.15))
                    .cornerRadius(8)
                }

                // User Management Button
                Button(action: onOpenUserManagement) {
                    HStack(spacing: 4) {
                        Image(systemName: "person.badge.key.fill")
                            .font(.system(size: 11, weight: .bold))
                        Text("Profil")
                            .font(.system(size: 10, weight: .bold))
                    }
                    .foregroundColor(.blue)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 6)
                    .background(Color.blue.opacity(0.3))
                    .cornerRadius(8)
                }

                // Active User Avatar Badge
                Button(action: onOpenUserManagement) {
                    AsyncImage(url: URL(string: store.currentUser.avatar_url)) { image in
                        image.resizable().aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray
                    }
                    .frame(width: 28, height: 28)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(Color.white.opacity(0.4), lineWidth: 1))
                }
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.7))
        .background(.ultraThinMaterial)
    }
}
