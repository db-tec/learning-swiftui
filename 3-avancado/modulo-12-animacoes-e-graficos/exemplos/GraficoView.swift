// exemplo: Gráfico com Swift Charts
import Charts
import SwiftUI

struct VendaDoDia: Identifiable {
    let dia: String
    let valor: Double
    var id: String { dia }
}

struct GraficoView: View {
    private let vendas = [
        VendaDoDia(dia: "Seg", valor: 120), VendaDoDia(dia: "Ter", valor: 180),
        VendaDoDia(dia: "Qua", valor: 90), VendaDoDia(dia: "Qui", valor: 210),
        VendaDoDia(dia: "Sex", valor: 260),
    ]

    var body: some View {
        VStack(alignment: .leading) {
            Text("Vendas da semana").font(.title2).bold()

            Chart {
                ForEach(vendas) { venda in
                    BarMark(x: .value("Dia", venda.dia), y: .value("Vendas", venda.valor))
                        .foregroundStyle(.teal.gradient)
                        .cornerRadius(6)
                }
                RuleMark(y: .value("Meta", 150))
                    .lineStyle(StrokeStyle(dash: [6]))
                    .foregroundStyle(.red)
                    .annotation(position: .top, alignment: .leading) {
                        Text("Meta").font(.caption).foregroundStyle(.red)
                    }
            }
            .frame(height: 300)
        }
        .padding()
    }
}

#Preview {
    GraficoView()
}
