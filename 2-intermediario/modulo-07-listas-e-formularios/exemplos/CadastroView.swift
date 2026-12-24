// exemplo: Formulário com validação
import SwiftUI

struct CadastroView: View {
    @State private var nome = ""
    @State private var email = "ana@"
    @State private var nascimento = Date(timeIntervalSince1970: 946_728_000)
    @State private var aceitouTermos = false
    @State private var enviado = false

    private var emailValido: Bool {
        email.contains(/^[^\s@]+@[^\s@]+\.[^\s@]+$/)
    }

    private var podeEnviar: Bool {
        !nome.isEmpty && emailValido && aceitouTermos
    }

    var body: some View {
        NavigationStack {
            Form {
                Section("Dados pessoais") {
                    TextField("Nome", text: $nome)
                        .textContentType(.name)
                    TextField("E-mail", text: $email)
                        .textContentType(.emailAddress)
                        .keyboardType(.emailAddress)
                        .textInputAutocapitalization(.never)
                    if !email.isEmpty && !emailValido {
                        Text("Digite um e-mail completo")
                            .font(.caption)
                            .foregroundStyle(.red)
                    }
                    DatePicker("Nascimento", selection: $nascimento, in: ...Date.now, displayedComponents: .date)
                }

                Section {
                    Toggle("Aceito os termos", isOn: $aceitouTermos)
                    Button("Criar conta") { enviado = true }
                        .disabled(!podeEnviar)
                }
            }
            .navigationTitle("Cadastro")
            .alert("Conta criada!", isPresented: $enviado) {
                Button("OK") { }
            }
        }
    }
}

#Preview {
    CadastroView()
}
