import SwiftUI

struct MobileGestaltView: View {
    @State private var config = "{\n  \"ExampleFeature\": true\n}"
    @State private var status = "Вставь JSON-конфигурацию для проверки синтаксиса."
    var body: some View {
        NavigationStack {
            Form {
                Section("Редактор конфигурации") {
                    TextEditor(text: $config).frame(minHeight: 220).font(.system(.body, design: .monospaced))
                    Button("Проверить JSON") {
                        do {
                            _ = try JSONSerialization.jsonObject(with: Data(config.utf8))
                            status = "JSON корректен."
                        } catch {
                            status = "Ошибка JSON: \(error.localizedDescription)"
                        }
                    }
                }
                Section("Результат") { Text(status).font(.footnote) }
                Section("Важно") {
                    Text("Это локальный редактор и проверка формата. Изменять защищённые MobileGestalt-значения без подходящего внешнего инструмента приложение не может.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("MobileGestalt")
        }
    }
}
