import Charts
import SwiftData
import SwiftUI

struct ProgressoView: View {
    @Query(sort: \Habito.criadoEm) private var habitos: [Habito]

    private var semana: [Date] { Sequencia.ultimaSemana() }

    var body: some View {
        NavigationStack {
            List {
                Section("Últimos 7 dias") {
                    Chart(semana, id: \.self) { dia in
                        BarMark(
                            x: .value("Dia", dia, unit: .day),
                            y: .value("Feitos", habitos.filter { $0.feito(em: dia) }.count)
                        )
                        .foregroundStyle(.green.gradient)
                        .cornerRadius(6)
                    }
                    .chartXAxis {
                        AxisMarks(values: .stride(by: .day)) { _ in
                            AxisValueLabel(format: .dateTime.weekday(.abbreviated), centered: true)
                        }
                    }
                    .chartYScale(domain: 0...max(habitos.count, 1))
                    .frame(height: 220)
                    .padding(.vertical)
                }
                Section("Sequência atual") {
                    ForEach(habitos) { habito in
                        LabeledContent {
                            Text("\(Sequencia.atual(habito.diasFeitos)) 🔥")
                        } label: {
                            Label(habito.nome, systemImage: habito.icone)
                        }
                    }
                }
            }
            .navigationTitle("Progresso")
        }
    }
}

#if DEBUG
#Preview {
    ProgressoView().modelContainer(.demonstracao)
}
#endif
