let nome = "Ana"          // let: valor fixo, não pode mudar
var idade = 29            // var: valor que pode mudar
let altura: Double = 1.68 // tipo escrito de forma explícita
let estudando = true      // Bool: verdadeiro ou falso

idade = idade + 1

print("Olá, \(nome)!")
print("Idade: \(idade), altura: \(altura)")
print("Está estudando? \(estudando)")
print("Tipo de idade: \(type(of: idade))")
