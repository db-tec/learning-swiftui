func media(_ notas: [Double]) -> Double? {
    guard !notas.isEmpty else { return nil }
    var soma = 0.0
    for nota in notas {
        soma += nota
    }
    return soma / Double(notas.count)
}

func situacao(_ notas: [Double]) -> String {
    guard let resultado = media(notas) else { return "Sem notas" }
    if resultado >= 7 { return "Aprovado com \(resultado)" }
    return "Recuperação com \(resultado)"
}

print(situacao([8, 7, 9]))
print(situacao([5, 6]))
print(situacao([]))
