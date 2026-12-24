// exemplo: Folha (sheet) e confirmação
import SwiftUI

struct FolhaView: View {
    @State private var mostrandoFolha: Bool
    @State private var confirmandoSaida = false
    @State private var nota = "Nenhuma nota ainda"

    init(mostrandoFolha: Bool = false) {
        _mostrandoFolha = State(initialValue: mostrandoFolha)
    }

    var body: some View {
        VStack(spacing: 24) {
            Text(nota).font(.title3)
            Button("Escrever nota") { mostrandoFolha = true }
                .buttonStyle(.borderedProminent)
            Button("Apagar nota", role: .destructive) { confirmandoSaida = true }
        }
        .sheet(isPresented: $mostrandoFolha) {
            NovaNotaView { nota = $0 }
                .presentationDetents([.medium])
        }
        .confirmationDialog("Apagar a nota?", isPresented: $confirmandoSaida, titleVisibility: .visible) {
            Button("Apagar", role: .destructive) { nota = "Nenhuma nota ainda" }
            Button("Cancelar", role: .cancel) { }
        }
    }
}

struct NovaNotaView: View {
    @Environment(\.dismiss) private var fechar
    @State private var texto = ""
    let aoSalvar: (String) -> Void

    var body: some View {
        NavigationStack {
            Form {
                TextField("O que você quer lembrar?", text: $texto)
            }
            .navigationTitle("Nova nota")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { fechar() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar") {
                        aoSalvar(texto)
                        fechar()
                    }
                    .disabled(texto.isEmpty)
                }
            }
        }
    }
}

// captura: FolhaView-aberta | FolhaView(mostrandoFolha: true)
#Preview {
    FolhaView()
}
