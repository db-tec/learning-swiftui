import SwiftUI

struct AjustesView: View {
    @AppStorage("lembreteAtivo") private var lembreteAtivo = false
    @AppStorage("lembreteMinutos") private var minutos = 20 * 60 // 20h00
    @State private var aviso: String?

    // TROQUE pelo endereço do seu site antes de publicar.
    private let site = URL(string: "https://exemplo.com/meu-ritmo")!

    private var horario: Binding<Date> {
        Binding {
            Calendar.current.date(bySettingHour: minutos / 60, minute: minutos % 60, second: 0, of: .now) ?? .now
        } set: { nova in
            let partes = Calendar.current.dateComponents([.hour, .minute], from: nova)
            minutos = (partes.hour ?? 20) * 60 + (partes.minute ?? 0)
        }
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Lembrete") {
                    Toggle("Lembrar todo dia", isOn: $lembreteAtivo)
                    if lembreteAtivo {
                        DatePicker("Horário", selection: horario, displayedComponents: .hourAndMinute)
                    }
                    if let aviso {
                        Text(aviso).font(.footnote).foregroundStyle(.red)
                    }
                }
                Section("Sobre") {
                    Link("Política de privacidade", destination: site.appending(path: "privacidade.html"))
                    Link("Ajuda", destination: site.appending(path: "suporte.html"))
                    LabeledContent("Versão", value: Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "–")
                }
                Section {
                    Text("Seus hábitos ficam apenas neste aparelho.")
                        .font(.footnote).foregroundStyle(.secondary)
                }
            }
            .navigationTitle("Ajustes")
            .onChange(of: lembreteAtivo) { atualizarLembrete() }
            .onChange(of: minutos) { atualizarLembrete() }
        }
    }

    private func atualizarLembrete() {
        guard lembreteAtivo else {
            Lembrete.desativar()
            return
        }
        aviso = nil
        Task {
            do {
                if try await !Lembrete.ativar(hora: minutos / 60, minuto: minutos % 60) {
                    lembreteAtivo = false
                    aviso = "Permita as notificações nos Ajustes do iPhone."
                }
            } catch {
                lembreteAtivo = false
                aviso = "Não foi possível criar o lembrete."
            }
        }
    }
}

#Preview {
    AjustesView()
}
