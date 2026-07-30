import SwiftUI

public struct BoardColumnView: View {
    @EnvironmentObject var store: AppStore
    var board: Board
    var onSelectTask: (TaskItem) -> Void

    @State private var isAddingTask: Bool = false
    @State private var newTaskTitle: String = ""
    @State private var isMenuPresented: Bool = false

    public init(board: Board, onSelectTask: @escaping (TaskItem) -> Void) {
        self.board = board
        self.onSelectTask = onSelectTask
    }

    private var boardTasks: [TaskItem] {
        store.tasks.filter { $0.board_id == board.id }
    }

    public var body: some View {
        VStack(spacing: 0) {
            // Header
            HStack {
                Text(board.title)
                    .font(.system(size: 14, weight: .bold))
                    .foregroundColor(Color(white: 0.15))
                    .lineLimit(1)

                Spacer()

                Text("\(boardTasks.count)")
                    .font(.system(size: 11, weight: .bold))
                    .foregroundColor(.gray)
                    .padding(.horizontal, 6)
                    .padding(.vertical, 2)
                    .background(Color.black.opacity(0.06))
                    .cornerRadius(6)

                Button(action: { isMenuPresented = true }) {
                    Image(systemName: "ellipsis")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(.gray)
                        .padding(4)
                }
            }
            .padding(.horizontal, 12)
            .padding(.vertical, 10)
            .background(Color.black.opacity(0.03))

            Divider().opacity(0.1)

            // Task List inside Column
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 8) {
                    ForEach(boardTasks) { task in
                        TaskCardView(task: task) {
                            onSelectTask(task)
                        }
                    }
                }
                .padding(10)
            }
            .frame(maxHeight: 480)

            Divider().opacity(0.1)

            // Task Composer Footer
            VStack(spacing: 8) {
                if isAddingTask {
                    VStack(alignment: .leading, spacing: 8) {
                        TextField("Bir başlık girin...", text: $newTaskTitle)
                            .font(.system(size: 12))
                            .padding(8)
                            .background(Color.white)
                            .cornerRadius(8)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(Color.blue, lineWidth: 1))

                        HStack {
                            Button(action: handleCreateTask) {
                                Text("Görev Ekle")
                                    .font(.system(size: 12, weight: .bold))
                                    .foregroundColor(.white)
                                    .padding(.horizontal, 12)
                                    .padding(.vertical, 6)
                                    .background(Color.blue)
                                    .cornerRadius(6)
                            }
                            .disabled(newTaskTitle.trimmingCharacters(in: .whitespaces).isEmpty)

                            Button(action: {
                                isAddingTask = false
                                newTaskTitle = ""
                            }) {
                                Image(systemName: "xmark")
                                    .font(.system(size: 12, weight: .semibold))
                                    .foregroundColor(.gray)
                                    .padding(6)
                            }
                        }
                    }
                    .padding(8)
                    .background(Color.white.opacity(0.5))
                    .cornerRadius(10)
                } else {
                    Button(action: { isAddingTask = true }) {
                        HStack {
                            Image(systemName: "plus")
                                .font(.system(size: 12, weight: .bold))
                            Text("Görev ekle")
                                .font(.system(size: 12, weight: .semibold))
                            Spacer()
                        }
                        .foregroundColor(Color(white: 0.3))
                        .padding(.horizontal, 10)
                        .padding(.vertical, 8)
                        .background(Color.black.opacity(0.04))
                        .cornerRadius(8)
                    }
                }
            }
            .padding(10)
        }
        .frame(width: 270)
        .background(Color(hex: board.color))
        .cornerRadius(18)
        .shadow(color: Color.black.opacity(0.12), radius: 8, x: 0, y: 4)
        .sheet(isPresented: $isMenuPresented) {
            BoardHeaderMenuView(board: board, isPresented: $isMenuPresented)
                .environmentObject(store)
        }
    }

    private func handleCreateTask() {
        let clean = newTaskTitle.trimmingCharacters(in: .whitespaces)
        if !clean.isEmpty {
            store.addTask(boardId: board.id, title: clean)
            newTaskTitle = ""
        }
    }
}
