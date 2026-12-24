// String? quer dizer: "um texto ou nada (nil)".
var apelido: String? = nil

// ?? oferece um valor reserva.
print("Apelido: \(apelido ?? "sem apelido")")

apelido = "Bia"

// if let só entra no bloco se houver valor.
if let apelido {
    print("Achei: \(apelido)")
}

// Int("abc") pode falhar, por isso devolve Int?.
func somarUm(ao texto: String) -> String {
    guard let numero = Int(texto) else {
        return "'\(texto)' não é um número"
    }
    return "\(numero + 1)"
}

print(somarUm(ao: "41"))
print(somarUm(ao: "abc"))
