import SwiftUI

public struct BoardHeaderMenuView: View {
    @EnvironmentObject var store: AppStore
    var board: Board
    @Binding var isPresented: Bool

    @State private var boardTitle: String = ""
    @State private var customHexColor: String = ""

    private let presetColors = [
        "#f1f2f4", "#fee2e2", "#fef3c7", "#dcfce7", "#e0e7ff", "#f3e8ff"
    ]

    public init(board: Board, isPresented: Binding<Bool>) {
        self.board = board
        self._isPresented = isPresented
    }

    public var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Pano Başlığı")) {
                    TextField("Pano Adı", text: $boardTitle)
                }

                Section(header: Text("Pano Arkaplan Rengi")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 12) {
                            ForEach(presetColors, id: \.self) { colorHex in
                                Button(action: {
                                    store.updateBoardColor(boardId: board.id, newColor: colorHex)
                                    customHexColor = colorHex
                                }) {
                                    Circle()
                                        .fill(Color(hex: colorHex))
                                        .frame(width: 32, height: 32)
                                        .overlay(
                                            Circle()
                                                .stroke(board.color.lowercased() == colorHex.lowercased() ? Color.blue : Color.gray.opacity(0.3), lineWidth: 2)
                                        )
                                }
                            }
                        }
                        .padding(.vertical, 4)
                    }

                    HStack {
                        Text("HEX Kodu:")
                            .font(.caption)
                            .foregroundColor(.gray)
                        TextField("#f1f2f4", text: $customHexColor, onCommit: {
                            if !customHexColor.isEmpty {
                                store.updateBoardColor(boardId: board.id, newColor: customHexColor)
                            }
                        })
                        .font(.caption)
                        .textFieldStyle(RoundedBorderTextFieldStyle())
                    }
                }

                Section {
                    Button(action: {
                        store.deleteBoard(boardId: board.id)
                        isPresented = false
                    }) {
                        HStack {
                            Image(systemName: "trash.fill")
                            Text("Panoyu Sil")
                        }
                        .foregroundColor(.red)
                    }
                }
            }
            .navigationTitle("Pano Ayarları")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Tamam") {
                        if !boardTitle.trimmingCharacters(in: .whitespaces).isEmpty {
                            store.updateBoardTitle(boardId: board.id, newTitle: boardTitle)
                        }
                        isPresented = false
                    }
                }
            }
            .onAppear {
                boardTitle = board.title
                customHexColor = board.color
            }
        }
    }
}

extension Color {
    init(hex: String) {
        let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
        case 3:
            (a, r, g, b) = (255, (int >> 8 * 17), (int >> 4 & 0xF) * 17, (int & 0xF) * 17)
        case 6:
            (a, r, g, b) = (255, int >> 16, int >> 8 & 0xFF, int & 0xFF)
        case 8:
            (a, r, g, b) = (int >> 24, int >> 16 & 0xFF, int >> 8 & 0xFF, int & 0xFF)
        default:
            (a, r, g, b) = (255, 241, 242, 244)
        }
        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}
