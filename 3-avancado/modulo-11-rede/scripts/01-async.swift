import Foundation

func prepararCafe() async throws -> String {
    try await Task.sleep(for: .milliseconds(300))
    return "café"
}

func prepararPao() async throws -> String {
    try await Task.sleep(for: .milliseconds(300))
    return "pão"
}

let relogio = ContinuousClock()

let emSequencia = try await relogio.measure {
    _ = try await prepararCafe()
    _ = try await prepararPao()
}

let aoMesmoTempo = try await relogio.measure {
    async let cafe = prepararCafe() // começa já
    async let pao = prepararPao()   // começa já também
    print("Pronto: \(try await cafe) e \(try await pao)")
}

print("Uma tarefa por vez foi mais lento? \(emSequencia > aoMesmoTempo)")
