// Um enum lista todas as opções possíveis.
enum StatusDoPedido {
    case preparando
    case enviado(codigo: String) // um caso pode carregar dados
    case entregue

    var mensagem: String {
        switch self {
        case .preparando: "Estamos separando seu pedido"
        case .enviado(let codigo): "A caminho. Código: \(codigo)"
        case .entregue: "Pedido entregue"
        }
    }
}

let pedidos: [StatusDoPedido] = [.preparando, .enviado(codigo: "BR123"), .entregue]
for pedido in pedidos {
    print(pedido.mensagem)
}
