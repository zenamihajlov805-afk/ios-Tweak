import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            HomeView()
                .tabItem { Label("Главная", systemImage: "sparkles") }
            PosterBoardView()
                .tabItem { Label("PosterBoard", systemImage: "photo.on.rectangle.angled") }
            MobileGestaltView()
                .tabItem { Label("Gestalt", systemImage: "slider.horizontal.3") }
            ToolsView()
                .tabItem { Label("Инструменты", systemImage: "wrench.and.screwdriver") }
        }
        .tint(.cyan)
    }
}

struct HomeView: View {
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.black, Color(red: 0.06, green: 0.13, blue: 0.22)], startPoint: .top, endPoint: .bottom)
                    .ignoresSafeArea()
                ScrollView {
                    VStack(alignment: .leading, spacing: 18) {
                        Text("iOS Tweaks").font(.largeTitle.bold())
                        Text("Инструменты и настройки iOS").foregroundStyle(.secondary)
                        FeatureCard(title: "PosterBoard", detail: "Подготовка ресурсов и наборов обоев", symbol: "photo.stack")
                        FeatureCard(title: "MobileGestalt", detail: "Справочник и проверка конфигураций", symbol: "switch.2")
                        FeatureCard(title: "Инструменты", detail: "Проверка JSON и PLIST-файлов", symbol: "wrench.and.screwdriver")
                        Text("Ограничения iOS").font(.headline)
                        Text("Без Jailbreak обычное приложение не может напрямую менять защищённые системные параметры. Для применения подготовленных файлов потребуется совместимый внешний инструмент.")
                            .font(.footnote).foregroundStyle(.secondary)
                    }.padding()
                }
            }
            .navigationTitle("Обзор")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

struct FeatureCard: View {
    let title: String
    let detail: String
    let symbol: String
    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: symbol).font(.title2).foregroundStyle(.cyan).frame(width: 42, height: 42)
                .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 13))
            VStack(alignment: .leading, spacing: 4) {
                Text(title).font(.headline)
                Text(detail).font(.caption).foregroundStyle(.secondary)
            }
            Spacer()
            Image(systemName: "chevron.right").foregroundStyle(.tertiary)
        }
        .padding()
        .background(.ultraThinMaterial, in: RoundedRectangle(cornerRadius: 18))
    }
}
