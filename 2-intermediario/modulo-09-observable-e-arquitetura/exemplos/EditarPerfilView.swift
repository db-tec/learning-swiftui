// exemplo: Editar um objeto com @Bindable
import SwiftUI

@Observable
final class PerfilStore {
    var nome = "Ana"
    var publico = true
}

struct EditarPerfilView: View {
    @State private var perfil = PerfilStore()

    var body: some View {
        VStack {
            Text("Olá, \(perfil.nome)!").font(.largeTitle).padding(.top)
            FormularioPerfil(perfil: perfil)
        }
    }
}

struct FormularioPerfil: View {
    // @Bindable permite usar $ em um objeto que veio de fora.
    @Bindable var perfil: PerfilStore

    var body: some View {
        Form {
            TextField("Nome", text: $perfil.nome)
            Toggle("Perfil público", isOn: $perfil.publico)
        }
    }
}

#Preview {
    EditarPerfilView()
}
