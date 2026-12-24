// exemplo: Carrinho com @Observable
import SwiftUI

// 1. MODELO: os dados.
struct ProdutoDaLoja: Identifiable {
    let id: Int
    let nome: String
    let preco: Decimal
}

// 2. LOJA (store): guarda o estado e as regras.
@Observable
final class CarrinhoStore {
    private(set) var itens: [ProdutoDaLoja] = []

    var total: Decimal { itens.reduce(0) { $0 + $1.preco } }

    func adicionar(_ produto: ProdutoDaLoja) { itens.append(produto) }
    func esvaziar() { itens.removeAll() }
}

// 3. VIEW: mostra o estado e avisa sobre os toques.
struct LojaView: View {
    @State private var carrinho: CarrinhoStore

    private let produtos = [
        ProdutoDaLoja(id: 1, nome: "Caneca", preco: 39.9),
        ProdutoDaLoja(id: 2, nome: "Camiseta", preco: 79.9),
        ProdutoDaLoja(id: 3, nome: "Adesivo", preco: 5),
    ]

    init(carrinho: CarrinhoStore = CarrinhoStore()) {
        _carrinho = State(initialValue: carrinho)
    }

    var body: some View {
        NavigationStack {
            List(produtos) { produto in
                HStack {
                    VStack(alignment: .leading) {
                        Text(produto.nome)
                        Text(produto.preco, format: .currency(code: "BRL"))
                            .foregroundStyle(.secondary)
                    }
                    Spacer()
                    Button("Adicionar") { carrinho.adicionar(produto) }
                        .buttonStyle(.bordered)
                }
            }
            .navigationTitle("Loja")
            .safeAreaInset(edge: .bottom) { ResumoCarrinho() }
        }
        .environment(carrinho) // disponível para todas as views abaixo
    }
}

struct ResumoCarrinho: View {
    @Environment(CarrinhoStore.self) private var carrinho

    var body: some View {
        HStack {
            Text("\(carrinho.itens.count) item(ns)")
            Spacer()
            Text(carrinho.total, format: .currency(code: "BRL")).bold()
            Button("Esvaziar", action: carrinho.esvaziar)
                .disabled(carrinho.itens.isEmpty)
        }
        .padding()
        .background(.bar)
    }
}

extension CarrinhoStore {
    static var comItens: CarrinhoStore {
        let store = CarrinhoStore()
        store.adicionar(ProdutoDaLoja(id: 1, nome: "Caneca", preco: 39.9))
        store.adicionar(ProdutoDaLoja(id: 3, nome: "Adesivo", preco: 5))
        return store
    }
}

// captura: LojaView-com-itens | LojaView(carrinho: .comItens)
#Preview {
    LojaView()
}
