import Foundation
import SwiftUI

public class AppStore: ObservableObject {
    @Published public var isAuthenticated: Bool {
        didSet {
            UserDefaults.standard.set(isAuthenticated, forKey: "appfabric_is_authenticated_v2")
        }
    }

    @Published public var activeUserId: String {
        didSet {
            UserDefaults.standard.set(activeUserId, forKey: "appfabric_active_user_id_v2")
        }
    }

    @Published public var allUsers: [UserProfile] = []
    @Published public var currentUser: UserProfile
    @Published public var boards: [Board] = []
    @Published public var tasks: [TaskItem] = []
    @Published public var currentBackgroundUrl: String = "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=2000&q=80"

    public let wallpapers: [LandscapeWallpaper] = [
        LandscapeWallpaper(id: "wall_mountains", title: "Alp Dağları Gün Batımı", url: "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=2000&q=80"),
        LandscapeWallpaper(id: "wall_lake", title: "Göl & Karlı Zirveler", url: "https://images.unsplash.com/photo-1506744038136-46273834b3fb?auto=format&fit=crop&w=2000&q=80"),
        LandscapeWallpaper(id: "wall_aurora", title: "Kuzey Işıkları (Aurora)", url: "https://images.unsplash.com/photo-1531366936337-7c912a4589a7?auto=format&fit=crop&w=2000&q=80"),
        LandscapeWallpaper(id: "wall_forest", title: "Sisli Doğa Ormanı", url: "https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?auto=format&fit=crop&w=2000&q=80"),
        LandscapeWallpaper(id: "wall_night", title: "Gece Gökyüzü & Samanyolu", url: "https://images.unsplash.com/photo-1519681393784-d120267933ba?auto=format&fit=crop&w=2000&q=80"),
        LandscapeWallpaper(id: "wall_blue_ridge", title: "Mavi Dağ Vadisi", url: "https://images.unsplash.com/photo-1472214103451-9374bd1c798e?auto=format&fit=crop&w=2000&q=80")
    ]

