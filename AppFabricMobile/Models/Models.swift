import Foundation

public struct UserProfile: Codable, Identifiable, Equatable, Hashable {
    public var id: String
    public var email: String
    public var full_name: String
    public var avatar_url: String
    public var background_url: String?
    public var role: String?
    public var is_allowed: Bool?
    public var password: String?

    public init(
        id: String,
        email: String,
        full_name: String,
        avatar_url: String,
        background_url: String? = nil,
        role: String? = "user",
        is_allowed: Bool? = true,
        password: String? = "1234"
    ) {
        self.id = id
        self.email = email
        self.full_name = full_name
        self.avatar_url = avatar_url
        self.background_url = background_url
        self.role = role
        self.is_allowed = is_allowed
        self.password = password
    }
}

public struct Board: Codable, Identifiable, Equatable, Hashable {
    public var id: String
    public var title: String
    public var position: Double
    public var color: String

    public init(id: String, title: String, position: Double, color: String = "#f1f2f4") {
        self.id = id
        self.title = title
        self.position = position
        self.color = color
    }
}

public struct TaskItem: Codable, Identifiable, Equatable, Hashable {
    public var id: String
    public var board_id: String
    public var title: String
    public var description: String?
    public var is_completed: Bool
    public var assigned_to: String
    public var created_by: String
    public var position: Double
    public var created_at: String?

    public init(
        id: String,
        board_id: String,
        title: String,
        description: String? = "",
        is_completed: Bool = false,
        assigned_to: String,
        created_by: String,
        position: Double,
        created_at: String? = ISO8601DateFormatter().string(from: Date())
    ) {
        self.id = id
        self.board_id = board_id
        self.title = title
        self.description = description
        self.is_completed = is_completed
        self.assigned_to = assigned_to
        self.created_by = created_by
        self.position = position
        self.created_at = created_at
    }
}

public struct LandscapeWallpaper: Identifiable, Hashable {
    public var id: String
    public var title: String
    public var url: String

    public init(id: String, title: String, url: String) {
        self.id = id
        self.title = title
        self.url = url
    }
}
