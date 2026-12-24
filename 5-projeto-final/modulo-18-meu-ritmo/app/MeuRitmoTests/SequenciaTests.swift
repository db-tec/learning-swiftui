import Foundation
import Testing
@testable import MeuRitmo

@MainActor
struct SequenciaTests {
    // Data e fuso fixos: o teste dá o mesmo resultado em qualquer dia e lugar.
    private let calendario: Calendar = {
        var calendario = Calendar(identifier: .gregorian)
        calendario.timeZone = TimeZone(identifier: "America/Sao_Paulo")!
        return calendario
    }()

    private var hoje: Date {
        calendario.date(from: DateComponents(year: 2026, month: 3, day: 2, hour: 9))!
    }

    private func dias(_ atras: [Int]) -> [Date] {
        atras.map { calendario.date(byAdding: .day, value: -$0, to: hoje)! }
    }

    @Test("Conta os dias seguidos", arguments: [
        ([], 0),              // nada feito
        ([0], 1),             // só hoje
        ([0, 1, 2], 3),       // três dias seguidos
        ([1, 2], 2),          // hoje ainda está em aberto
        ([2, 3], 0),          // ontem falhou: a sequência quebrou
        ([0, 1, 3, 4], 2),    // um buraco no meio
        ([0, 0, 1], 2),       // dia repetido conta uma vez
    ])
    func contaSequencia(atras: [Int], esperado: Int) {
        #expect(Sequencia.atual(dias(atras), hoje: hoje, calendario: calendario) == esperado)
    }

    @Test("A semana tem 7 dias e termina hoje")
    func semana() {
        let semana = Sequencia.ultimaSemana(ate: hoje, calendario: calendario)
        #expect(semana.count == 7)
        #expect(semana.last == calendario.startOfDay(for: hoje))
    }

    @Test("Marcar duas vezes volta ao início")
    func alternar() {
        let habito = Habito(nome: "Ler")
        habito.alternar(hoje, calendario: calendario)
        #expect(habito.feito(em: hoje, calendario: calendario))
        habito.alternar(hoje, calendario: calendario)
        #expect(!habito.feito(em: hoje, calendario: calendario))
    }
}
