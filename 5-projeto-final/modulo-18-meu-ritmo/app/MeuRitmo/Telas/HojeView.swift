import SwiftData
import SwiftUI

struct HojeView: View {
    @Environment(\.modelContext) private var banco
    @Query(sort: \Habito.criadoEm) private var habitos: [Habito]
    @State private var criando = UserDefaults.standard.bool(forKey: "criando")
    @State private var editando: Habito?

    private var feitos: Int { habitos.filter { $0.feito(em: .now) }.count }

    var body: some View {
        NavigationStack {
            List {
                if !habitos.isEmpty {
                    Section {
                        ResumoDoDia(feitos: feitos, total: habitos.count)
                    }
                }
                Section {
                    ForEach(habitos) { habito in
                        LinhaHabito(habito: habito)
                            .swipeActions {
                                Button("Apagar", systemImage: "trash", role: .destructive) {
                                    banco.delete(habito)
                                }
                                Button("Editar", systemImage: "pencil") { editando = habito }
                                    .tint(.orange)
                            }
                    }
                }
            }
            .overlay {
                if habitos.isEmpty {
                    ContentUnavailableView {
                        Label("Nenhum hábito ainda", systemImage: "leaf")
                    } description: {
                        Text("Comece com algo pequeno, como beber um copo de água.")
                    } actions: {
                        Button("Criar hábito") { criando = true }
                            .buttonStyle(.borderedProminent)
                    }
                }
            }
            .navigationTitle("Hoje")
            .toolbar {
                Button("Novo hábito", systemImage: "plus") { criando = true }
            }
            .sheet(isPresented: $criando) { EditorHabitoView(habito: nil) }
            .sheet(item: $editando) { EditorHabitoView(habito: $0) }
        }
    }
}

struct ResumoDoDia: View {
    let feitos: Int
    let total: Int

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("\(feitos) de \(total) concluídos").font(.headline)
            ProgressView(value: Double(feitos), total: Double(total)).tint(.green)
        }
        .padding(.vertical, 4)
        .accessibilityElement(children: .combine)
    }
}

struct LinhaHabito: View {
    let habito: Habito

    private var feito: Bool { habito.feito(em: .now) }
    private var sequencia: Int { Sequencia.atual(habito.diasFeitos) }

    var body: some View {
        Button {
            withAnimation(.bouncy) { habito.alternar() }
        } label: {
            HStack(spacing: 14) {
                Image(systemName: habito.icone)
                    .foregroundStyle(habito.cor.color)
                    .frame(width: 44, height: 44)
                    .background(habito.cor.color.opacity(0.15), in: .circle)

                VStack(alignment: .leading) {
                    Text(habito.nome).font(.headline).foregroundStyle(Color.primary)
                    Text(sequencia == 1 ? "1 dia seguido" : "\(sequencia) dias seguidos")
                        .font(.subheadline).foregroundStyle(Color.secondary)
                }
                Spacer()
                Image(systemName: feito ? "checkmark.circle.fill" : "circle")
                    .font(.title)
                    .foregroundStyle(feito ? habito.cor.color : .gray)
            }
        }
        .sensoryFeedback(.success, trigger: feito)
        .accessibilityElement(children: .combine)
        .accessibilityValue(feito ? "Feito hoje" : "Ainda não feito")
    }
}

#if DEBUG
#Preview {
    HojeView().modelContainer(.demonstracao)
}
#endif
