// Array: lista em ordem. A primeira posição é 0.
var frutas = ["maçã", "banana", "uva"]
frutas.append("manga")

print("Primeira: \(frutas[0])")
print("Total: \(frutas.count)")

for fruta in frutas {
    print("- \(fruta)")
}

// Dictionary: pares de chave e valor.
let precos = ["café": 5.0, "pão": 1.5]
if let precoDoCafe = precos["café"] {
    print("Café custa R$ \(precoDoCafe)")
}

// Set: conjunto sem repetição.
let numeros: Set = [1, 2, 2, 3, 3]
print("Números diferentes: \(numeros.count)")

for numero in 1...3 {
    print("Volta \(numero)")
}
