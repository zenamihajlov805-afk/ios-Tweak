import SwiftUI

struct ToolsView: View {
    @State private var input = "{\n  \"name\": \"iOS Tweaks\"\n}"
    @State private var result = "Готово к проверке."
    var body: some View {
        NavigationStack {
            Form {
                Section("JSON / PLIST helper") {
                    TextEditor(text: $input).frame(minHeight: 180).font(.system(.body, design: .monospaced))
                    Button("Проверить JSON") {
                        do {
                            _ = try JSONSerialization.jsonObject(with: Data(input.utf8))
                            result = "JSON корректен."
                        } catch {
                            result = "Ошибка: \(error.localizedDescription)"
                        }
                    }
                }
                Section("Результат") { Text(result).font(.footnote) }
                Section("Дополнительно") {
                    Link("Открыть настройки iPhone", destination: URL(string: "App-prefs:")!)
                    Text("Смена код-пароля выполняется только в системных Настройках.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Инструменты")
        }
    }
}
