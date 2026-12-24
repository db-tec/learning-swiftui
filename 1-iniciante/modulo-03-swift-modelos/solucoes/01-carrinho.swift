enum Categoria {
    case comida, limpeza
}

struct Produto {
    let nome: String
    let preco: Double
    let categoria: Categoria
}

struct Carrinho {
    private(set) var itens: [Produto] = []

    var total: Double {
        itens.reduce(0) { soma, item in soma + item.preco }
    }

    mutating func adicionar(_ produto: Produto) {
        itens.append(produto)
    }

    func itens(da categoria: Categoria) -> [Produto] {
        itens.filter { $0.categoria == categoria }
    }
}

var carrinho = Carrinho()
carrinho.adicionar(Produto(nome: "Arroz", preco: 25, categoria: .comida))
carrinho.adicionar(Produto(nome: "Sabão", preco: 12, categoria: .limpeza))
carrinho.adicionar(Produto(nome: "Feijão", preco: 9, categoria: .comida))

print("Total: R$ \(carrinho.total)")
print("Comidas: \(carrinho.itens(da: .comida).map { $0.nome })")
