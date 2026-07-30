import SwiftUI

public struct TaskDetailView: View {
    @EnvironmentObject var store: AppStore
    var task: TaskItem
    @Binding var isPresented: Bool

    @State private var title: String = ""
    @State private var description: String = ""
    @State private var assignedTo: String = ""

    public init(task: TaskItem, isPresented: Binding<Bool>) {
        self.task = task
        self._isPresented = isPresented
    }

    private var creatorUser: UserProfile? {
        store.allUsers.first(where: { $0.id == task.created_by })
    }

    public var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Görev Başlığı")) {
                    TextField("Başlık girin...", text: $title)
                        .font(.system(size: 15, weight: .bold))
                }

                Section(header: Text("Atanan Kullanıcı")) {
                    Picker("Kullanıcı", selection: $assignedTo) {
                        ForEach(store.allUsers) { user in
                            Text("\(user.full_name) (\(user.email))").tag(user.id)
                        }
                    }
                }

                Section(header: Text("Görev Detayı & Açıklama")) {
                    TextEditor(text: $description)
                        .frame(minHeight: 100)
                }

                Section(header: Text("Oluşturulma Bilgisi")) {
                    HStack {
                        Image(systemName: "clock")
                            .foregroundColor(.gray)
                        Text("Tarih:")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(task.created_at ?? "")
                            .font(.caption)
                    }

                    HStack {
                        Image(systemName: "person.circle")
                            .foregroundColor(.gray)
                        Text("Oluşturan:")
                            .font(.caption)
                            .foregroundColor(.gray)
                        Text(creatorUser?.full_name ?? "Sistem")
                            .font(.caption)
                            .bold()
                    }
                }

                Section {
                    Button(action: {
                        store.deleteTask(taskId: task.id)
                        isPresented = false
                    }) {
                        HStack {
                            Image(systemName: "trash")
                            Text("Görevi Sil")
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Görev Detayı")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Vazgeç") {
                        isPresented = false
                    }
                }

                ToolbarItem(placement: .confirmationAction) {
                    Button("Kaydet") {
                        store.updateTask(
                            taskId: task.id,
                            title: title.trimmingCharacters(in: .whitespaces),
                            description: description.trimmingCharacters(in: .whitespaces),
                            assignedTo: assignedTo
                        )
                        isPresented = false
                    }
                }
            }
            .onAppear {
                title = task.title
                description = task.description ?? ""
                assignedTo = task.assigned_to
            }
        }
    }
}
