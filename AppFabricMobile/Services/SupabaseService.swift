import Foundation

public class SupabaseService {
    public static let shared = SupabaseService()

    private let baseURL = "https://bjhfsqgslbvvgcwwfmpp.supabase.co/rest/v1"
    private let anonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJqaGZzcWdzbGJ2dmdjd3dmbXBwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODU0MDE1NTYsImV4cCI6MjEwMDk3NzU1Nn0.HdoJsAlwqSKqiMMQuth4t3ssnci8lDlrpCvN1neLc3o"

    private init() {}

    private var defaultHeaders: [String: String] {
        [
            "apikey": anonKey,
            "Authorization": "Bearer \(anonKey)",
            "Content-Type": "application/json",
            "Prefer": "return=representation"
        ]
    }

    // --- Profiles ---
    public func fetchProfiles(completion: @escaping (Result<[UserProfile], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/profiles?select=*") else { return }
        var request = URLRequest(url: url)
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let decoder = JSONDecoder()
                let profiles = try decoder.decode([UserProfile].self, from: data)
                completion(.success(profiles))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    public func upsertProfile(_ profile: UserProfile) {
        guard let url = URL(string: "\(baseURL)/profiles") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        var h = defaultHeaders
        h["Prefer"] = "resolution=merge-duplicates"
        h.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONEncoder().encode(profile)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase profile upsert error:", error)
        }
    }

    // --- Boards ---
    public func fetchBoards(completion: @escaping (Result<[Board], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/boards?select=*&order=position.asc") else { return }
        var request = URLRequest(url: url)
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let decoder = JSONDecoder()
                let boards = try decoder.decode([Board].self, from: data)
                completion(.success(boards))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    public func insertBoard(_ board: Board) {
        guard let url = URL(string: "\(baseURL)/boards") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONEncoder().encode(board)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase board insert error:", error)
        }
    }

    public func updateBoard(id: String, updates: [String: Any]) {
        guard let url = URL(string: "\(baseURL)/boards?id=eq.\(id)") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: updates)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase board update error:", error)
        }
    }

    public func deleteBoard(id: String) {
        guard let url = URL(string: "\(baseURL)/boards?id=eq.\(id)") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        URLSession.shared.dataTask(with: request).resume()
    }

    // --- Tasks ---
    public func fetchTasks(completion: @escaping (Result<[TaskItem], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/tasks?select=*&order=position.asc") else { return }
        var request = URLRequest(url: url)
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let decoder = JSONDecoder()
                let tasks = try decoder.decode([TaskItem].self, from: data)
                completion(.success(tasks))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }

    public func insertTask(_ task: TaskItem) {
        guard let url = URL(string: "\(baseURL)/tasks") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONEncoder().encode(task)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase task insert error:", error)
        }
    }

    public func updateTask(id: String, updates: [String: Any]) {
        guard let url = URL(string: "\(baseURL)/tasks?id=eq.\(id)") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "PATCH"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONSerialization.data(withJSONObject: updates)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase task update error:", error)
        }
    }

    public func deleteTask(id: String) {
        guard let url = URL(string: "\(baseURL)/tasks?id=eq.\(id)") else { return }
        var request = URLRequest(url: url)
        request.httpMethod = "DELETE"
        defaultHeaders.forEach { request.setValue($1, forHTTPHeaderField: $0) }
        URLSession.shared.dataTask(with: request).resume()
    }
}
