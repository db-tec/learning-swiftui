// exemplo: Cartão de perfil
import SwiftUI

struct CartaoPerfilView: View {
    // Propriedades tornam a view reutilizável.
    let nome: String
    let profissao: String
    var cor: Color = .indigo

    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: "person.crop.circle.fill")
                .font(.system(size: 56))
                .foregroundStyle(cor)

            VStack(alignment: .leading) {
                Text(nome).font(.title3).bold()
                Text(profissao).foregroundStyle(.secondary)
            }

            Spacer()
        }
        .padding()
        .background(cor.opacity(0.12), in: .rect(cornerRadius: 20))
    }
}

struct EquipeView: View {
    var body: some View {
        VStack(spacing: 12) {
            CartaoPerfilView(nome: "Ana Souza", profissao: "Desenvolvedora")
            CartaoPerfilView(nome: "Bruno Lima", profissao: "Designer", cor: .orange)
            CartaoPerfilView(nome: "Carla Dias", profissao: "Produto", cor: .green)
        }
        .padding()
    }
}

// captura: CartaoPerfilView | EquipeView()
#Preview {
    EquipeView()
}
