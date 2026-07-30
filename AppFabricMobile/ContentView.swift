import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct ContentView: View {
    @EnvironmentObject var store: AppStore

    @State private var isUserManagementPresented: Bool = false
    @State private var isBgPickerPresented: Bool = false
    @State private var selectedTask: TaskItem? = nil
    @State private var isAddingBoard: Bool = false
    @State private var newBoardTitle: String = ""

    public init() {}

    public var body: some View {
        Group {
            if !store.isAuthenticated {
                AuthLockView()
            } else {
                mainAppView
            }
        }
    }

    @ViewBuilder
    private var mainAppView: some View {
        VStack(spacing: 0) {
            // Top Navbar
            NavbarView(
                onOpenBackgroundPicker: { isBgPickerPresented = true },
                onOpenUserManagement: { isUserManagementPresented = true }
            )

            // Main Content Area: Horizontal Boards Scroll
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(alignment: .top, spacing: 14) {
                    ForEach(store.boards) { board in
                        BoardColumnView(board: board) { task in
                            selectedTask = task
                        }
                    }

                    // Add Board Card
                    addBoardCard
                }
                .padding(.horizontal, 14)
                .padding(.top, 14)
                .padding(.bottom, 20)
            }

            Spacer(minLength: 0)
        }
        .background(
            ZStack {
                AsyncImage(url: URL(string: store.currentBackgroundUrl)) { image in
                    image.resizable().aspectRatio(contentMode: .fill)
                } placeholder: {
                    Color.black
                }
                .ignoresSafeArea()

                Color.black.opacity(0.25)
                    .ignoresSafeArea()
            }
        )
        .sheet(isPresented: $isUserManagementPresented) {
            UserManagementView(isPresented: $isUserManagementPresented)
                .environmentObject(store)
        }
        .sheet(isPresented: $isBgPickerPresented) {
            BackgroundPickerView(isPresented: $isBgPickerPresented)
                .environmentObject(store)
        }
        .sheet(item: $selectedTask) { task in
            TaskDetailView(task: task, isPresented: Binding(
                get: { selectedTask != nil },
                set: { if !$0 { selectedTask = nil } }
            ))
            .environmentObject(store)
        }
    }

    @ViewBuilder
    private var addBoardCard: some View {
        VStack(spacing: 12) {
            if isAddingBoard {
                VStack(spacing: 10) {
                    TextField("Pano başlığı girin...", text: $newBoardTitle)
                        .font(.system(size: 13, weight: .semibold))
                        .padding(8)
                        .background(Color.white)
                        .cornerRadius(8)

                    HStack {
                        Button(action: handleCreateBoard) {
                            Text("Pano Ekle")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(.white)
                                .padding(.horizontal, 12)
                                .padding(.vertical, 6)
                                .background(Color.blue)
                                .cornerRadius(6)
                        }
                        .disabled(newBoardTitle.trimmingCharacters(in: .whitespaces).isEmpty)

                        Button(action: {
                            isAddingBoard = false
                            newBoardTitle = ""
                        }) {
                            Image(systemName: "xmark")
                                .foregroundColor(.white)
                                .padding(6)
                        }
                    }
                }
                .padding(10)
            } else {
                Button(action: { isAddingBoard = true }) {
                    HStack(spacing: 8) {
                        Image(systemName: "plus")
                            .font(.system(size: 14, weight: .bold))
                        Text("Başka pano ekleyin")
                            .font(.system(size: 13, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
        }
        .frame(width: 250, height: isAddingBoard ? 120 : 54)
        .background(Color.white.opacity(0.25))
        .background(.ultraThinMaterial)
        .cornerRadius(18)
        .overlay(
            RoundedRectangle(cornerRadius: 18)
                .stroke(Color.white.opacity(0.3), lineWidth: 1)
        )
    }

    private func handleCreateBoard() {
        let clean = newBoardTitle.trimmingCharacters(in: .whitespaces)
        if !clean.isEmpty {
            store.addBoard(title: clean)
            newBoardTitle = ""
            isAddingBoard = false
        }
    }
}
