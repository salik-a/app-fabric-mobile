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
    @Published public var isLoadingFromSupabase: Bool = false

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
        let storedId = UserDefaults.standard.string(forKey: "appfabric_active_user_id_v2") ?? "11111111-1111-1111-1111-111111111111"
        self.activeUserId = storedId

        let defaultUsers = [
            UserProfile(id: "11111111-1111-1111-1111-111111111111", email: "salikalper@gmail.com", full_name: "Salika", avatar_url: "https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=150&auto=format&fit=crop&q=80", role: "admin", is_allowed: true, password: "1234"),
            UserProfile(id: "22222222-2222-2222-2222-222222222222", email: "ahmet@appfabric.com", full_name: "Ahmet Yılmaz", avatar_url: "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=150&auto=format&fit=crop&q=80", role: "user", is_allowed: true, password: "1234"),
            UserProfile(id: "33333333-3333-3333-3333-333333333333", email: "zeynep@appfabric.com", full_name: "Zeynep Kaya", avatar_url: "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80", role: "user", is_allowed: true, password: "1234")
        ]

        let defaultBoards = [
            Board(id: "11111111-0000-0000-0000-000000000001", title: "Pano 1", position: 0, color: "#f1f2f4"),
            Board(id: "11111111-0000-0000-0000-000000000002", title: "SafeFood", position: 1, color: "#f1f2f4"),
            Board(id: "11111111-0000-0000-0000-000000000003", title: "This Week", position: 2, color: "#f1f2f4"),
            Board(id: "11111111-0000-0000-0000-000000000004", title: "Tamamlandı", position: 3, color: "#f1f2f4")
        ]

        let defaultTasks = [
            TaskItem(id: "99999999-0000-0000-0000-000000000001", board_id: "11111111-0000-0000-0000-000000000001", title: "Görev 1", description: "Pano 1 içindeki ilk görev kartı detayı.", is_completed: true, assigned_to: "11111111-1111-1111-1111-111111111111", created_by: "11111111-1111-1111-1111-111111111111", position: 0),
            TaskItem(id: "99999999-0000-0000-0000-000000000002", board_id: "11111111-0000-0000-0000-000000000001", title: "Görev 2", description: "Pano 1 içindeki ikinci örnek görev.", is_completed: false, assigned_to: "11111111-1111-1111-1111-111111111111", created_by: "11111111-1111-1111-1111-111111111111", position: 1),
            TaskItem(id: "99999999-0000-0000-0000-000000000003", board_id: "11111111-0000-0000-0000-000000000002", title: "App store safe food uygulaması kurulum aşamalarını tamamla", description: "SafeFood uygulaması App Store yayını hazırlıkları ve SDK kurulumları.", is_completed: false, assigned_to: "11111111-1111-1111-1111-111111111111", created_by: "11111111-1111-1111-1111-111111111111", position: 0),
            TaskItem(id: "99999999-0000-0000-0000-000000000004", board_id: "11111111-0000-0000-0000-000000000002", title: "Play console safe food uygulaması kurulum aşamalarını tamamla.", description: "Google Play Console mağaza girişi ve gizlilik politikaları entegrasyonu.", is_completed: false, assigned_to: "22222222-2222-2222-2222-222222222222", created_by: "11111111-1111-1111-1111-111111111111", position: 1),
            TaskItem(id: "99999999-0000-0000-0000-000000000005", board_id: "11111111-0000-0000-0000-000000000002", title: "Market fiyatı sitesini referans alarak stitch tasarımı oluştur.", description: "Fiyat kıyaslama modülü ve sepet tasarımı Stitch UI.", is_completed: false, assigned_to: "33333333-3333-3333-3333-333333333333", created_by: "11111111-1111-1111-1111-111111111111", position: 2),
            TaskItem(id: "99999999-0000-0000-0000-000000000006", board_id: "11111111-0000-0000-0000-000000000003", title: "Shippatonu araştır ve kaydol", description: "Lojistik kargo entegrasyonu için Shippato platformu incelemesi.", is_completed: false, assigned_to: "11111111-1111-1111-1111-111111111111", created_by: "11111111-1111-1111-1111-111111111111", position: 0),
            TaskItem(id: "99999999-0000-0000-0000-000000000007", board_id: "11111111-0000-0000-0000-000000000004", title: "Galley Swipe uygulamasının app store mağazasını yayına hazırla", description: "Görseller ve açıklama metinleri tamamlandı.", is_completed: true, assigned_to: "11111111-1111-1111-1111-111111111111", created_by: "11111111-1111-1111-1111-111111111111", position: 0)
        ]

        self.allUsers = defaultUsers
        self.boards = defaultBoards
        self.tasks = defaultTasks

        let active = defaultUsers.first(where: { $0.id == storedId }) ?? defaultUsers[0]
        self.currentUser = active
        self.currentBackgroundUrl = active.background_url ?? "https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=2000&q=80"

        // Load Live Data from Supabase Cloud Database!
        loadAllDataFromSupabase()
    }

    // --- Supabase Cloud Data Fetching & Sync ---
    public func loadAllDataFromSupabase() {
        self.isLoadingFromSupabase = true

        // 1. Fetch Profiles
        SupabaseService.shared.fetchProfiles { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                switch result {
                case .success(let fetchedProfiles):
                    if !fetchedProfiles.isEmpty {
                        self.allUsers = fetchedProfiles
                        if let active = fetchedProfiles.first(where: { $0.id == self.activeUserId || $0.email.lowercased() == "salikalper@gmail.com" }) {
                            self.currentUser = active
                            if let bg = active.background_url {
                                self.currentBackgroundUrl = bg
                            }
                        }
                    }
                case .failure(let err):
                    print("Supabase fetchProfiles error:", err)
                }
            }
        }

        // 2. Fetch Boards
        SupabaseService.shared.fetchBoards { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                switch result {
                case .success(let fetchedBoards):
                    if !fetchedBoards.isEmpty {
                        self.boards = fetchedBoards.sorted(by: { $0.position < $1.position })
                    }
                case .failure(let err):
                    print("Supabase fetchBoards error:", err)
                }
            }
        }

        // 3. Fetch Tasks
        SupabaseService.shared.fetchTasks { [weak self] result in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoadingFromSupabase = false
                switch result {
                case .success(let fetchedTasks):
                    if !fetchedTasks.isEmpty {
                        self.tasks = fetchedTasks.sorted(by: { $0.position < $1.position })
                    }
                case .failure(let err):
                    print("Supabase fetchTasks error:", err)
                }
            }
        }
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
        let newBoard = Board(id: "board_\(Date().timeIntervalSince1970)", title: title, position: Double(boards.count), color: "#f1f2f4")
        boards.append(newBoard)
        SupabaseService.shared.insertBoard(newBoard)
    }

    public func updateBoardTitle(boardId: String, newTitle: String) {
        if let index = boards.firstIndex(where: { $0.id == boardId }) {
            boards[index].title = newTitle
            SupabaseService.shared.updateBoard(id: boardId, updates: ["title": newTitle])
        }
    }

    public func updateBoardColor(boardId: String, newColor: String) {
        if let index = boards.firstIndex(where: { $0.id == boardId }) {
            boards[index].color = newColor
            SupabaseService.shared.updateBoard(id: boardId, updates: ["color": newColor])
        }
    }

    public func deleteBoard(boardId: String) {
        boards.removeAll(where: { $0.id == boardId })
        tasks.removeAll(where: { $0.board_id == boardId })
        SupabaseService.shared.deleteBoard(id: boardId)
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
            position: Double(countInBoard)
        )
        tasks.append(newTask)
        SupabaseService.shared.insertTask(newTask)
    }

    public func toggleTaskCompletion(taskId: String) {
        if let index = tasks.firstIndex(where: { $0.id == taskId }) {
            tasks[index].is_completed.toggle()
            SupabaseService.shared.updateTask(id: taskId, updates: ["is_completed": tasks[index].is_completed])
        }
    }

    public func updateTask(taskId: String, title: String, description: String, assignedTo: String) {
        if let index = tasks.firstIndex(where: { $0.id == taskId }) {
            tasks[index].title = title
            tasks[index].description = description
            tasks[index].assigned_to = assignedTo
            SupabaseService.shared.updateTask(id: taskId, updates: [
                "title": title,
                "description": description,
                "assigned_to": assignedTo
            ])
        }
    }

    public func deleteTask(taskId: String) {
        tasks.removeAll(where: { $0.id == taskId })
        SupabaseService.shared.deleteTask(id: taskId)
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

            SupabaseService.shared.upsertProfile(allUsers[index])
        }
    }

    public func toggleUserAccess(userId: String) {
        if let index = allUsers.firstIndex(where: { $0.id == userId }) {
            let currentAccess = allUsers[index].is_allowed ?? true
            allUsers[index].is_allowed = !currentAccess
            SupabaseService.shared.upsertProfile(allUsers[index])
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
        SupabaseService.shared.upsertProfile(newUser)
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
            SupabaseService.shared.upsertProfile(currentUser)
        }
    }
}
