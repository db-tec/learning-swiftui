enum ErroDeSaque: Error {
    case valorInvalido
    case saldoInsuficiente(falta: Double)
}

func sacar(_ valor: Double, saldo: Double) throws -> Double {
    guard valor > 0 else { throw ErroDeSaque.valorInvalido }
    guard valor <= saldo else {
        throw ErroDeSaque.saldoInsuficiente(falta: valor - saldo)
    }
    return saldo - valor
}

do {
    print("Novo saldo: \(try sacar(30, saldo: 100))")
    print("Novo saldo: \(try sacar(150, saldo: 100))")
} catch ErroDeSaque.saldoInsuficiente(let falta) {
    print("Faltam R$ \(falta)")
} catch {
    print("Erro: \(error)")
}
