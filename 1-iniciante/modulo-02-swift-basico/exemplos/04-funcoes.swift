// "nome" é o parâmetro; "-> String" é o tipo da resposta.
func saudacao(nome: String) -> String {
    return "Olá, \(nome)!"
}

// O "_" deixa chamar sem escrever o nome do parâmetro.
func dobro(_ numero: Int) -> Int {
    numero * 2 // com uma única linha, "return" é opcional
}

// "de" é usado por quem chama; "valor" é usado aqui dentro.
func desconto(de valor: Double, porcentagem: Double = 10) -> Double {
    valor - (valor * porcentagem / 100)
}

print(saudacao(nome: "Bruno"))
print(dobro(21))
print(desconto(de: 200))
print(desconto(de: 200, porcentagem: 25))
