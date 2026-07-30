import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct UserManagementView: View {
    @EnvironmentObject var store: AppStore
    @Binding var isPresented: Bool

    @State private var selectedTab = 0

    // Tab 1: Edit Profile
    @State private var fullName: String = ""
    @State private var email: String = ""
    @State private var password: String = ""
    @State private var showPassword: Bool = false
    @State private var avatarUrl: String = ""
    @State private var showSaveSuccess: Bool = false

    // Tab 3: New User
    @State private var newFullName: String = ""
    @State private var newEmail: String = ""
    @State private var newPassword: String = "1234"
    @State private var showNewPassword: Bool = false
    @State private var newAvatarUrl: String = ""

    public init(isPresented: Binding<Bool>) {
        self._isPresented = isPresented
    }

    public var body: some View {
        NavigationView {
            VStack(spacing: 0) {
                Picker("Sekme", selection: $selectedTab) {
                    Text("Kendi Bilgilerim").tag(0)
                    Text("Kullanıcılar (\(store.allUsers.count))").tag(1)
                    Text("Yeni Ekle").tag(2)
                }
                .pickerStyle(SegmentedPickerStyle())
                .padding()

                if selectedTab == 0 {
                    profileForm
                } else if selectedTab == 1 {
                    usersList
                } else {
                    newUserForm
                }
            }
            .navigationTitle("Profil & Kullanıcılar")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Kapat") {
                        isPresented = false
                    }
                }
            }
            .onAppear {
                fullName = store.currentUser.full_name
                email = store.currentUser.email
                password = store.currentUser.password ?? "1234"
                avatarUrl = store.currentUser.avatar_url
            }
        }
    }

    // Tab 1 Form
    @ViewBuilder
    private var profileForm: some View {
        Form {
            Section(header: Text("Profil Resmi")) {
                HStack(spacing: 16) {
                    AsyncImage(url: URL(string: avatarUrl)) { img in
                        img.resizable().aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray
                    }
                    .frame(width: 54, height: 54)
                    .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 4) {
                        Text(fullName.isEmpty ? "Kullanıcı" : fullName)
                            .font(.headline)
                        Text(email)
                            .font(.caption)
                            .foregroundColor(.gray)
                    }
                }
                .padding(.vertical, 4)
            }

            Section(header: Text("Kişisel Bilgiler")) {
                TextField("Ad Soyad", text: $fullName)
                TextField("E-posta Adresi", text: $email)
            }

            Section(header: Text("Giriş Şifreniz")) {
                HStack {
                    if showPassword {
                        TextField("Şifreniz", text: $password)
                    } else {
                        SecureField("Şifreniz", text: $password)
                    }

                    Button(action: { showPassword.toggle() }) {
                        Image(systemName: showPassword ? "eye.slash.fill" : "eye.fill")
                            .foregroundColor(.gray)
                    }
                }
            }

            Section(header: Text("Profil Resmi Bağlantısı")) {
                TextField("https://...", text: $avatarUrl)
            }

            Section {
                Button(action: handleSaveProfile) {
                    HStack {
                        Spacer()
                        if showSaveSuccess {
                            Image(systemName: "checkmark")
                            Text("Kaydedildi!")
                        } else {
                            Image(systemName: "square.and.arrow.down")
                            Text("Değişiklikleri Kaydet")
                        }
                        Spacer()
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                }
                .listRowBackground(Color.blue)
            }
        }
    }

    // Tab 2 List
    @ViewBuilder
    private var usersList: some View {
        List {
            ForEach(store.allUsers) { user in
                HStack(spacing: 12) {
                    AsyncImage(url: URL(string: user.avatar_url)) { img in
                        img.resizable().aspectRatio(contentMode: .fill)
                    } placeholder: {
                        Color.gray
                    }
                    .frame(width: 40, height: 40)
                    .clipShape(Circle())

                    VStack(alignment: .leading, spacing: 2) {
                        HStack {
                            Text(user.full_name)
                                .font(.system(size: 14, weight: .bold))
                            if user.id == store.currentUser.id {
                                Text("Siz")
                                    .font(.system(size: 9, weight: .bold))
                                    .padding(.horizontal, 6)
                                    .padding(.vertical, 2)
                                    .background(Color.blue.opacity(0.2))
                                    .foregroundColor(.blue)
                                    .clipShape(Capsule())
                            }
                        }

                        Text(user.email)
                            .font(.system(size: 11))
                            .foregroundColor(.gray)

                        Text("Şifre: ••••••••")
                            .font(.system(size: 10, design: .monospaced))
                            .foregroundColor(.secondary)
                    }

                    Spacer()

                    if user.id != store.currentUser.id {
                        Button(action: { store.toggleUserAccess(userId: user.id) }) {
                            Image(systemName: (user.is_allowed ?? true) ? "lock.open.fill" : "lock.fill")
                                .foregroundColor((user.is_allowed ?? true) ? .green : .red)
                                .padding(6)
                                .background((user.is_allowed ?? true) ? Color.green.opacity(0.15) : Color.red.opacity(0.15))
                                .clipShape(Circle())
                        }

                        Button(action: {
                            try? store.deleteUser(userId: user.id)
                        }) {
                            Image(systemName: "trash.fill")
                                .foregroundColor(.red)
                                .padding(6)
                        }
                    }
                }
                .padding(.vertical, 4)
            }
        }
    }

    // Tab 3 Form
    @ViewBuilder
    private var newUserForm: some View {
        Form {
            Section(header: Text("Yeni Kullanıcı Bilgileri")) {
                TextField("Ad Soyad (Örn: Mehmet Can)", text: $newFullName)
                TextField("E-posta (mehmet@appfabric.com)", text: $newEmail)
            }

            Section(header: Text("Giriş Şifresi")) {
                HStack {
                    if showNewPassword {
                        TextField("Şifre (1234)", text: $newPassword)
                    } else {
                        SecureField("Şifre (1234)", text: $newPassword)
                    }

                    Button(action: { showNewPassword.toggle() }) {
                        Image(systemName: showNewPassword ? "eye.slash.fill" : "eye.fill")
                            .foregroundColor(.gray)
                    }
                }
            }

            Section(header: Text("Profil Resmi (Opsiyonel)")) {
                TextField("https://...", text: $newAvatarUrl)
            }

            Section {
                Button(action: handleCreateUser) {
                    HStack {
                        Spacer()
                        Image(systemName: "person.badge.plus")
                        Text("Kullanıcıyı Oluştur ve İzin Ver")
                        Spacer()
                    }
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(.white)
                    .padding(.vertical, 8)
                }
                .disabled(newFullName.isEmpty || newEmail.isEmpty || newPassword.isEmpty)
                .listRowBackground(Color.blue)
            }
        }
    }

    private func handleSaveProfile() {
        store.updateProfile(
            userId: store.currentUser.id,
            fullName: fullName.trimmingCharacters(in: .whitespaces),
            email: email.trimmingCharacters(in: .whitespaces),
            password: password.trimmingCharacters(in: .whitespaces),
            avatarUrl: avatarUrl.trimmingCharacters(in: .whitespaces)
        )
        showSaveSuccess = true
        DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
            showSaveSuccess = false
        }
    }

    private func handleCreateUser() {
        let cleanName = newFullName.trimmingCharacters(in: .whitespaces)
        let cleanEmail = newEmail.trimmingCharacters(in: .whitespaces)
        let cleanPassword = newPassword.trimmingCharacters(in: .whitespaces)

        if !cleanName.isEmpty && !cleanEmail.isEmpty {
            store.addUser(fullName: cleanName, email: cleanEmail, password: cleanPassword, avatarUrl: newAvatarUrl)
            newFullName = ""
            newEmail = ""
            newPassword = "1234"
            newAvatarUrl = ""
            selectedTab = 1
        }
    }
}
