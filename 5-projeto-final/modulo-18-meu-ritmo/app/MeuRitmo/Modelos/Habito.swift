import SwiftData
import SwiftUI

@Model
final class Habito {
    var nome: String
    var icone: String
    var cor: CorDoHabito
    var criadoEm: Date
    var diasFeitos: [Date]

    init(nome: String, icone: String = "star.fill", cor: CorDoHabito = .azul,
         criadoEm: Date = .now, diasFeitos: [Date] = []) {
        self.nome = nome
        self.icone = icone
        self.cor = cor
        self.criadoEm = criadoEm
        self.diasFeitos = diasFeitos
    }

    func feito(em dia: Date, calendario: Calendar = .current) -> Bool {
        diasFeitos.contains { calendario.isDate($0, inSameDayAs: dia) }
    }

    /// Marca o dia se estiver livre; desmarca se já estava feito.
    func alternar(_ dia: Date = .now, calendario: Calendar = .current) {
        if feito(em: dia, calendario: calendario) {
            diasFeitos.removeAll { calendario.isDate($0, inSameDayAs: dia) }
        } else {
            diasFeitos.append(dia)
        }
    }
}

enum CorDoHabito: String, Codable, CaseIterable {
    case azul, verde, laranja, rosa, roxo

    var color: Color {
        switch self {
        case .azul: .blue
        case .verde: .green
        case .laranja: .orange
        case .rosa: .pink
        case .roxo: .purple
        }
    }
}
