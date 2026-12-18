import SwiftUI

struct LiquidGlassTabItem: Identifiable {
    let id: Int
    let title: String
    let icon: String
}

@main
struct LiquidGlassMacApp: App {
    @State private var selectedTab = 0
    @Namespace private var glassNamespace

    private let tabs: [LiquidGlassTabItem] = [
        .init(id: 0, title: "Home", icon: "house.fill"),
        .init(id: 1, title: "Glass", icon: "sparkles"),
        .init(id: 2, title: "Media", icon: "music.note"),
        .init(id: 3, title: "Apps", icon: "square.grid.2x2.fill")
    ]

    var body: some Scene {
        WindowGroup("Liquid Glass Tab Bar") {
            ZStack(alignment: .bottom) {
                LinearGradient(
                    colors: [.indigo, .purple, .pink],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()

                VStack {
                    Spacer()
                    Text("Tab đang chọn: \(tabs[selectedTab].title)")
                        .font(.title2.weight(.semibold))
                        .foregroundStyle(.white)
                    Spacer()
                }

                if #available(macOS 26.0, iOS 26.0, *) {
                    GlassEffectContainer(spacing: 12) {
                        HStack(spacing: 8) {
                            HStack(spacing: 4) {
                                ForEach(tabs) { tab in
                                    Button {
                                        withAnimation(.spring(response: 0.35, dampingFraction: 0.72)) {
                                            selectedTab = tab.id
                                        }
                                    } label: {
                                        VStack(spacing: 4) {
                                            Image(systemName: tab.icon)
                                                .font(.system(size: 18, weight: .semibold))
                                            Text(tab.title)
                                                .font(.caption2.weight(.medium))
                                        }
                                        .frame(minWidth: 64, minHeight: 50)
                                        .contentShape(.capsule)
                                    }
                                    .buttonStyle(.plain)
                                    .background {
                                        if selectedTab == tab.id {
                                            Capsule()
                                                .fill(.white.opacity(0.22))
                                                .glassEffect(.regular.interactive(), in: .capsule)
                                                .glassEffectID("activeTab", in: glassNamespace)
                                        }
                                    }
                                }
                            }
                            .padding(6)
                            .glassEffect(.regular.interactive(), in: .capsule)

                            Button {} label: {
                                Image(systemName: "magnifyingglass")
                                    .font(.system(size: 18, weight: .semibold))
                                    .frame(width: 56, height: 56)
                            }
                            .buttonStyle(.plain)
                            .glassEffect(.regular.interactive(), in: .circle)
                        }
                    }
                    .padding(.horizontal, 16)
                    .padding(.bottom, 20)
                } else {
                    HStack(spacing: 8) {
                        ForEach(tabs) { tab in
                            Button(tab.title) {
                                selectedTab = tab.id
                            }
                        }
                    }
                    .padding(12)
                    .background(.ultraThinMaterial, in: .capsule)
                    .padding(.bottom, 20)
                }
            }
        }
        .defaultSize(width: 720, height: 420)
    }
}