    public init() {
        self.isAuthenticated = UserDefaults.standard.bool(forKey: "appfabric_is_authenticated_v2")
        let storedId = UserDefaults.standard.string(forKey: "appfabric_active_user_id_v2") ?? "usr_salika"
        self.activeUserId = storedId

        let defaultUsers = [
            UserProfile(id: "usr_salika", email: "salikalper@gmail.com", full_name: "Salika", avatar_url: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80", role: "admin", is_allowed: true, password: "1234"),
            UserProfile(id: "usr_ahmet", email: "ahmet@appfabric.com", full_name: "Ahmet Yılmaz", avatar_url: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&auto=format&fit=crop&q=80", role: "user", is_allowed: true, password: "1234"),
            UserProfile(id: "usr_zeynep", email: "zeynep@appfabric.com", full_name: "Zeynep Kaya", avatar_url: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80", role: "user", is_allowed: true, password: "1234")
        ]

        let defaultBoards = [
            Board(id: "board_1", title: "Pano 1", position: 0, color: "#f1f2f4"),
            Board(id: "board_2", title: "SafeFood", position: 1, color: "#f1f2f4"),
            Board(id: "board_3", title: "This Week", position: 2, color: "#f1f2f4"),
            Board(id: "board_4", title: "Tamamlandı", position: 3, color: "#f1f2f4")
        ]

        let defaultTasks = [
            TaskItem(id: "task_1", board_id: "board_1", title: "Görev 1", description: "Pano 1 içindeki ilk görev kartı detayı.", is_completed: true, assigned_to: "usr_salika", created_by: "usr_salika", position: 0),
            TaskItem(id: "task_2", board_id: "board_1", title: "Görev 2", description: "Pano 1 içindeki ikinci örnek görev.", is_completed: false, assigned_to: "usr_salika", created_by: "usr_salika", position: 1),
            TaskItem(id: "task_3", board_id: "board_2", title: "App store safe food uygulaması kurulum aşamalarını tamamla", description: "SafeFood uygulaması App Store yayını hazırlıkları ve SDK kurulumları.", is_completed: false, assigned_to: "usr_salika", created_by: "usr_salika", position: 0),
            TaskItem(id: "task_4", board_id: "board_2", title: "Play console safe food uygulaması kurulum aşamalarını tamamla.", description: "Google Play Console mağaza girişi ve gizlilik politikaları entegrasyonu.", is_completed: false, assigned_to: "usr_ahmet", created_by: "usr_salika", position: 1),
            TaskItem(id: "task_5", board_id: "board_2", title: "Market fiyatı sitesini referans alarak stitch tasarımı oluştur.", description: "Fiyat kıyaslama modülü ve sepet tasarımı Stitch UI.", is_completed: false, assigned_to: "usr_zeynep", created_by: "usr_salika", position: 2),
            TaskItem(id: "task_6", board_id: "board_3", title: "Shippatonu araştır ve kaydol", description: "Lojistik kargo entegrasyonu için Shippato platformu incelemesi.", is_completed: false, assigned_to: "usr_salika", created_by: "usr_salika", position: 0),
            TaskItem(id: "task_7", board_id: "board_4", title: "Galley Swipe uygulamasının app store mağazasını yayına hazırla", description: "Görseller ve açıklama metinleri tamamlandı.", is_completed: true, assigned_to: "usr_salika", created_by: "usr_salika", position: 0)
        ]

        self.allUsers = defaultUsers
        self.boards = defaultBoards
        self.tasks = defaultTasks

        let active = defaultUsers.first(where: { $0.id == storedId }) ?? defaultUsers[0]
        self.currentUser = active
        self.currentBackgroundUrl = active.background_url ?? "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=2000&q=80"
    }

    // --- Authentication ---
    public func login(emailInput: String, passwordInput: String) throws {
        let emailClean = emailInput.trimmingCharacters(in: .whitespacesAndNewlines).lowercased()
        guard let user = allUsers.first(where: { $0.email.lowercased() == emailClean }) else {
            throw NSError(domain: "Auth", code: 404, userInfo: [NSLocalizedDescriptionKey: "Girdiğiniz e-posta adresi ile kayıtlı kullanıcı bulunamadı."])
        }

        guard user.is_allowed ?? true else {
            throw NSError(domain: "Auth", code: 403, userInfo: [NSLocalizedDescriptionKey: "\"\(user.full_name)\" kullanıcısının yetkili giriş izni kilitlidir."])
        }

        let expectedPassword = user.password ?? "1234"
        guard passwordInput.trimmingCharacters(in: .whitespacesAndNewlines) == expectedPassword else {
            throw NSError(domain: "Auth", code: 401, userInfo: [NSLocalizedDescriptionKey: "Hatalı şifre girdiniz. Lütfen tekrar deneyin."])
        }

        self.currentUser = user
        self.activeUserId = user.id
        self.isAuthenticated = true
        if let bg = user.background_url {
            self.currentBackgroundUrl = bg
        }
    }

    public func logout() {
        self.isAuthenticated = false
    }

    // --- Boards CRUD ---
    public func addBoard(title: String) {
        let newBoard = Board(id: "board_\(Date().timeIntervalSince1970)", title: title, position: boards.count, color: "#f1f2f4")
        boards.append(newBoard)
    }

    public func updateBoardTitle(boardId: String, newTitle: String) {
        if let index = boards.firstIndex(where: { $0.id == boardId }) {
            boards[index].title = newTitle
        }
    }

    public func updateBoardColor(boardId: String, newColor: String) {
        if let index = boards.firstIndex(where: { $0.id == boardId }) {
            boards[index].color = newColor
        }
    }

    public func deleteBoard(boardId: String) {
        boards.removeAll(where: { $0.id == boardId })
        tasks.removeAll(where: { $0.board_id == boardId })
    }

    // --- Tasks CRUD ---
    public func addTask(boardId: String, title: String) {
        let countInBoard = tasks.filter({ $0.board_id == boardId }).count
        let newTask = TaskItem(
            id: "task_\(Date().timeIntervalSince1970)",
            board_id: boardId,
            title: title,
            description: "",
            is_completed: false,
            assigned_to: currentUser.id,
            created_by: currentUser.id,
            position: countInBoard
        )
        tasks.append(newTask)
    }

    public func toggleTaskCompletion(taskId: String) {
        if let index = tasks.firstIndex(where: { $0.id == taskId }) {
            tasks[index].is_completed.toggle()
        }
    }

    public func updateTask(taskId: String, title: String, description: String, assignedTo: String) {
        if let index = tasks.firstIndex(where: { $0.id == taskId }) {
            tasks[index].title = title
            tasks[index].description = description
            tasks[index].assigned_to = assignedTo
        }
    }

    public func deleteTask(taskId: String) {
        tasks.removeAll(where: { $0.id == taskId })
    }

    // --- User Management ---
    public func updateProfile(userId: String, fullName: String, email: String, password: String, avatarUrl: String) {
        if let index = allUsers.firstIndex(where: { $0.id == userId }) {
            allUsers[index].full_name = fullName
            allUsers[index].email = email
            allUsers[index].password = password
            allUsers[index].avatar_url = avatarUrl

            if currentUser.id == userId {
                currentUser = allUsers[index]
            }
        }
    }

    public func toggleUserAccess(userId: String) {
        if let index = allUsers.firstIndex(where: { $0.id == userId }) {
            let currentAccess = allUsers[index].is_allowed ?? true
            allUsers[index].is_allowed = !currentAccess
        }
    }

    public func addUser(fullName: String, email: String, password: String, avatarUrl: String) {
        let newUser = UserProfile(
            id: "usr_\(Date().timeIntervalSince1970)",
            email: email,
            full_name: fullName,
            avatar_url: avatarUrl.isEmpty ? "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80" : avatarUrl,
            role: "user",
            is_allowed: true,
            password: password
        )
        allUsers.append(newUser)
    }

    public func deleteUser(userId: String) throws {
        guard userId != currentUser.id else {
            throw NSError(domain: "User", code: 400, userInfo: [NSLocalizedDescriptionKey: "Aktif kendi hesabınızı silemezsiniz."])
        }
        allUsers.removeAll(where: { $0.id == userId })
        for i in 0..<tasks.count {
            if tasks[i].assigned_to == userId {
                tasks[i].assigned_to = currentUser.id
            }
        }
    }

    public func setBackgroundUrl(_ url: String) {
        self.currentBackgroundUrl = url
        if let index = allUsers.firstIndex(where: { $0.id == currentUser.id }) {
            allUsers[index].background_url = url
            currentUser.background_url = url
        }
    }
}
