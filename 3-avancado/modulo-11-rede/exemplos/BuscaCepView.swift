// exemplo: Buscar um CEP na internet
import SwiftUI

// Decodable: o Swift converte o JSON nesta struct.
struct Endereco: Decodable, Equatable {
    let cep: String
    let logradouro: String
    let bairro: String
    let localidade: String
    let uf: String
}

enum ErroDeCep: LocalizedError {
    case formatoInvalido, naoEncontrado, servidor

    var errorDescription: String? {
        switch self {
        case .formatoInvalido: "Digite os 8 números do CEP."
        case .naoEncontrado: "CEP não encontrado."
        case .servidor: "O serviço está fora do ar. Tente de novo."
        }
    }
}

struct ServicoDeCep {
    // O ViaCEP responde {"erro": ...} quando o CEP não existe.
    private struct RespostaDeErro: Decodable { let erro: String }

    func buscar(_ cep: String) async throws -> Endereco {
        let numeros = cep.filter(\.isNumber)
        guard numeros.count == 8,
              let url = URL(string: "https://viacep.com.br/ws/\(numeros)/json/")
        else { throw ErroDeCep.formatoInvalido }

        // await: espera a resposta sem travar a tela.
        let (dados, resposta) = try await URLSession.shared.data(from: url)
        guard (resposta as? HTTPURLResponse)?.statusCode == 200 else {
            throw ErroDeCep.servidor
        }
        if (try? JSONDecoder().decode(RespostaDeErro.self, from: dados)) != nil {
            throw ErroDeCep.naoEncontrado
        }
        return try JSONDecoder().decode(Endereco.self, from: dados)
    }
}

// Um enum evita combinações impossíveis, como "carregando" e "erro" juntos.
enum EstadoDaBusca {
    case parado
    case carregando
    case sucesso(Endereco)
    case falha(String)
}

struct BuscaCepView: View {
    @State private var cep = "01001-000"
    @State private var estado: EstadoDaBusca
    @State private var busca: Task<Void, Never>?

    init(estado: EstadoDaBusca = .parado) {
        _estado = State(initialValue: estado)
    }

    var body: some View {
        Form {
            Section("CEP") {
                TextField("00000-000", text: $cep).keyboardType(.numberPad)
                Button("Buscar", action: buscar)
            }
            Section("Resultado") {
                switch estado {
                case .parado:
                    Text("Faça uma busca").foregroundStyle(.secondary)
                case .carregando:
                    ProgressView("Buscando…")
                case .sucesso(let endereco):
                    LabeledContent("Rua", value: endereco.logradouro)
                    LabeledContent("Bairro", value: endereco.bairro)
                    LabeledContent("Cidade", value: "\(endereco.localidade) - \(endereco.uf)")
                case .falha(let mensagem):
                    Label(mensagem, systemImage: "wifi.exclamationmark")
                        .foregroundStyle(.red)
                    Button("Tentar de novo", action: buscar)
                }
            }
        }
        .onDisappear { busca?.cancel() }
    }

    private func buscar() {
        busca?.cancel() // uma busca nova cancela a anterior
        busca = Task {
            estado = .carregando
            do {
                let endereco = try await ServicoDeCep().buscar(cep)
                guard !Task.isCancelled else { return }
                estado = .sucesso(endereco)
            } catch {
                guard !Task.isCancelled else { return }
                estado = .falha(error.localizedDescription)
            }
        }
    }
}

extension Endereco {
    static let exemplo = Endereco(cep: "01001-000", logradouro: "Praça da Sé", bairro: "Sé", localidade: "São Paulo", uf: "SP")
}

// captura: BuscaCepView-sucesso | BuscaCepView(estado: .sucesso(.exemplo))
// captura: BuscaCepView-falha | BuscaCepView(estado: .falha("CEP não encontrado."))
#Preview {
    BuscaCepView()
}
