// Closure é uma função sem nome, que pode ser passada adiante.
let dobrar = { (numero: Int) -> Int in numero * 2 }
print(dobrar(4))

let precos = [30.0, 12.5, 99.0, 7.0]

let baratos = precos.filter { preco in preco < 50 }
let comDesconto = baratos.map { $0 * 0.9 } // $0 é o primeiro parâmetro
let ordenados = comDesconto.sorted()
let total = ordenados.reduce(0, +)

print("Baratos: \(baratos)")
print("Ordenados com desconto: \(ordenados)")
print("Total: \(total)")

// Se a closure é o último parâmetro, ela fica fora dos parênteses.
func repetir(_ vezes: Int, acao: () -> Void) {
    for _ in 0..<vezes { acao() }
}

repetir(2) {
    print("Oi!")
}
