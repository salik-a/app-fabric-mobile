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
        HStack(spacing: 12) {
            // Brand & Logo
            HStack(spacing: 10) {
                Image(uiImage: UIImage(named: "logo.jpg") ?? UIImage())
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: 36, height: 36)
                    .clipShape(RoundedRectangle(cornerRadius: 10, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 10)
                            .stroke(Color.white.opacity(0.3), lineWidth: 1)
                    )

                VStack(alignment: .leading, spacing: 2) {
                    HStack(spacing: 4) {
                        Text("AppFabric")
                            .font(.system(size: 17, weight: .bold, design: .rounded))
                            .foregroundColor(.white)

                        Text("iOS")
                            .font(.system(size: 9, weight: .bold))
                            .padding(.horizontal, 6)
                            .padding(.vertical, 2)
                            .background(Color.blue.opacity(0.3))
                            .foregroundColor(.blue)
                            .clipShape(Capsule())
                    }

                    Text("Görev & Pano Yönetimi")
                        .font(.system(size: 10, weight: .medium))
                        .foregroundColor(.gray)
                }
            }

            Spacer()

            // Controls
            HStack(spacing: 8) {
                // Background Picker Button
                Button(action: onOpenBackgroundPicker) {
                    Image(systemName: "photo.on.rectangle.angled")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.cyan)
                        .padding(8)
                        .background(Color.white.opacity(0.12))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                // User Management Button
                Button(action: onOpenUserManagement) {
                    Image(systemName: "person.badge.key.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.blue)
                        .padding(8)
                        .background(Color.blue.opacity(0.2))
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }

                // Profile Badge
                Button(action: onOpenUserManagement) {
                    HStack(spacing: 6) {
                        AsyncImage(url: URL(string: store.currentUser.avatar_url)) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Color.gray
                        }
                        .frame(width: 24, height: 24)
                        .clipShape(Circle())

                        Text(store.currentUser.full_name)
                            .font(.system(size: 12, weight: .semibold))
                            .foregroundColor(.white)
                            .lineLimit(1)
                    }
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(Color.black.opacity(0.4))
                    .cornerRadius(12)
                    .overlay(
                        RoundedRectangle(cornerRadius: 12)
                            .stroke(Color.white.opacity(0.15), lineWidth: 1)
                    )
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 10)
        .background(Color.black.opacity(0.4))
        .background(.ultraThinMaterial)
    }
}
