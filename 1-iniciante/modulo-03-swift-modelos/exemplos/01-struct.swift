struct Livro {
    let titulo: String
    let paginas: Int
    var lidas = 0

    // Propriedade calculada: não é guardada, é feita na hora.
    var progresso: Double {
        Double(lidas) / Double(paginas)
    }

    // mutating: este método altera a própria struct.
    mutating func ler(_ quantidade: Int) {
        lidas = min(lidas + quantidade, paginas)
    }
}

var livro = Livro(titulo: "Dom Casmurro", paginas: 200)
livro.ler(50)
print("\(livro.titulo): \(livro.progresso * 100)%")
