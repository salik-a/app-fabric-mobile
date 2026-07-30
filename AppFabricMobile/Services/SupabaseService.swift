import Foundation

public class SupabaseService {
    public static let shared = SupabaseService()

    private let baseURL = "https://bjhfsqgslbvvgcwwfmpp.supabase.co/rest/v1"
    private let anonKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJqaGZzcWdzbGJ2dmdjd3dmbXBwIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODU0MDE1NTYsImV4cCI6MjEwMDk3NzU1Nn0.HdoJsAlwqSKqiMMQuth4t3ssnci8lDlrpCvN1neLc3o"

    private init() {}

    private var headers: [String: String] {
        [
            "apikey": anonKey,
            "Authorization": "Bearer \(anonKey)",
            "Content-Type": "application/json",
            "Prefer": "return=representation"
        ]
    }

    public func fetchProfiles(completion: @escaping (Result<[UserProfile], Error>) -> Void) {
        guard let url = URL(string: "\(baseURL)/profiles?select=*") else { return }
        var request = URLRequest(url: url)
        headers.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        URLSession.shared.dataTask(with: request) { data, _, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else { return }
            do {
                let profiles = try JSONDecoder().decode([UserProfile].self, from: data)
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
        var h = headers
        h["Prefer"] = "resolution=merge-duplicates"
        h.forEach { request.setValue($1, forHTTPHeaderField: $0) }

        do {
            request.httpBody = try JSONEncoder().encode(profile)
            URLSession.shared.dataTask(with: request).resume()
        } catch {
            print("Supabase profile upsert error:", error)
        }
    }
}
