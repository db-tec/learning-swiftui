let temperatura = 31

if temperatura >= 30 {
    print("Está quente")
} else if temperatura >= 18 {
    print("Está agradável")
} else {
    print("Está frio")
}

let dia = "sábado"

switch dia {
case "sábado", "domingo":
    print("Fim de semana")
default:
    print("Dia útil")
}

// && significa "e", || significa "ou", ! significa "não"
let temIngresso = true
let maiorDeIdade = false
print("Pode entrar? \(temIngresso && maiorDeIdade)")
