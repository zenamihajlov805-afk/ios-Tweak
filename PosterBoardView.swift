import SwiftUI
import UniformTypeIdentifiers
struct PosterBoardView: View {
 @State private var showImporter = false; @State private var selectedNames: [String] = []; @State private var message = "Добавь изображения или файлы ресурсов для подготовки набора."
 var body: some View { NavigationStack { List {
  Section("Ресурсы") { Button { showImporter = true } label: { Label("Импортировать файлы", systemImage: "plus.circle") }; ForEach(selectedNames, id: \.self) { Label($0, systemImage: "doc") } }
  Section("Статус") { Text(message).font(.footnote).foregroundStyle(.secondary); Text("Прототип импортирует и перечисляет выбранные файлы. Применение PosterBoard и совместимость пакетов с Nugget пока не реализованы.").font(.footnote).foregroundStyle(.secondary) }
 }.navigationTitle("PosterBoard").fileImporter(isPresented: $showImporter, allowedContentTypes: [.image, .data], allowsMultipleSelection: true) { result in
  switch result { case .success(let urls): selectedNames.append(contentsOf: urls.map { $0.lastPathComponent }); message = "Выбрано файлов: \(selectedNames.count)"; case .failure(let error): message = "Ошибка импорта: \(error.localizedDescription)" }
 } } }
}
