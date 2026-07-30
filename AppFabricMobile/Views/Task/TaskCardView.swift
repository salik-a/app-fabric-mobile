import SwiftUI

public struct TaskCardView: View {
    @EnvironmentObject var store: AppStore
    var task: TaskItem
    var onSelect: () -> Void

    public init(task: TaskItem, onSelect: @escaping () -> Void) {
        self.task = task
        self.onSelect = onSelect
    }

    private var assignedUser: UserProfile {
        store.allUsers.first(where: { $0.id == task.assigned_to }) ?? UserProfile(id: "none", email: "", full_name: "Atanmamış", avatar_url: "")
    }

    public var body: some View {
        Button(action: onSelect) {
            HStack(alignment: .top, spacing: 8) {
                // Completion Checkmark Toggle
                Button(action: {
                    withAnimation(.spring()) {
                        store.toggleTaskCompletion(taskId: task.id)
                    }
                }) {
                    ZStack {
                        if task.is_completed {
                            Circle()
                                .fill(Color.green)
                                .frame(width: 18, height: 18)
                            Image(systemName: "checkmark")
                                .font(.system(size: 10, weight: .bold))
                                .foregroundColor(.white)
                        } else {
                            Circle()
                                .stroke(Color.gray.opacity(0.5), lineWidth: 1.5)
                                .frame(width: 18, height: 18)
                        }
                    }
                }
                .padding(.top, 2)
                .buttonStyle(PlainButtonStyle())

                // Task Content
                VStack(alignment: .leading, spacing: 4) {
                    Text(task.title)
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(task.is_completed ? .gray : Color(white: 0.15))
                        .strikethrough(task.is_completed, color: .gray)
                        .multilineTextAlignment(.leading)
                        .lineLimit(3)

                    HStack {
                        if let desc = task.description, !desc.isEmpty {
                            Text("Açıklama var")
                                .font(.system(size: 9, weight: .medium))
                                .padding(.horizontal, 5)
                                .padding(.vertical, 2)
                                .background(Color.gray.opacity(0.15))
                                .foregroundColor(.gray)
                                .cornerRadius(4)
                        }

                        Spacer()

                        // Assigned User Avatar
                        AsyncImage(url: URL(string: assignedUser.avatar_url)) { image in
                            image.resizable().aspectRatio(contentMode: .fill)
                        } placeholder: {
                            Color.gray
                        }
                        .frame(width: 18, height: 18)
                        .clipShape(Circle())
                        .overlay(Circle().stroke(Color.gray.opacity(0.3), lineWidth: 1))
                    }
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 8)
            .background(Color.white)
            .cornerRadius(12)
            .shadow(color: Color.black.opacity(0.06), radius: 2, x: 0, y: 1)
        }
        .buttonStyle(PlainButtonStyle())
    }
}
