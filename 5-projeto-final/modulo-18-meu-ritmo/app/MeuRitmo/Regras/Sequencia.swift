import Foundation

/// Regras puras, sem tela e sem banco. Por isso são fáceis de testar.
enum Sequencia {
    /// Dias seguidos até hoje. Se hoje ainda não foi feito, conta até ontem.
    static func atual(_ dias: [Date], hoje: Date = .now, calendario: Calendar = .current) -> Int {
        let feitos = Set(dias.map { calendario.startOfDay(for: $0) })
        var dia = calendario.startOfDay(for: hoje)

        if !feitos.contains(dia) {
            dia = anterior(a: dia, calendario)
        }

        var total = 0
        while feitos.contains(dia) {
            total += 1
            dia = anterior(a: dia, calendario)
        }
        return total
    }

    /// Os últimos 7 dias, do mais antigo para o mais novo.
    static func ultimaSemana(ate hoje: Date = .now, calendario: Calendar = .current) -> [Date] {
        let inicio = calendario.startOfDay(for: hoje)
        return (0..<7).reversed().compactMap {
            calendario.date(byAdding: .day, value: -$0, to: inicio)
        }
    }

    private static func anterior(a dia: Date, _ calendario: Calendar) -> Date {
        calendario.date(byAdding: .day, value: -1, to: dia)!
    }
}
