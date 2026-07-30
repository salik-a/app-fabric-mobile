import SwiftUI
#if canImport(UIKit)
import UIKit
#endif

public struct BackgroundPickerView: View {
    @EnvironmentObject var store: AppStore
    @Binding var isPresented: Bool
    @State private var customUrl: String = ""

    public init(isPresented: Binding<Bool>) {
        self._isPresented = isPresented
    }

    private let columns = [
        GridItem(.flexible()),
        GridItem(.flexible())
    ]

    public var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Manzara Duvar Kağıdı Seçin")
                        .font(.headline)
                        .foregroundColor(.secondary)
                        .padding(.horizontal)

                    LazyVGrid(columns: columns, spacing: 16) {
                        ForEach(store.wallpapers) { item in
                            Button(action: {
                                store.setBackgroundUrl(item.url)
                                isPresented = false
                            }) {
                                VStack(alignment: .leading, spacing: 6) {
                                    AsyncImage(url: URL(string: item.url)) { image in
                                        image.resizable().aspectRatio(contentMode: .fill)
                                    } placeholder: {
                                        Color.gray
                                    }
                                    .frame(height: 110)
                                    .clipShape(RoundedRectangle(cornerRadius: 14))
                                    .overlay(
                                        RoundedRectangle(cornerRadius: 14)
                                            .stroke(store.currentBackgroundUrl == item.url ? Color.blue : Color.clear, lineWidth: 3)
                                    )

                                    Text(item.title)
                                        .font(.caption)
                                        .bold()
                                        .foregroundColor(.primary)
                                        .lineLimit(1)
                                }
                            }
                        }
                    }
                    .padding(.horizontal)

                    VStack(alignment: .leading, spacing: 10) {
                        Text("Özel Görsel Bağlantısı (URL)")
                            .font(.headline)
                            .foregroundColor(.secondary)

                        HStack {
                            TextField("https://images.unsplash.com/...", text: $customUrl)
                                .textFieldStyle(RoundedBorderTextFieldStyle())

                            Button("Uygula") {
                                if !customUrl.isEmpty {
                                    store.setBackgroundUrl(customUrl)
                                    isPresented = false
                                }
                            }
                            .buttonStyle(.borderedProminent)
                        }
                    }
                    .padding()
                    .background(Color(white: 0.95))
                    .cornerRadius(16)
                    .padding(.horizontal)
                }
                .padding(.vertical)
            }
            .navigationTitle("Arkaplan Değiştir")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Kapat") {
                        isPresented = false
                    }
                }
            }
        }
    }
}
