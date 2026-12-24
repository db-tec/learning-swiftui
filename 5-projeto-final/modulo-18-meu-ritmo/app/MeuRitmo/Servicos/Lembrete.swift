import UserNotifications

/// Agenda um único lembrete diário, direto no aparelho.
enum Lembrete {
    private static let identificador = "lembrete-diario"

    /// Devolve false se a pessoa não deu permissão.
    static func ativar(hora: Int, minuto: Int) async throws -> Bool {
        let central = UNUserNotificationCenter.current()
        guard try await central.requestAuthorization(options: [.alert, .sound]) else {
            return false
        }

        let conteudo = UNMutableNotificationContent()
        conteudo.title = "Como vai o seu ritmo?"
        conteudo.body = "Marque os hábitos que você fez hoje."
        conteudo.sound = .default

        let gatilho = UNCalendarNotificationTrigger(
            dateMatching: DateComponents(hour: hora, minute: minuto),
            repeats: true
        )
        // O mesmo identificador substitui o lembrete anterior.
        try await central.add(UNNotificationRequest(identifier: identificador, content: conteudo, trigger: gatilho))
        return true
    }

    static func desativar() {
        UNUserNotificationCenter.current()
            .removePendingNotificationRequests(withIdentifiers: [identificador])
    }
}
