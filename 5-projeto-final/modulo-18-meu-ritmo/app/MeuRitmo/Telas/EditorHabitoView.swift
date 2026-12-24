import SwiftData
import SwiftUI

/// Serve para criar (habito == nil) e para editar.
struct EditorHabitoView: View {
    @Environment(\.modelContext) private var banco
    @Environment(\.dismiss) private var fechar

    let habito: Habito?
    @State private var nome: String
    @State private var icone: String
    @State private var cor: CorDoHabito

    private let icones: [(simbolo: String, nome: String)] = [
        ("star.fill", "Estrela"), ("drop.fill", "Água"), ("book.fill", "Livro"),
        ("figure.walk", "Caminhada"), ("bed.double.fill", "Sono"), ("fork.knife", "Comida"),
        ("dumbbell.fill", "Treino"), ("leaf.fill", "Folha"), ("music.note", "Música"),
        ("swift", "Swift"),
    ]

    init(habito: Habito?) {
        self.habito = habito
        _nome = State(initialValue: habito?.nome ?? "")
        _icone = State(initialValue: habito?.icone ?? "star.fill")
        _cor = State(initialValue: habito?.cor ?? .azul)
    }

    private var nomeLimpo: String { nome.trimmingCharacters(in: .whitespacesAndNewlines) }

    var body: some View {
        NavigationStack {
            Form {
                Section("Nome") {
                    TextField("Ex.: Beber água", text: $nome)
                }
                Section("Ícone") {
                    LazyVGrid(columns: [GridItem(.adaptive(minimum: 52))]) {
                        ForEach(icones, id: \.simbolo) { opcao in
                            Button { icone = opcao.simbolo } label: {
                                Image(systemName: opcao.simbolo)
                                    .font(.title2)
                                    .frame(width: 48, height: 48)
                                    .background(icone == opcao.simbolo ? cor.color.opacity(0.25) : .clear, in: .circle)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(opcao.nome)
                            .accessibilityAddTraits(icone == opcao.simbolo ? .isSelected : [])
                        }
                    }
                }
                Section("Cor") {
                    HStack {
                        ForEach(CorDoHabito.allCases, id: \.self) { opcao in
                            Button { cor = opcao } label: {
                                Circle()
                                    .fill(opcao.color)
                                    .frame(width: 36, height: 36)
                                    .overlay {
                                        if cor == opcao { Image(systemName: "checkmark").foregroundStyle(.white).bold() }
                                    }
                                    .frame(maxWidth: .infinity, minHeight: 44)
                            }
                            .buttonStyle(.plain)
                            .accessibilityLabel(opcao.rawValue.capitalized)
                            .accessibilityAddTraits(cor == opcao ? .isSelected : [])
                        }
                    }
                }
            }
            .navigationTitle(habito == nil ? "Novo hábito" : "Editar hábito")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancelar") { fechar() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Salvar", action: salvar).disabled(nomeLimpo.isEmpty)
                }
            }
        }
    }

    private func salvar() {
        if let habito {
            habito.nome = nomeLimpo
            habito.icone = icone
            habito.cor = cor
        } else {
            banco.insert(Habito(nome: nomeLimpo, icone: icone, cor: cor))
        }
        fechar()
    }
}

#if DEBUG
#Preview {
    EditorHabitoView(habito: nil).modelContainer(.demonstracao)
}
#endif
