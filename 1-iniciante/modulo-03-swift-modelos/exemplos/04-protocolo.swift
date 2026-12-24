// Um protocolo é um contrato: "quem assinar precisa ter isto".
protocol Forma {
    var nome: String { get }
    func area() -> Double
}

struct Quadrado: Forma {
    let nome = "Quadrado"
    let lado: Double
    func area() -> Double { lado * lado }
}

struct Retangulo: Forma {
    let nome = "Retângulo"
    let base: Double
    let altura: Double
    func area() -> Double { base * altura }
}

let formas: [any Forma] = [Quadrado(lado: 3), Retangulo(base: 2, altura: 5)]
for forma in formas {
    print("\(forma.nome): \(forma.area())")
}
